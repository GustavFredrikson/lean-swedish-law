# Akoma Ntoso 3.0 schema (vendored)

These two files are copied unchanged from the OASIS LegalDocML Technical Committee. `tools/validate_akn.py` checks the
Akoma Ntoso export against them, offline.

| File | Source | SHA-256 |
|---|---|---|
| `akomantoso30.xsd` | <https://docs.oasis-open.org/legaldocml/akn-core/v1.0/os/part2-specs/schemas/akomantoso30.xsd> | `6f61fe84cbb6f8cb0e8418cd67b74a63da9990e6573b5a3491f623184f45c4fd` |
| `xml.xsd` | <https://docs.oasis-open.org/legaldocml/akn-core/v1.0/os/part2-specs/schemas/xml.xsd> (imported by `akomantoso30.xsd` as `./xml.xsd`) | `61960fb3131e38022caad5360e2f33a3382578ab3c80cd58bd74320ede61b20c` |

Fetched on 14 December 2026. The schema is part of *Akoma Ntoso Version 1.0. Part 2: Specifications*, OASIS
Standard, 29 August 2018 (namespace `http://docs.oasis-open.org/legaldocml/ns/akn/3.0`).

## Licence

These files are **not** covered by the CC0 dedication of the rest of this repository.

- `akomantoso30.xsd`: Copyright (c) OASIS Open 2018. All Rights Reserved. Distributed under the OASIS IPR Policy
  and copyright notice (<https://www.oasis-open.org/policies-guidelines/ipr/>,
  TC IPR statement <https://www.oasis-open.org/committees/legaldocml/ipr.php>), which allows copies to be made and
  distributed when the copyright notice is kept. The notice is kept in the file header.
- `xml.xsd`: the W3C schema for the XML namespace (`http://www.w3.org/2001/xml.xsd`), as redistributed by OASIS.
  Copyright World Wide Web Consortium; available under the W3C Software and Document Notice and License
  (<https://www.w3.org/copyright/software-license/>).

To check the copies: `sha256sum schemas/akn30/*.xsd`.
