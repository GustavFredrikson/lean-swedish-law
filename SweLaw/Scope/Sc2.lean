import SweLaw.Kernel.Scope
import SweLaw.D.D2

namespace SweLaw.Scope.Sc2
open SweLaw

/-- Definitions in `SweLaw.D.D2.defs` (by position) of terms defined in more than one act, with the act, chapter or paragraph their scope words name. -/
def claims : List (Nat × String × ScopeObj) := [
  (9, "dotterföretag", .paragraph "sfs-1991-980" "4:4"),
  (10, "dotterföretag", .act "sfs-2006-477"),
  (11, "dotterföretag", .act "sfs-2008-9"),
  (12, "dotterföretag", .act "sfs-2015-911"),
  (14, "driftskompatibilitet", .act "sfs-2008-486"),
  (15, "driftskompatibilitet", .act "sfs-2022-260"),
  (17, "drifttimmar", .act "sfs-2013-252"),
  (18, "drifttimmar", .act "sfs-2018-471"),
  (27, "ees", .act "sfs-1991-980"),
  (28, "ees", .act "sfs-1995-1571"),
  (29, "ees", .act "sfs-1998-1479"),
  (30, "ees", .act "sfs-1998-488"),
  (31, "ees", .act "sfs-1999-1309"),
  (32, "ees", .act "sfs-2003-1223"),
  (33, "ees", .act "sfs-2007-528"),
  (34, "ees", .act "sfs-2011-725"),
  (38, "ees-stat", .act "sfs-2005-716"),
  (39, "ees-stat", .act "sfs-2006-97"),
  (40, "ees-stater", .act "sfs-2004-559"),
  (41, "ees-stater", .act "sfs-2006-477"),
  (42, "ees-stater", .act "sfs-2008-9"),
  (43, "ees-stater", .act "sfs-2011-427"),
  (50, "ekonomisk aktör", .act "sfs-2012-861"),
  (51, "ekonomisk aktör", .act "sfs-2016-363"),
  (52, "ekonomisk aktör", .act "sfs-2016-392"),
  (53, "ekonomisk aktör", .act "sfs-2023-132"),
  (60, "elavfall", .act "sfs-2020-614"),
  (61, "elavfall", .act "sfs-2022-1276"),
  (86, "elutrustning", .act "sfs-2020-614"),
  (87, "elutrustning", .act "sfs-2022-1276"),
  (91, "emittent", .act "sfs-1991-980"),
  (92, "emittent", .act "sfs-1998-1479"),
  (93, "emittent", .act "sfs-2007-528"),
  (101, "en kvalifikation", .act "sfs-2015-545"),
  (102, "en kvalifikation", .act "sfs-2020-268"),
  (134, "engångsplastprodukt", .act "sfs-2021-1000"),
  (135, "engångsplastprodukt", .act "sfs-2021-996"),
  (136, "engångsplastprodukt", .act "sfs-2021-998"),
  (137, "engångsplastprodukt", .act "sfs-2021-999"),
  (144, "enskild utbildningsanordnare", .act "sfs-2000-655"),
  (145, "enskild utbildningsanordnare", .chapter "sfs-2011-1108" "6"),
  (146, "enskild utbildningsanordnare", .act "sfs-2024-672"),
  (177, "ett ärende som", .act "sfs-1992-1602"),
  (178, "ett ärende som", .act "sfs-2010-1011"),
  (180, "eu", .act "sfs-2011-338"),
  (181, "eu", .act "sfs-2011-338"),
  (182, "eu", .act "sfs-2011-338"),
  (183, "eu", .act "sfs-2011-338"),
  (184, "eu", .act "sfs-2011-338"),
  (185, "eu", .act "sfs-2018-550"),
  (186, "eu", .act "sfs-2018-551"),
  (187, "eu", .act "sfs-2023-200"),
  (188, "eu eller eu-land", .act "sfs-2016-1067"),
  (189, "eu eller eu-land", .act "sfs-2018-696"),
  (191, "eu-förordningen", .act "sfs-2025-219"),
  (192, "eu-förordningen", .act "sfs-2025-606"),
  (193, "eu-förordningen", .act "sfs-2025-747"),
  (194, "eu-förordningen", .act "sfs-2025-95")]

/-- Each claim names its definition's term, and its scope object covers the place of the definition. -/
theorem covers : ScopeObj.checkAll SweLaw.D.D2.defs claims = true := by decide +kernel

end SweLaw.Scope.Sc2
