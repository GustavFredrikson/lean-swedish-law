import SweLaw.Kernel.Scope
import SweLaw.D.D8

namespace SweLaw.Scope.Sc8
open SweLaw

/-- Definitions in `SweLaw.D.D8.defs` (by position) of terms defined in more than one act, with the act, chapter or paragraph their scope words name. -/
def claims : List (Nat × String × ScopeObj) := [
  (11, "rapporteringsperiod", .act "sfs-2022-70"),
  (12, "rapporteringsperiod", .act "sfs-2024-173"),
  (13, "rapporteringspliktig jurisdiktion", .act "sfs-2022-1682"),
  (14, "rapporteringspliktig jurisdiktion", .act "sfs-2025-1378"),
  (15, "rapporteringspliktig jurisdiktion", .act "sfs-2026-300"),
  (34, "region", .act "sfs-2008-344"),
  (35, "region", .act "sfs-2008-347"),
  (36, "region", .act "sfs-2013-407"),
  (39, "regionalt utvecklingsarbete", .act "sfs-2010-630"),
  (40, "regionalt utvecklingsarbete", .act "sfs-2017-583"),
  (45, "registreringsmyndigheten", .act "sfs-1995-1554"),
  (46, "registreringsmyndigheten", .act "sfs-1995-1633"),
  (47, "reglerad marknad", .act "sfs-1991-980"),
  (48, "reglerad marknad", .act "sfs-1998-1479"),
  (49, "reglerad marknad", .act "sfs-2007-528"),
  (50, "reglerad marknad", .act "sfs-2016-1307"),
  (67, "restprodukt", .act "sfs-2010-598"),
  (68, "restprodukt", .act "sfs-2013-253"),
  (80, "rotation", .act "sfs-2021-996"),
  (81, "rotation", .act "sfs-2022-1274"),
  (92, "rörlighetsdirektivet", .act "sfs-2005-716"),
  (93, "rörlighetsdirektivet", .act "sfs-2006-97"),
  (97, "sambo", .chapter "sfs-1970-994" "12"),
  (98, "sambo", .chapter "sfs-1995-239" "10"),
  (105, "samla in avfall separat", .act "sfs-2020-614"),
  (106, "samla in avfall separat", .act "sfs-2021-1001"),
  (111, "samverkande system", .act "sfs-1991-980"),
  (112, "samverkande system", .act "sfs-1999-1309"),
  (123, "schengenkonventionen", .act "sfs-2005-716"),
  (124, "schengenkonventionen", .act "sfs-2006-97"),
  (125, "schengenvisering", .act "sfs-2005-716"),
  (126, "schengenvisering", .act "sfs-2006-97"),
  (128, "screeningförordningen", .act "sfs-2005-429"),
  (129, "screeningförordningen", .act "sfs-2005-716"),
  (130, "screeningförordningen", .act "sfs-2006-97"),
  (131, "screeningförordningen", .act "sfs-2017-193"),
  (142, "sjöman", .act "sfs-1973-282"),
  (143, "sjöman", .act "sfs-1983-929"),
  (160, "skor", .act "sfs-1995-669"),
  (161, "skor", .act "sfs-1995-670"),
  (162, "skorsten", .act "sfs-2013-252"),
  (163, "skorsten", .act "sfs-2013-253"),
  (170, "skyddsgrundsförordningen", .act "sfs-2005-716"),
  (171, "skyddsgrundsförordningen", .act "sfs-2006-97"),
  (172, "skyddsgrundsförordningen", .act "sfs-2022-700"),
  (178, "sluten vård", .act "sfs-2017-30"),
  (179, "sluten vård", .act "sfs-2023-30"),
  (181, "släppa ut på den svenska marknaden", .act "sfs-2021-1000"),
  (182, "släppa ut på den svenska marknaden", .act "sfs-2021-1001"),
  (183, "släppa ut på den svenska marknaden", .act "sfs-2021-996"),
  (184, "släppa ut på den svenska marknaden", .act "sfs-2021-998"),
  (185, "släppa ut på den svenska marknaden", .act "sfs-2021-999"),
  (186, "släppa ut på den svenska marknaden", .act "sfs-2022-1274"),
  (187, "släppa ut på marknaden", .act "sfs-1998-1709"),
  (188, "släppa ut på marknaden", .act "sfs-2008-245"),
  (189, "släppa ut på marknaden", .act "sfs-2011-13"),
  (190, "släppa ut på marknaden", .act "sfs-2012-503"),
  (191, "släppas för konsumtion", .act "sfs-1994-1776"),
  (192, "släppas för konsumtion", .act "sfs-2022-155"),
  (193, "släppas för konsumtion", .act "sfs-2022-156")]

/-- Each claim names its definition's term, and its scope object covers the place of the definition. -/
theorem covers : ScopeObj.checkAll SweLaw.D.D8.defs claims = true := by decide +kernel

end SweLaw.Scope.Sc8
