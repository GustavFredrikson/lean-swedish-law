#!/usr/bin/env python3
"""Write every act in force as an Akoma Ntoso 3.0 XML file.

  tools/export_akn.py <sweden-law> [<out-dir>] [--only SFS,SFS,...]

Reads build/structure.jsonl and build/refs.jsonl (tools/sfs_parse.py, tools/sfs_refs.py), <sweden-law>/laws.csv for
the dates, data/time_limits.csv, and results/faults.jsonl. Writes <out-dir>/<act id>.xml (default build/akn) and
<out-dir>/export_summary.json. Standard library only; no network, no language model. Deterministic: the same inputs
give the same files.

Structure: act > body > chapter (kap.) > section (§) > paragraph (stycke) > point (punkt). An act without chapters has
its sections straight in the body. An act written without paragraphs ("ingress") has its stycken as paragraphs in the
body. A section or chapter that har upphävts is kept with status="removed", so references to it have a target.

eIds follow the Akoma Ntoso naming convention: chp_3, chp_3__sec_5a, chp_3__sec_5a__para_2, ..__para_2__point_4.

FRBR: the identifiers are local and unofficial (Sweden has no official Akoma Ntoso naming). The whole scheme is in
the "Naming" block below, named NAMING ("lsl-local-1"), and every file says so in <lsl:naming>. The Work is
/akn/se/act/<issued>/<number>, the number being the SFS number with "-" for ":" and spaces ("1962:700" -> 1962-700).
The Expression is the consolidated Swedish text as the source runs to it (<work>/swe@2026-10-28). Each Work also
carries the identifiers that are official: FRBRalias name="SFS" (the SFS number) and name="officialSource" (the
official source URL from laws.csv). <out-dir>/work_uris.csv lists every work URI the files name (the acts exported,
and the acts they only link to) with its SFS number, expression URI (exported acts) and official URL, so a consumer
can re-map every href to another scheme (tools/remap_akn.py). Dates come from the same
fields as the Time layer (tools/sfs_time.py): issued, and in_force / record_from / issued for entry into force.

Cross-references: each reference that tools/sfs_refs.py read is wrapped as <ref href> at the place the rules read it
(its "at" offsets in refs.jsonl; the words are not searched for). A reference in the same act points at "#<eId>"; one
in another act at "<work URI>#<eId>", or at the work URI for a reference to the act as a whole. The class says what
the target is:
  (none)                       resolves to something in force
  repealed-target              a proved fault (results/faults.jsonl): the target is not in force; a <noteRef> follows
                               and the <note> in <meta> gives the fault id, the context and the Lean module. A
                               fault whose words were not placed gets its <noteRef class="repealed-target-not-inline">
                               at the end of its stycke. The run fails unless every published fault is marked and
                               every act in force is exported.
  repealed-target-unproved     the target is not in force, but the reference is not counted as a fault (it speaks of
                               an earlier wording, or the reading is not certain)
  unresolved-target            the cited paragraph, stycke or act was not found; href points at the nearest place
                               that exists (the paragraph, or the act)
  future-target                the cited act is adopted but not yet in force
  uncertain-scope              resolves, but the rules could not be sure which act it belongs to (not in SweLaw/R)
"""
import csv, json, os, re, sys
import xml.etree.ElementTree as ET
from collections import Counter, defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
argv = [a for a in sys.argv[1:] if not a.startswith("--")]
ONLY = None
for i, a in enumerate(sys.argv):
    if a == "--only" and i + 1 < len(sys.argv):
        ONLY = {s.strip() for s in sys.argv[i + 1].split(",") if s.strip()}
        argv = [x for x in argv if x != sys.argv[i + 1]]
SRC = argv[0] if argv else os.path.join(os.path.dirname(ROOT), "sweden-law")
OUT = argv[1] if len(argv) > 1 else os.path.join(ROOT, "build", "akn")
B = os.path.join(ROOT, "build")
SRC_COMMIT = open(os.path.join(ROOT, "SOURCE_COMMIT")).read().strip()

AKN = "http://docs.oasis-open.org/legaldocml/ns/akn/3.0"
LSL = "https://github.com/GustavFredrikson/lean-swedish-law/ns/akn-export"
ET.register_namespace("", AKN)
ET.register_namespace("lsl", LSL)
SOURCE_DATE = "2026-10-28"   # the day the source text runs to (tools/sfs_parse.py)
FAULT_SCOPES = {"internal", "named", "sfs", "same", "act"}   # as tools/gen_lean.py
PROVED_RESULTS = {"inactive", "actInactive"}
PUNKT = re.compile(r"^(\d+)\s?([a-z])?\.\s")
DATE_RE = re.compile(r"^\d{4}-\d{2}-\d{2}$")
BAD_XML = re.compile("[\x00-\x08\x0b\x0c\x0e-\x1f￾￿]")
TRAILING = re.compile(r"(?:[\s,;]|\b(?:och|eller|samt)\b)*$")
NORM = re.compile(r"(\w)- (balken|lagen|förordningen|formen|ordningen|grundlagen)\b")   # as tools/sfs_refs.py


# Naming: every identifier the export makes up is built here, and nowhere else. A later official scheme changes this
# block (and NAMING); tools/remap_akn.py rewrites an existing export with a map from work_uris.csv.
NAMING = "lsl-local-1"   # this scheme: local, unofficial; bump it on any change to the URIs below
WORK_PREFIX = "/akn/se/act"


def work_uri_of(issued, aid):
    """issued "1977-06-09" (or the year), act id "sfs-1977-480" -> /akn/se/act/1977-06-09/1977-480"""
    return f"{WORK_PREFIX}/{issued}/{aid[4:]}"


def expression_uri_of(wuri):
    return f"{wuri}/swe@{SOURCE_DATE}"


def manifestation_uri_of(euri):
    return euri + ".akn"


# FRBRauthor at each level: (eId, href, showAs). Not the body that enacted the act: the series (Work), the database
# the consolidated text comes from (Expression), and this exporter (Manifestation).
AUTHORS = {
    "work": ("sfs", "/ontology/organization/se/sfs", "Svensk författningssamling"),
    "expression": ("rkrattsbaser", "/ontology/organization/se/rkrattsbaser",
                   "Regeringskansliets rättsdatabaser (SFST), via lexifina/sweden-law"),
    "manifestation": ("lean-swedish-law", "/ontology/organization/lean-swedish-law",
                      "lean-swedish-law (tools/export_akn.py)"),
}


def q(tag):
    return f"{{{AKN}}}{tag}"


def act_id(sfs):
    return "sfs-" + re.sub(r"[^0-9a-z]+", "-", sfs.lower()).strip("-")


def clean(s):
    return BAD_XML.sub("", s)


def date_of(s):
    s = (s or "").strip()
    return s if DATE_RE.match(s) else None


TEXT_ELEMENTS = {q(t) for t in ("p", "num", "heading")}


def indent(el, level=0):
    """Indent the element structure for reading, but never inside an element that holds text (<p>, <num>,
    <heading>): whitespace there would change the words. (ET.indent would add it.)"""
    if el.tag in TEXT_ELEMENTS or not len(el):
        return
    pad = "\n" + " " * (level + 1)
    el.text = pad
    for c in el:
        indent(c, level + 1)
        c.tail = pad
    c.tail = "\n" + " " * level


def eid(art, path=""):
    """art "3:5a" | "5a" | "ingress" | "kap-3", path "st-2/p-4" -> chp_3__sec_5a__para_2__point_4"""
    parts = []
    if art and art.startswith("kap-"):
        parts.append("chp_" + art[4:])
    elif art and art != "ingress":
        if ":" in art:
            k, p = art.split(":", 1)
            parts += ["chp_" + k, "sec_" + p]
        else:
            parts.append("sec_" + art)
    for seg in (path or "").split("/"):
        if seg.startswith("st-"):
            parts.append("para_" + seg[3:])
        elif seg.startswith("p-"):
            parts.append("point_" + seg[2:])
    return "__".join(parts)


def num_words(des):
    return re.sub(r"(\d)([a-z])", r"\1 \2", des)


def normalized(text):
    """The stycke text as tools/sfs_refs.py read it, with a map from each of its positions back to `text`."""
    out, pos, last = [], [], 0
    for m in NORM.finditer(text):
        out.append(text[last:m.start()]); pos.extend(range(last, m.start()))
        out.append(m.group(1)); pos.append(m.start(1))
        out.append(m.group(2)); pos.extend(range(m.start(2), m.end(2)))
        last = m.end()
    out.append(text[last:]); pos.extend(range(last, len(text)))
    pos.append(len(text))
    return "".join(out), pos


def words_at(ntext, i, j, w):
    """Do the reference's words stand at [i, j) of the normalized text? Either exactly, or (the rules join parts of a
    longer phrase, "2 kap. 4 § offentlighets- och sekretesslagen (2009:400)" for "2 kap. 4 § första meningen
    offentlighets- och ...") as the first and last parts of it. A check that refs.jsonl and the text agree."""
    seg = ntext[i:j]
    if seg == w:
        return True
    toks = w.split()
    return len(toks) > 1 and seg.startswith(toks[0]) and seg.endswith(toks[-1])


def dst_key(r):
    return (tuple(r["dst"]), r["result"])


ORD = ["första", "andra", "tredje", "fjärde", "femte", "sjätte", "sjunde", "åttonde", "nionde", "tionde", "elfte",
       "tolfte", "trettonde", "fjortonde", "femtonde", "sextonde", "sjuttonde", "artonde", "nittonde", "tjugonde"]


def token(text, s, e, r, taken, by_stycke=False, by_punkt=False):
    """The words inside [s, e) that are this reference's own, not yet taken, or None: the number of the cited
    paragraph ("1 och 2 §§" -> "2" for the reference to 2 §), or, when other references in the same words cite the
    same paragraph (`by_stycke`), the ordinal of the cited stycke ("första eller andra stycket" -> "andra"), or, when
    they cite the same stycke (`by_punkt`), the number of the cited punkt after "stycket" ("första stycket 2, 3 och
    6" -> "3")."""
    art = r["dst"][1] or ""
    sm = re.match(r"st-(\d+)", r["dst"][2] or "")
    pm = re.search(r"/p-(\d+)([a-z]?)$", r["dst"][2] or "")
    if by_punkt and pm:
        st = list(re.finditer(r"\bstycke(?:t|na)\b", text[s:e]))
        if st:
            pat = re.compile(rf"(?<![\d:]){pm.group(1)}{(r'\s?' + pm.group(2)) if pm.group(2) else ''}"
                             r"(?![\da-zåäö])(?!\s?(?:kap|§))")
            for t in pat.finditer(text, s + st[0].end(), e):
                if (t.start(), t.end()) not in taken:
                    return t.start(), t.end()
    if by_stycke and sm and 1 <= int(sm.group(1)) <= len(ORD):
        for t in re.finditer(rf"(?<![a-zåäö]){ORD[int(sm.group(1)) - 1]}(?![a-zåäö])", text[:e]):
            if t.start() >= s and (t.start(), t.end()) not in taken:
                return t.start(), t.end()
    if not art or art.startswith("kap-"):
        return None
    par = art.split(":")[-1]
    m = re.match(r"(\d+)([a-z]?)$", par)
    if not m:
        return None
    pat = re.compile(rf"(?<![\d:]){m.group(1)}{(r'\s?' + m.group(2)) if m.group(2) else ''}(?![\da-zåäö])(?!\s?kap)")
    for t in pat.finditer(text, s, e):
        if (t.start(), t.end()) not in taken:
            return t.start(), t.end()
    return None


def place(text, refs):
    """Place each reference at its offsets ("at") in the stycke. A node is
    (start, end, rank, "ref" | "mref", ref or None). Nodes nest but never cross, and none crosses a block (punkt)
    boundary. References read from the same words ("1 och 2 §§": one to 1 §, one to 2 §) become an <mref> whose
    <ref>s each sit on their own number; one that has no number of its own wraps the whole words. A second reading
    with the same words and the same target is merged into the first (counted). Words printed across a block boundary
    are cut at it (counted). -> (nodes, unplaced refs, merged count, cut count)"""
    ntext, pos = normalized(text)
    bounds = [m.start() for m in re.finditer(r"\n\s*\n", text)]
    groups = {}   # (s, e) -> [refs]
    unplaced, merged, cut_at_block = [], 0, 0

    def free(s, e):
        for (s2, e2) in groups:
            if (s2, e2) == (s, e):
                continue
            if not (e <= s2 or s >= e2 or (s <= s2 and e >= e2) or (s >= s2 and e <= e2)):
                return False
        return True

    # longer spans first, so "3 kap. 5 § lagen (2011:1244)" is placed before the "lagen (2011:1244)" inside it
    for r in sorted(refs, key=lambda r: (-(r["at"][1] - r["at"][0]), r["at"][0])):
        i, j = r["at"]
        if not (0 <= i < j <= len(ntext)) or not words_at(ntext, i, j, r["words"]):
            sys.exit(f"refs.jsonl does not match the stycke text at {r['src']}: {r['words']!r} at {i}:{j}. "
                     "Rebuild with tools/sfs_refs.py first.")
        sp = (pos[i], pos[j - 1] + 1)
        cut = [b for b in bounds if sp[0] < b < sp[1]]
        if cut:
            # words printed across blocks (a table flattened into lines: "10 kap. 14 §\n\ntrafikförordningen"):
            # the <ref> takes the part before the first block boundary, which holds the cited designation
            head = TRAILING.sub("", text[sp[0]:cut[0]])
            sp = (sp[0], sp[0] + len(head)) if head else None
        if sp is None or not free(*sp):
            unplaced.append(r)   # would cross another reference: XML elements cannot
            continue
        cut_at_block += bool(cut)
        if sp not in groups:
            groups[sp] = [r]
        elif all(dst_key(x) != dst_key(r) for x in groups[sp]):
            groups[sp].append(r)   # the same words read for another target ("1 och 2 §§"): an <mref>
        else:
            merged += 1   # the same words read twice for the same target
    nodes = []
    for (s, e), rs in groups.items():
        if len(rs) == 1:
            nodes.append((s, e, 1, "ref", rs[0]))
            continue
        nodes.append((s, e, 0, "mref", None))
        taken, inner = set(), [(s2, e2) for (s2, e2) in groups if s <= s2 and e2 <= e and (s2, e2) != (s, e)]
        arts = Counter(x["dst"][1] for x in rs)
        stys = Counter((x["dst"][1], (x["dst"][2] or "").split("/")[0]) for x in rs)
        for k, r in enumerate(rs):
            t = token(text, s, e, r, taken, by_stycke=arts[r["dst"][1]] > 1,
                      by_punkt=stys[(r["dst"][1], (r["dst"][2] or "").split("/")[0])] > 1)
            if t and all(t[1] <= s2 or t[0] >= e2 for s2, e2 in inner):
                taken.add(t)
                nodes.append((t[0], t[1], 2 + k, "ref", r))
            else:
                nodes.append((s, e, 2 + k, "ref", r))
    return nodes, unplaced, merged, cut_at_block


def main():
    acts = [json.loads(l) for l in open(os.path.join(B, "structure.jsonl"), encoding="utf-8")]
    refs = [json.loads(l) for l in open(os.path.join(B, "refs.jsonl"), encoding="utf-8")]
    laws = {r["sfs"]: r for r in csv.DictReader(open(os.path.join(SRC, "laws.csv"), encoding="utf-8"))}
    byid = {a["id"]: a for a in acts}
    faults_pub = [json.loads(l) for l in open(os.path.join(ROOT, "results", "faults.jsonl"), encoding="utf-8")]

    used = set()   # every act whose work URI a file names (exported, or only linked to)

    def work_uri(aid):
        used.add(aid)
        a = byid[aid]
        issued = date_of(laws.get(a["sfs"], {}).get("issued")) or f"{a['year']:04d}"
        return work_uri_of(issued, aid)

    # eIds of every exported act, to check each target
    eids = {}
    for a in acts:
        if a["status"] != "inForce":
            continue
        s = set()
        for c, st in a["chapters"].items():
            s.add(eid("kap-" + c))
        for x in a["arts"]:
            if x["id"] != "ingress":
                s.add(eid(x["id"]))
            if x["kap"]:
                s.add(eid("kap-" + x["kap"]))
            for p, _ in x["subs"]:
                s.add(eid(x["id"], p))
        eids[a["id"]] = s

    # proved faults: the rule of tools/gen_lean.py, one per citing stycke and cited place
    def fault_key(r):
        if r["result"] not in PROVED_RESULTS or r["historical"] or r["scope"] not in FAULT_SCOPES:
            return None
        da, dart, _ = r["dst"]
        if dart and dart.startswith("*:"):
            return None
        return (tuple(r["src"]), da, dart if r["result"] == "inactive" else "", r["result"])

    pub = {}
    for f in faults_pub:
        k = ((act_id(f["src_act"]), f["src_par"], f["src_path"]), act_id(f["dst_act"]),
             f["dst_par"] if f["result"] == "inactive" else "", f["result"])
        pub[k] = f
    computed = {fault_key(r) for r in refs} - {None}
    if computed != set(pub):
        sys.exit(f"faults differ from results/faults.jsonl: {len(computed - set(pub))} not published, "
                 f"{len(set(pub) - computed)} published but not found. Rebuild with tools/run_all.sh first.")

    by_site = defaultdict(list)
    for r in refs:
        by_site[tuple(r["src"])].append(r)

    os.makedirs(OUT, exist_ok=True)
    stats = Counter()
    by_class = Counter()
    faults_marked = set()
    exported = []

    def link(da, e, src_aid):
        """href to eId `e` of act `da`: "#e" in the same act, "<work URI>#e" in another, the work URI for the act."""
        if not e:
            return work_uri(da)
        return ("#" + e) if da == src_aid else f"{work_uri(da)}#{e}"

    def target(r, src_aid):
        """-> (href, class or None, resolved: bool)"""
        da, dart, dpath = r["dst"]
        res = r["result"]
        scope_cls = "uncertain-scope" if r["scope"] == "internal?" else None
        if res == "ok":
            e = eid(dart, dpath) if dart else ""
            if e and e not in eids.get(da, ()):
                return work_uri(da), "unresolved-target", False
            return link(da, e, src_aid), scope_cls, True
        if res in PROVED_RESULTS:
            cls = "repealed-target" if fault_key(r) in pub else "repealed-target-unproved"
            e = eid(dart) if res == "inactive" and dart else ""
            return link(da, e if e in eids.get(da, ()) else "", src_aid), cls, False
        if res == "future":
            return work_uri(da), "future-target", False
        # noArt, noSub, notInSource, unknownAct: the nearest place that exists (the paragraph, or the act)
        e = eid(dart) if dart and dpath else ""
        return link(da, e if e in eids.get(da, ()) else "", src_aid), "unresolved-target", False

    for a in acts:
        if a["status"] != "inForce" or (ONLY and a["sfs"] not in ONLY):
            continue
        law = laws.get(a["sfs"], {})
        aid = a["id"]
        wuri = work_uri(aid)
        euri = expression_uri_of(wuri)
        issued = date_of(law.get("issued")) or f"{a['year']:04d}-01-01"
        valid_from = date_of(law.get("in_force")) or date_of(law.get("record_from")) or issued
        notes = {}

        root = ET.Element(q("akomaNtoso"))
        act = ET.SubElement(root, q("act"), {"name": "act", "contains": "singleVersion"})
        meta = ET.SubElement(act, q("meta"))
        ident = ET.SubElement(meta, q("identification"), {"source": "#" + AUTHORS["manifestation"][0]})
        w = ET.SubElement(ident, q("FRBRWork"))
        ET.SubElement(w, q("FRBRthis"), {"value": wuri + "/!main"})
        ET.SubElement(w, q("FRBRuri"), {"value": wuri})
        ET.SubElement(w, q("FRBRalias"), {"value": clean(a["title"]), "name": "title"})
        ET.SubElement(w, q("FRBRalias"), {"value": a["sfs"], "name": "SFS"})
        if law.get("source"):
            ET.SubElement(w, q("FRBRalias"), {"value": law["source"], "name": "officialSource"})
        ET.SubElement(w, q("FRBRdate"), {"date": issued, "name": "issued"})
        ET.SubElement(w, q("FRBRdate"), {"date": valid_from, "name": "entryIntoForce"})
        ET.SubElement(w, q("FRBRauthor"), {"href": "#" + AUTHORS["work"][0]})
        ET.SubElement(w, q("FRBRcountry"), {"value": "se"})
        ET.SubElement(w, q("FRBRnumber"), {"value": a["sfs"]})
        ET.SubElement(w, q("FRBRname"), {"value": "SFS " + a["sfs"]})
        e = ET.SubElement(ident, q("FRBRExpression"))
        ET.SubElement(e, q("FRBRthis"), {"value": euri + "/!main"})
        ET.SubElement(e, q("FRBRuri"), {"value": euri})
        ET.SubElement(e, q("FRBRdate"), {"date": SOURCE_DATE, "name": "consolidatedTextAsOf"})
        ET.SubElement(e, q("FRBRauthor"), {"href": "#" + AUTHORS["expression"][0]})
        ET.SubElement(e, q("FRBRlanguage"), {"language": "swe"})
        m = ET.SubElement(ident, q("FRBRManifestation"))
        ET.SubElement(m, q("FRBRthis"), {"value": euri + "/!main.xml"})
        ET.SubElement(m, q("FRBRuri"), {"value": manifestation_uri_of(euri)})
        ET.SubElement(m, q("FRBRdate"), {"date": SOURCE_DATE, "name": "generation"})
        ET.SubElement(m, q("FRBRauthor"), {"href": "#" + AUTHORS["manifestation"][0]})
        refs_el = ET.SubElement(meta, q("references"), {"source": "#lean-swedish-law"})
        for k in ("work", "expression", "manifestation"):
            tid, thref, tshow = AUTHORS[k]
            ET.SubElement(refs_el, q("TLCOrganization"), {"eId": tid, "href": thref, "showAs": tshow})
        notes_el = ET.Element(q("notes"), {"source": "#lean-swedish-law"})
        prop = ET.SubElement(meta, q("proprietary"), {"source": "#lean-swedish-law"})
        ET.SubElement(prop, f"{{{LSL}}}source", {"repository": "https://github.com/lexifina/sweden-law",
                                                  "commit": SRC_COMMIT, "path": a["path"],
                                                  "official": law.get("source", "")})
        ET.SubElement(prop, f"{{{LSL}}}status", {"amendedThrough": law.get("amended_through", ""),
                                                  "department": law.get("department", ""),
                                                  "completeInSource": "true" if a["complete"] else "false"})
        ET.SubElement(prop, f"{{{LSL}}}naming", {"scheme": NAMING, "official": "false"})
        body = ET.SubElement(act, q("body"))

        def mark_fault(el, f, cls):
            """Append a <noteRef> for published fault `f` to `el`, with its <note> in <meta> (once per fault)."""
            faults_marked.add(f["id"])
            nid = "note_fault_" + f["id"]
            if nid not in notes:
                n = ET.SubElement(notes_el, q("note"), {"eId": nid, "class": "repealed-target"})
                ET.SubElement(n, q("p")).text = clean(
                    f"Reference to law not in force (proved fault {f['id']}): {f['note']} "
                    f"Context: {f.get('context') or 'unclassified'}. Proved in {f['lean_module']}.")
                notes[nid] = n
            return ET.SubElement(el, q("noteRef"), {"href": "#" + nid, "class": cls})

        def render(el, text, nodes):
            """Write `text` into `el` with the nodes ([(start, end, rank, kind, ref)], may nest) as <ref>/<mref>."""
            nodes = sorted(nodes, key=lambda t: (t[0], -t[1], t[2]))

            def emit(el, s, e, inner):
                cur, last, i = s, None, 0

                def put(seg):
                    if last is None:
                        el.text = (el.text or "") + clean(seg)
                    else:
                        last.tail = (last.tail or "") + clean(seg)
                while i < len(inner):
                    s2, e2, _, kind, r = inner[i]
                    j = i + 1
                    while j < len(inner) and inner[j][0] < e2:
                        j += 1
                    put(text[cur:s2])
                    if kind == "mref":
                        node = ET.SubElement(el, q("mref"))
                        stats["mrefs"] += 1
                    else:
                        href, cls, resolved = target(r, aid)
                        attrs = {"href": href}
                        if cls:
                            attrs["class"] = cls
                        node = ET.SubElement(el, q("ref"), attrs)
                        stats["refs_placed"] += 1
                        stats["refs_nested"] += el.tag == q("ref")
                        stats["refs_resolved"] += resolved
                        by_class[cls or "resolved"] += 1
                    emit(node, s2, e2, inner[i + 1:j])
                    last = node
                    if kind == "ref" and cls == "repealed-target":
                        last = mark_fault(el, pub[fault_key(r)], "repealed-target")
                    cur = e2
                    i = j
                put(text[cur:e])

            emit(el, 0, len(text), nodes)

        def stycke(parent, eid_, text, punkter, site):
            """A stycke: <content><p>, or <intro> + <point>s when it holds punkter. Further blocks that are not a
            punkt go in the element before them as another <p>."""
            spans, unplaced, merged, cut = place(text, by_site.get(site, []))
            stats["refs_unplaced"] += len(unplaced)
            stats["refs_merged"] += merged
            stats["refs_cut_at_block"] += cut
            blocks, o = [], 0
            for m_ in re.finditer(r"\n\s*\n", text):
                blocks.append((o, m_.start())); o = m_.end()
            blocks.append((o, len(text)))
            if not punkter:
                blocks = [(0, len(text))]
            groups, want = [], list(punkter)   # [kind, punkt id, [(start, end)]]
            for s, e_ in blocks:
                pm = PUNKT.match(text[s:e_])
                pid = (pm.group(1) + (pm.group(2) or "")) if pm else None
                if groups and pid and want and pid == want[0]:
                    groups.append(["point", want.pop(0), [(s + pm.end(), e_)]])
                elif groups:
                    groups[-1][2].append((s, e_))
                else:
                    groups.append(["content" if not punkter else "intro", None, [(s, e_)]])
            stats["punkter_not_found"] += len(want)
            used, seen_pt, last_p = 0, Counter(), None
            for kind, pid, segs in groups:
                if kind == "point":
                    # a punkt number printed twice in one stycke (a list inside a list): the later ones get "-2", "-3"
                    seen_pt[pid] += 1
                    suffix = f"-{seen_pt[pid]}" if seen_pt[pid] > 1 else ""
                    stats["punkter_renumbered"] += bool(suffix)
                    pt = ET.SubElement(parent, q("point"), {"eId": f"{eid_}__point_{pid}{suffix}"})
                    ET.SubElement(pt, q("num")).text = f"{num_words(pid)}."
                    el = ET.SubElement(pt, q("content"))
                else:
                    el = ET.SubElement(parent, q(kind))
                for s, e_ in segs:
                    inside = [(a_ - s, b_ - s, k, t, r) for a_, b_, k, t, r in spans if a_ >= s and b_ <= e_]
                    used += sum(1 for x in inside if x[3] == "ref")
                    last_p = ET.SubElement(el, q("p"))
                    render(last_p, text[s:e_], inside)
            stats["refs_unplaced"] += sum(1 for x in spans if x[3] == "ref") - used
            # a proved fault whose words were not placed inline (not found, merged, or across a punkt boundary):
            # mark it at the end of the stycke instead, so every published fault has a <noteRef>
            for r in by_site.get(site, []):
                f = pub.get(fault_key(r))
                if f and f["id"] not in faults_marked:
                    mark_fault(last_p, f, "repealed-target-not-inline")
                    stats["faults_marked_at_stycke"] += 1

        def section(parent, x):
            sec = ET.SubElement(parent, q("section"), {"eId": eid(x["id"])})
            ET.SubElement(sec, q("num")).text = f"{num_words(x['par'])} §"
            if x["status"] != "inForce":
                sec.set("status", "removed")
                t = clean(" ".join(x["stycken"]).strip())
                if t:
                    c = ET.SubElement(sec, q("content"))
                    ET.SubElement(c, q("p")).text = t
                return
            subs = [s for s, _ in x["subs"]]
            for i, text in enumerate(x["stycken"], 1):
                pe = eid(x["id"], f"st-{i}")
                para = ET.SubElement(sec, q("paragraph"), {"eId": pe})
                punkter = [s.split("/p-")[1] for s in subs if s.startswith(f"st-{i}/p-")]
                stycke(para, pe, text, punkter, (aid, x["id"], f"st-{i}"))

        if not a["chaptered"]:
            for x in a["arts"]:
                if x["id"] == "ingress":
                    for i, text in enumerate(x["stycken"], 1):
                        pe = eid("ingress", f"st-{i}")
                        para = ET.SubElement(body, q("paragraph"), {"eId": pe})
                        stycke(para, pe, text, [], (aid, "ingress", f"st-{i}"))
                else:
                    section(body, x)
        else:
            def ck(c):
                mm = re.match(r"(\d+)([a-z]?)", c)
                return (int(mm.group(1)), mm.group(2)) if mm else (10 ** 9, c)
            kaps = sorted(set(a["chapters"]) | {x["kap"] for x in a["arts"]}, key=ck)
            for k in kaps:
                ch = ET.SubElement(body, q("chapter"), {"eId": eid("kap-" + k)})
                ET.SubElement(ch, q("num")).text = f"{num_words(k)} kap."
                arts = [x for x in a["arts"] if x["kap"] == k]
                if not arts and a["chapters"].get(k) == "repealed":
                    ch.set("status", "removed")
                    ET.SubElement(ch, q("heading")).text = "har upphävts"
                for x in arts:
                    section(ch, x)

        if len(notes_el):
            meta.insert(list(meta).index(prop), notes_el)
        indent(root)
        root.tail = "\n"
        path = os.path.join(OUT, aid + ".xml")
        ET.ElementTree(root).write(path, encoding="UTF-8", xml_declaration=True)
        exported.append(aid)
        stats["acts_exported"] += 1

    n_in_force = sum(1 for a in acts if a["status"] == "inForce" and (not ONLY or a["sfs"] in ONLY))
    n_refs = sum(1 for r in refs if not ONLY or byid[r["src"][0]]["sfs"] in ONLY)
    n_faults = sum(1 for k in pub if not ONLY or byid[k[0][0]]["sfs"] in ONLY)
    summary = {
        "source_commit": SRC_COMMIT, "source_date": SOURCE_DATE, "naming": NAMING,
        "acts_in_force": n_in_force,
        "acts_exported": stats["acts_exported"],
        "refs_read": n_refs,
        "refs_placed_inline": stats["refs_placed"],
        "refs_merged_same_words_same_target": stats["refs_merged"],
        "refs_not_placed": stats["refs_unplaced"],
        "refs_cut_at_block_boundary": stats["refs_cut_at_block"],
        "mref_groups": stats["mrefs"],
        "refs_nested_in_ref": stats["refs_nested"],
        "punkter_renumbered": stats["punkter_renumbered"],
        "punkter_not_found": stats["punkter_not_found"],
        "refs_resolved": stats["refs_resolved"],
        "refs_by_class": dict(sorted(by_class.items())),
        "faults_published": n_faults,
        "faults_marked": len(faults_marked),
        "faults_marked_inline": len(faults_marked) - stats["faults_marked_at_stycke"],
        "faults_marked_at_stycke_end": stats["faults_marked_at_stycke"],
    }
    with open(os.path.join(OUT, "work_uris.csv"), "w", encoding="utf-8", newline="") as f:
        cw = csv.writer(f, lineterminator="\n")
        cw.writerow(["sfs", "work_uri", "expression_uri", "official_url", "exported", "naming"])
        done = set(exported)
        for aid in sorted(used, key=work_uri):
            wu = work_uri(aid)
            cw.writerow([byid[aid]["sfs"], wu, expression_uri_of(wu) if aid in done else "",
                         laws.get(byid[aid]["sfs"], {}).get("source", ""), "true" if aid in done else "false", NAMING])
    with open(os.path.join(OUT, "export_summary.json"), "w", encoding="utf-8") as f:
        json.dump(summary, f, ensure_ascii=False, indent=1)
        f.write("\n")
    print(json.dumps(summary, ensure_ascii=False))
    bad = []
    if stats["acts_exported"] != n_in_force:
        bad.append(f"{stats['acts_exported']} acts exported, {n_in_force} in force")
    if len(faults_marked) != n_faults:
        bad.append(f"{len(faults_marked)} of {n_faults} published faults marked")
    if bad:
        sys.exit("export incomplete: " + "; ".join(bad))


if __name__ == "__main__":
    main()
