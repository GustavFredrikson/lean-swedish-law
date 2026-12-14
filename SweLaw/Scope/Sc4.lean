import SweLaw.Kernel.Scope
import SweLaw.D.D4

namespace SweLaw.Scope.Sc4
open SweLaw

/-- Definitions in `SweLaw.D.D4.defs` (by position) of terms defined in more than one act, with the act, chapter or paragraph their scope words name. -/
def claims : List (Nat × String × ScopeObj) := [
  (4, "förnybara bränslen", .act "sfs-2010-598"),
  (5, "förnybara bränslen", .act "sfs-2025-1487"),
  (6, "förnybara bränslen", .act "sfs-2025-589"),
  (7, "förnybara bränslen av icke-biologiskt ursprung", .act "sfs-2010-598"),
  (8, "förnybara bränslen av icke-biologiskt ursprung", .act "sfs-2025-589"),
  (13, "förordningen om återvändandegränsförfarande", .act "sfs-2005-716"),
  (14, "förordningen om återvändandegränsförfarande", .act "sfs-2006-97"),
  (15, "föroreningsskada", .chapter "sfs-1998-808" "10"),
  (16, "föroreningsskada", .act "sfs-2013-250"),
  (17, "föroreningsskada", .act "sfs-2022-98"),
  (19, "förpackningsavfall", .act "sfs-2020-614"),
  (20, "förpackningsavfall", .act "sfs-2022-1274"),
  (25, "försäkrad", .chapter "sfs-1995-239" "10"),
  (26, "försäkrad", .act "sfs-2005-104"),
  (58, "geologisk lagring av koldioxid", .act "sfs-2014-21"),
  (59, "geologisk lagring av koldioxid", .act "sfs-2024-626"),
  (61, "glesbygd", .act "sfs-1979-230"),
  (62, "glesbygd", .act "sfs-2022-1467"),
  (65, "godkännandemyndighet", .act "sfs-1989-149"),
  (66, "godkännandemyndighet", .act "sfs-1998-1709"),
  (67, "godkännandemyndighet", .act "sfs-2011-318"),
  (128, "hovrätten", .act "sfs-1980-1030"),
  (129, "hovrätten", .act "sfs-1996-381"),
  (130, "hushåll", .act "sfs-2020-614"),
  (131, "hushåll", .act "sfs-2025-1574"),
  (133, "huvudman", .act "sfs-1990-1144"),
  (134, "huvudman", .act "sfs-1991-931"),
  (135, "huvudman", .act "sfs-2004-100"),
  (136, "huvudman", .act "sfs-2006-412"),
  (137, "huvudman", .act "sfs-2006-924"),
  (138, "huvudman", .act "sfs-2017-30"),
  (139, "huvudman", .act "sfs-2022-98"),
  (144, "hälso- och sjukvård", .act "sfs-1996-799"),
  (145, "hälso- och sjukvård", .act "sfs-2010-659"),
  (146, "hälso- och sjukvård", .act "sfs-2014-821"),
  (147, "hälso- och sjukvård", .act "sfs-2015-155"),
  (148, "hälso- och sjukvård", .act "sfs-2017-30"),
  (149, "hälso- och sjukvård", .act "sfs-2023-30"),
  (150, "hälso- och sjukvård", .act "sfs-2023-490"),
  (151, "hälso- och sjukvårdspersonal", .act "sfs-2010-659"),
  (152, "hälso- och sjukvårdspersonal", .act "sfs-2022-1250"),
  (153, "hälso- och sjukvårdsverksamhet", .act "sfs-2020-193"),
  (154, "hälso- och sjukvårdsverksamhet", .act "sfs-2021-313"),
  (160, "högskola", .act "sfs-2010-543"),
  (161, "högskola", .act "sfs-2010-718"),
  (162, "högskola", .act "sfs-2022-1461"),
  (163, "högskola", .act "sfs-2024-672"),
  (164, "högskolor", .act "sfs-2008-1101"),
  (165, "högskolor", .act "sfs-2009-769"),
  (166, "högskolor", .act "sfs-2011-183"),
  (167, "högskolor", .act "sfs-2011-686"),
  (168, "högskolor", .act "sfs-2011-689"),
  (169, "högskolor", .act "sfs-2016-705"),
  (170, "högskolor", .act "sfs-2018-1519"),
  (171, "högskolor", .act "sfs-2021-1336"),
  (172, "högskolor", .act "sfs-2022-1515"),
  (189, "import", .act "sfs-2016-1067"),
  (190, "import", .act "sfs-2018-696"),
  (191, "importör", .act "sfs-2012-861"),
  (192, "importör", .act "sfs-2016-392")]

/-- Each claim names its definition's term, and its scope object covers the place of the definition. -/
theorem covers : ScopeObj.checkAll SweLaw.D.D4.defs claims = true := by decide +kernel

end SweLaw.Scope.Sc4
