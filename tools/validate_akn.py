#!/usr/bin/env python3
"""Validate Akoma Ntoso files against the vendored OASIS Akoma Ntoso 3.0 XSD (schemas/akn30/), and check the links.

  tools/validate_akn.py <dir-or-file> [...]

Needs lxml (tools/requirements-akn.txt). For every file:
  1. the XSD (schemas/akn30/akomantoso30.xsd, which imports schemas/akn30/xml.xsd) accepts it;
  2. every eId is unique in the file;
  3. every href "#x" (ref, noteRef) and every lifecycle <eventRef source="#x"> names an eId in the same file;
  4. every href "<work URI>#x" whose work is among the files checked names an eId in that file;
  5. no two files share an FRBR work URI;
  6. the Work names its SFS number (FRBRalias name="SFS", the same as FRBRnumber) and the file declares its naming
     scheme (<lsl:naming scheme>; the identifiers are local and unofficial, see tools/export_akn.py);
  7. if the directory has work_uris.csv, its rows with exported=true are exactly the files' SFS numbers, work and
     expression URIs, and every other work URI a file links to has a row.
A link to a whole act ("<work URI>" without "#") is not checked: it may name a repealed act, which is not exported.
Exits 1 if any file fails, and prints one line per failure (the first 50) and the totals.
"""
import csv, glob, os, sys
from lxml import etree

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
XSD = os.path.join(ROOT, "schemas", "akn30", "akomantoso30.xsd")
NS = {"a": "http://docs.oasis-open.org/legaldocml/ns/akn/3.0",
      "lsl": "https://github.com/GustavFredrikson/lean-swedish-law/ns/akn-export"}


def main():
    args = sys.argv[1:] or [os.path.join(ROOT, "build", "akn")]
    files, maps = [], []
    for p in args:
        files += sorted(glob.glob(os.path.join(p, "*.xml"))) if os.path.isdir(p) else [p]
        if os.path.isdir(p) and os.path.exists(os.path.join(p, "work_uris.csv")):
            maps.append(p)
    if not files:
        sys.exit("no files to validate")
    schema = etree.XMLSchema(etree.parse(XSD))
    parser = etree.XMLParser(resolve_entities=False, no_network=True)
    errors, eids, hrefs, failed, listed = [], {}, [], set(), {}
    for f in files:
        doc = etree.parse(f, parser)
        if not schema.validate(doc):
            failed.add(f)
            errors += [f"{os.path.basename(f)}:{e.line}: {e.message}" for e in schema.error_log]
        uri = doc.find(".//a:FRBRWork/a:FRBRuri", NS)
        work = uri.get("value") if uri is not None else None
        if not work:
            errors.append(f"{os.path.basename(f)}: no FRBRWork/FRBRuri value"); failed.add(f)
        ids = doc.xpath("//@eId")
        seen = set()
        for i in ids:
            if i in seen:
                errors.append(f"{os.path.basename(f)}: duplicate eId {i}"); failed.add(f)
            seen.add(i)
        if work and work in eids:
            errors.append(f"{os.path.basename(f)}: FRBR work URI {work} also used by another file"); failed.add(f)
        if work:
            eids[work] = seen
        num = doc.find(".//a:FRBRWork/a:FRBRnumber", NS)
        sfs = num.get("value") if num is not None else None
        if not sfs or sfs not in doc.xpath("//a:FRBRWork/a:FRBRalias[@name='SFS']/@value", namespaces=NS):
            errors.append(f"{os.path.basename(f)}: no FRBRalias name=\"SFS\" equal to FRBRnumber"); failed.add(f)
        if not doc.xpath("//a:proprietary/lsl:naming/@scheme", namespaces=NS):
            errors.append(f"{os.path.basename(f)}: no <lsl:naming scheme>"); failed.add(f)
        expr = doc.find(".//a:FRBRExpression/a:FRBRuri", NS)
        listed[os.path.abspath(f)] = (sfs, work, expr.get("value") if expr is not None else None)
        for el in doc.xpath("//a:ref | //a:noteRef | //a:passiveRef", namespaces=NS):
            h = el.get("href")
            if not h:
                errors.append(f"{os.path.basename(f)}:{el.sourceline}: <{etree.QName(el).localname}> has no href")
                failed.add(f)
            elif h.startswith("#"):
                if h[1:] not in seen:
                    errors.append(f"{os.path.basename(f)}:{el.sourceline}: href {h} names no eId"); failed.add(f)
            else:
                hrefs.append((f, el.sourceline, h))
        for el in doc.xpath("//a:eventRef", namespaces=NS):
            src = el.get("source") or ""
            if not src.startswith("#") or src[1:] not in seen:
                errors.append(f"{os.path.basename(f)}:{el.sourceline}: <eventRef> source {src!r} names no eId")
                failed.add(f)
    n_cross = 0
    for f, line, h in hrefs:
        work, _, frag = h.partition("#")
        if frag and work in eids:
            n_cross += 1
            if frag not in eids[work]:
                errors.append(f"{os.path.basename(f)}:{line}: href {h} names no eId in that act")
                failed.add(f)
    for p in maps:
        rows = list(csv.DictReader(open(os.path.join(p, "work_uris.csv"), encoding="utf-8")))
        want = {(r["sfs"], r["work_uri"], r["expression_uri"]) for r in rows if r["exported"] == "true"}
        known = {r["work_uri"] for r in rows}
        here = os.path.abspath(p)
        for f, line, h in hrefs:
            if os.path.dirname(os.path.abspath(f)) == here and h.partition("#")[0] not in known:
                errors.append(f"{os.path.basename(f)}:{line}: work URI of {h} is not in work_uris.csv")
                failed.add(f)
        have = {v for f, v in listed.items() if os.path.dirname(f) == os.path.abspath(p)}
        for x in sorted(want - have)[:10]:
            errors.append(f"{p}/work_uris.csv: {x} has no file")
        for x in sorted(have - want, key=str)[:10]:
            errors.append(f"{p}/work_uris.csv: {x} is not listed")
        if want != have:
            failed.add(os.path.join(p, "work_uris.csv"))
    n_ok = len(files) - len([f for f in failed if f.endswith(".xml")])
    for e in errors[:50]:
        print(e)
    print(f"{len(files)} files, {n_ok} pass, {len(files) - n_ok} fail; XSD {XSD[len(ROOT) + 1:]}; "
          f"{n_cross} cross-act eId links checked; work_uris.csv checked in {len(maps)} dir(s)")
    sys.exit(1 if errors else 0)


if __name__ == "__main__":
    main()
