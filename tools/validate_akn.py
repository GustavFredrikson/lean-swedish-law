#!/usr/bin/env python3
"""Validate Akoma Ntoso files against the vendored OASIS Akoma Ntoso 3.0 XSD (schemas/akn30/), and check the links.

  tools/validate_akn.py <dir-or-file> [...]

Needs lxml (tools/requirements-akn.txt). For every file:
  1. the XSD (schemas/akn30/akomantoso30.xsd, which imports schemas/akn30/xml.xsd) accepts it;
  2. every eId is unique in the file;
  3. every href "#x" (ref, noteRef) names an eId in the same file;
  4. every href "<work URI>#x" whose work is among the files checked names an eId in that file;
  5. no two files share an FRBR work URI.
A link to a whole act ("<work URI>" without "#") is not checked: it may name a repealed act, which is not exported.
Exits 1 if any file fails, and prints one line per failure (the first 50) and the totals.
"""
import glob, os, sys
from lxml import etree

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
XSD = os.path.join(ROOT, "schemas", "akn30", "akomantoso30.xsd")
NS = {"a": "http://docs.oasis-open.org/legaldocml/ns/akn/3.0"}


def main():
    args = sys.argv[1:] or [os.path.join(ROOT, "build", "akn")]
    files = []
    for p in args:
        files += sorted(glob.glob(os.path.join(p, "*.xml"))) if os.path.isdir(p) else [p]
    if not files:
        sys.exit("no files to validate")
    schema = etree.XMLSchema(etree.parse(XSD))
    parser = etree.XMLParser(resolve_entities=False, no_network=True)
    errors, eids, hrefs, failed = [], {}, [], set()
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
        for el in doc.xpath("//a:ref | //a:noteRef", namespaces=NS):
            h = el.get("href")
            if not h:
                errors.append(f"{os.path.basename(f)}:{el.sourceline}: <{etree.QName(el).localname}> has no href")
                failed.add(f)
            elif h.startswith("#"):
                if h[1:] not in seen:
                    errors.append(f"{os.path.basename(f)}:{el.sourceline}: href {h} names no eId"); failed.add(f)
            else:
                hrefs.append((f, el.sourceline, h))
    n_cross = 0
    for f, line, h in hrefs:
        work, _, frag = h.partition("#")
        if frag and work in eids:
            n_cross += 1
            if frag not in eids[work]:
                errors.append(f"{os.path.basename(f)}:{line}: href {h} names no eId in that act")
                failed.add(f)
    n_ok = len(files) - len(failed)
    for e in errors[:50]:
        print(e)
    print(f"{len(files)} files, {n_ok} pass, {len(files) - n_ok} fail; XSD {XSD[len(ROOT) + 1:]}; "
          f"{n_cross} cross-act eId links checked")
    sys.exit(1 if errors else 0)


if __name__ == "__main__":
    main()
