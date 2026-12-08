"""Find general redirect rules: a provision that makes references to a replaced act read as references to its successor.

Example, offentlighets- och sekretesslagen (2009:400), övergångsbestämmelser punkt 2: "Om det i lag eller annan
författning hänvisas till bestämmelser i sekretesslagen (1980:100) som har ersatts genom bestämmelser i denna lag, ska
i stället de nya bestämmelserna tillämpas."

A sentence is a redirect rule when it speaks of a reference ("hänvisas till", "hänvisning till") made in "lag eller
annan författning", and says that it shall instead mean the new provision ("ersatts", "motsvaras", "i stället",
"avses"). The acts it covers are the repealed acts it names by SFS number, or, if it names none ("de upphävda
författningarna", "som har ersatts genom bestämmelser i denna lag"), the acts that the containing act repealed.

Fixed rules only; nothing here is proved. Writes results/redirects.csv: old_act, rule_act, rule_file, words.

    python3 tools/redirects.py ../sweden-law .
"""
import csv, os, re, sys

SRC, ROOT = sys.argv[1], sys.argv[2] if len(sys.argv) > 2 else "."
REF = re.compile(r"hänvisa[sd]?\s+till|hänvisning(?:ar|en|arna)?\s+till", re.I)
WHERE = re.compile(r"(?:en )?lag eller (?:i )?(?:en )?(?:annan )?författning", re.I)
NEW = re.compile(r"ersatts|ersätts|motsvaras|upphävda", re.I)
SFS = re.compile(r"\((\d{4}:\d+)\)")
HEAD = re.compile(r"^(\d{4}:\d+)\s*$")


def sentences(text):
    text = re.sub(r"\s+", " ", text)
    return re.split(r"(?<=[a-zåäö0-9)])\.\s+(?=[A-ZÅÄÖ0-9])", text)


def main():
    laws = {r["sfs"]: r for r in csv.DictReader(open(os.path.join(SRC, "laws.csv"), encoding="utf-8"))}
    repealed_by = {}
    for r in laws.values():
        if r["repealed_by"]:
            repealed_by.setdefault(r["repealed_by"].replace("SFS ", "").strip(), set()).add(r["sfs"])
    out = []
    for sfs, r in sorted(laws.items()):
        if not r["status"].startswith("in force"):
            continue
        d = os.path.join(SRC, r["path"])
        if not os.path.isdir(d):
            continue
        for root, _, fs in os.walk(d):
            for f in sorted(fs):
                if not f.endswith(".md") or "~" in f:
                    continue
                rel = os.path.relpath(os.path.join(root, f), SRC)
                # an övergångsbestämmelser file holds blocks, each headed by the act that enacted it
                blocks, cur, owner = [], [], sfs
                for line in open(os.path.join(root, f), encoding="utf-8"):
                    m = HEAD.match(line.strip()) if f == "overgang.md" else None
                    if m:
                        blocks.append((owner, " ".join(cur))); cur, owner = [], m.group(1)
                    else:
                        cur.append(line.strip())
                blocks.append((owner, " ".join(cur)))
                for owner, text in blocks:
                    for s in sentences(text):
                        if not (REF.search(s) and WHERE.search(s) and NEW.search(s)):
                            continue
                        named = [x for x in SFS.findall(s) if x != owner and x in laws
                                 and laws[x]["status"] == "repealed"]
                        olds = named or sorted(repealed_by.get(owner, ()))
                        for old in olds:
                            out.append([old, owner, rel, s[:300]])
    out.sort()
    with open(os.path.join(ROOT, "results", "redirects.csv"), "w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh, lineterminator="\n")
        w.writerow(["old_act", "rule_act", "rule_file", "words"])
        w.writerows(out)
    print(len(out), "redirect rows,", len({o[0] for o in out}), "replaced acts covered")


if __name__ == "__main__":
    main()
