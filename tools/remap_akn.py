#!/usr/bin/env python3
"""Re-map the work URIs of an Akoma Ntoso export to another naming scheme.

  tools/remap_akn.py <export-dir> <map.csv> <out-dir>

The export's identifiers are local and unofficial (tools/export_akn.py, NAMING "lsl-local-1"). If an official
scheme comes, this rewrites an existing export without running the exporter again. <map.csv> has the columns
old_work_uri,new_work_uri (build it from <export-dir>/work_uris.csv, which lists every work URI with its SFS number).
Every href="..." and value="..." that is an old work URI, or starts with one followed by "/" or "#" (the expression
and manifestation URIs, "<work>#eId" links), gets the new work URI in its place; the rest of the value is kept.
eIds do not change; <lsl:naming scheme> becomes "remapped-from-<old scheme>". Text and layout are not touched (a
plain rewrite of attribute values, no XML re-serialization).
Standard library only. Writes <out-dir>/*.xml and <out-dir>/work_uris.csv, and prints the number of values rewritten.
"""
import csv, glob, os, re, sys

ATTR = re.compile(r'\b(href|value)="([^"]*)"')


def main():
    if len(sys.argv) != 4:
        sys.exit(__doc__)
    src, mp, out = sys.argv[1:]
    remap = {}
    for r in csv.DictReader(open(mp, encoding="utf-8")):
        remap[r["old_work_uri"]] = r["new_work_uri"]
    if not remap:
        sys.exit(f"{mp}: no rows")
    os.makedirs(out, exist_ok=True)
    n = 0

    def new(v):
        head, sep, frag = v.partition("#")
        k = head
        while k:
            if k in remap:
                return remap[k] + head[len(k):] + sep + frag
            k = k.rpartition("/")[0]
        return None

    def sub(m):
        nonlocal n
        v = new(m.group(2))
        if v is None:
            return m.group(0)
        n += 1
        return f'{m.group(1)}="{v}"'

    files = sorted(glob.glob(os.path.join(src, "*.xml")))
    if not files:
        sys.exit(f"{src}: no .xml files")
    for f in files:
        text = open(f, encoding="utf-8").read()
        with open(os.path.join(out, os.path.basename(f)), "w", encoding="utf-8") as fh:
            # the file no longer follows the local scheme: say so in <lsl:naming>
            text = re.sub(r'(<lsl:naming scheme=")([^"]*)"', r'\1remapped-from-\2"', ATTR.sub(sub, text))
            fh.write(text)
    wu = os.path.join(src, "work_uris.csv")
    if os.path.exists(wu):
        rows = list(csv.DictReader(open(wu, encoding="utf-8")))
        with open(os.path.join(out, "work_uris.csv"), "w", encoding="utf-8", newline="") as fh:
            w = csv.DictWriter(fh, fieldnames=list(rows[0].keys()) if rows else ["sfs"], lineterminator="\n")
            w.writeheader()
            for r in rows:
                for c in ("work_uri", "expression_uri"):
                    if r.get(c):
                        r[c] = new(r[c]) or r[c]
                if "naming" in r:
                    r["naming"] = "remapped-from-" + r["naming"]
                w.writerow(r)
    print(f"{len(files)} files, {n} values rewritten -> {out}")


if __name__ == "__main__":
    main()
