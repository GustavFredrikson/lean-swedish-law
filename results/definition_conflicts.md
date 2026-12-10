# Cross-Statute Statutory Definition Overlap & Divergence Audit

Cross-joining the **kernel-checked statutory definitions** (`SweLaw/D`) with the SFS cross-reference graph identifies **127 legal terms** defined in 2+ statutes where the defining statutes **directly cite each other**.

Some of these are intentional harmonization (e.g. `EES`, `unionstullkodexen`, `polymer`). Others are **divergences**: connected statutes give the same term different meanings. Each definition is scoped to its own act or chapter ("i denna lag", "i detta kapitel"), so a divergence is not a contradiction in law. It is a place where a reader moving between the acts must take care, and where a drafter may want to check that the difference is intended.

## Highlighted divergences

1. **`företag` (10 statutes, 11 direct cross-ref pairs, incl. `1999:1229` ↔ `2011:1244`):**
   - `1998:1620` 1 §: *"Med företag avses i denna lag **fysiska och juridiska personer**."*
   - `2011:1244` (*Skatteförfarandelagen*) 33 a kap. 3 §: *"Med företag avses i detta kapitel **inte en fysisk person**."*
   - `1999:1229` (*Inkomstskattelagen*) 11 a kap. 2 §: restricted to Swedish *aktiebolag* or equivalent foreign company with permanent establishment.
   - `2022:1461` 1 kap. 4 §: anyone approved for F-skatt under `2011:1244` 9 kap. 1 §.
2. **`hälso- och sjukvård` (7 statutes, 13 direct cross-ref pairs):**
   - `2010:659` (*Patientsäkerhetslagen*) and `1996:799` include dental care (*tandvårdslagen*) and circumcision (*2001:499*); `2014:821` (*Patientlagen*) and `2017:30` (*Hälso- och sjukvårdslagen*) define it as medical prevention/treatment + ambulance transport; `2023:30` scopes it to regional responsibility while `2023:490` scopes it to municipal responsibility.
3. **`värdeöverföring` (5 statutes, 5 direct cross-ref pairs, incl. `1999:1229` ↔ `2005:551` ↔ `2010:800`):**
   - `2005:551` (*Aktiebolagslagen*) 17 kap. 1 § and `1999:1229` 43 kap. 5 § enumerate four corporate distributions; `2010:800` (*Skollagen*) 2 a kap. 17 § defines it broadly as any business transaction reducing net assets attributable to a school unit.

## Top 25 cross-referencing multi-statute terms

| Term | Statutes | Direct citing pairs | Distinct wordings | Sample citing pairs |
|---|---:|---:|---:|---|
| **hälso- och sjukvård** | 7 | 13 | 7 | `1996:799`→`2010:659`, `1996:799`→`2017:30`, `2010:659`→`1996:799` |
| **företag** | 10 | 11 | 15 | `1987:1245`→`2008:9`, `1987:1245`→`2011:427`, `1998:1620`→`1999:1229` |
| **ees** | 8 | 8 | 1 | `1991:980`→`1999:1309`, `1991:980`→`2007:528`, `1995:1571`→`2007:528` |
| **unionstullkodexen** | 6 | 7 | 4 | `1994:1776`→`2023:200`, `2018:696`→`2022:155`, `2018:696`→`2023:200` |
| **asylprocedurförordningen** | 5 | 7 | 1 | `2005:716`→`2005:429`, `2005:716`→`2022:700`, `2006:97`→`2005:429` |
| **koncernföretag** | 4 | 7 | 1 | `1994:1220`→`1995:1554`, `1995:1554`→`1994:1220`, `1995:1554`→`2005:551` |
| **producent** | 11 | 6 | 11 | `2007:186`→`2023:132`, `2008:834`→`2022:1276`, `2008:834`→`2023:132` |
| **vårdgivare** | 4 | 6 | 4 | `1996:799`→`2010:659`, `1996:799`→`2017:30`, `2009:302`→`2010:659` |
| **reglerad marknad** | 4 | 6 | 3 | `1991:980`→`2007:528`, `1998:1479`→`1991:980`, `1998:1479`→`2007:528` |
| **värdeöverföring** | 5 | 5 | 5 | `1999:1229`→`2005:551`, `1999:1229`→`2010:800`, `1999:1229`→`2018:672` |
| **konsument** | 8 | 5 | 4 | `2004:347`→`2008:486`, `2008:486`→`2004:347`, `2010:751`→`2008:486` |
| **släppa ut på marknaden** | 4 | 5 | 4 | `2008:245`→`2011:13`, `2008:245`→`2012:503`, `2011:13`→`2008:245` |
| **släppa ut på den svenska marknaden** | 6 | 5 | 3 | `2021:996`→`2021:1000`, `2021:996`→`2021:998`, `2021:996`→`2021:999` |
| **tillhandahålla på den svenska marknaden** | 6 | 5 | 2 | `2021:996`→`2021:1000`, `2021:996`→`2021:998`, `2021:996`→`2021:999` |
| **ees-stater** | 4 | 5 | 1 | `2004:559`→`2011:427`, `2006:477`→`2011:427`, `2008:9`→`2011:427` |
| **plast** | 6 | 5 | 1 | `2021:996`→`2021:1000`, `2021:996`→`2021:998`, `2021:996`→`2021:999` |
| **polymer** | 6 | 5 | 1 | `2021:996`→`2021:1000`, `2021:996`→`2021:998`, `2021:996`→`2021:999` |
| **vara etablerad i sverige** | 9 | 4 | 5 | `2021:1001`→`2022:1276`, `2021:1001`→`2025:813`, `2022:1276`→`2025:813` |
| **bilinspektör** | 4 | 4 | 4 | `1998:786`→`2002:574`, `2002:574`→`2012:211`, `2012:211`→`2002:574` |
| **förbränningsanläggning** | 4 | 4 | 4 | `2013:253`→`2020:614`, `2018:471`→`2013:252`, `2018:471`→`2013:253` |
| **näringsidkare** | 7 | 4 | 4 | `2004:347`→`2008:486`, `2008:486`→`2004:347`, `2022:260`→`2008:486` |
| **farligt avfall** | 3 | 4 | 3 | `2009:1031`→`2020:614`, `2013:319`→`2020:614`, `2020:614`→`2009:1031` |
| **verksamhet eller åtgärd för förnybar energi** | 3 | 4 | 3 | `2005:403`→`2026:399`, `2006:1043`→`2005:403`, `2006:1043`→`2026:399` |
| **asyl- och migrationshanteringsförordningen** | 4 | 4 | 1 | `2005:716`→`2005:429`, `2006:97`→`2005:429`, `2006:97`→`2005:716` |
| **emittent** | 3 | 4 | 1 | `1991:980`→`2007:528`, `1998:1479`→`1991:980`, `1998:1479`→`2007:528` |
