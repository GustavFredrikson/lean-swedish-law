import SweLaw.Kernel.Scope
import SweLaw.D.D0

namespace SweLaw.Scope.Sc0
open SweLaw

/-- Definitions in `SweLaw.D.D0.defs` (by position) of terms defined in more than one act, with the act, chapter or paragraph their scope words name. -/
def claims : List (Nat × String × ScopeObj) := [
  (9, "akvaponi", .act "sfs-2022-1461"),
  (10, "akvaponi", .act "sfs-2022-1826"),
  (32, "ammunition", .act "sfs-1998-944"),
  (33, "ammunition", .act "sfs-2026-408"),
  (45, "anläggning", .act "sfs-2016-1128"),
  (46, "anläggning", .act "sfs-2016-1129"),
  (47, "anläggning", .act "sfs-2020-1173"),
  (48, "anläggning", .act "sfs-2025-588"),
  (57, "anmodad myndighet", .act "sfs-2011-1537"),
  (58, "anmodad myndighet", .act "sfs-2021-88"),
  (59, "anmält avvecklingssystem", .act "sfs-1991-980"),
  (60, "anmält avvecklingssystem", .act "sfs-1999-1309"),
  (61, "anmält avvecklingssystem", .act "sfs-2015-1016"),
  (70, "användare", .act "sfs-2010-1045"),
  (71, "användare", .chapter "sfs-2011-1244" "33b"),
  (86, "asyl- och migrationshanteringsförordningen", .act "sfs-2005-429"),
  (87, "asyl- och migrationshanteringsförordningen", .act "sfs-2005-716"),
  (88, "asyl- och migrationshanteringsförordningen", .act "sfs-2006-97"),
  (89, "asyl- och migrationshanteringsförordningen", .act "sfs-2017-193"),
  (90, "asylprocedurförordningen", .act "sfs-2005-429"),
  (91, "asylprocedurförordningen", .act "sfs-2005-716"),
  (92, "asylprocedurförordningen", .act "sfs-2006-97"),
  (93, "asylprocedurförordningen", .act "sfs-2017-193"),
  (94, "asylprocedurförordningen", .act "sfs-2022-700"),
  (106, "avfall", .act "sfs-1998-808"),
  (107, "avfall", .act "sfs-2009-1031"),
  (108, "avfall", .act "sfs-2010-598"),
  (121, "avgiftssystem", .act "sfs-2014-52"),
  (122, "avgiftssystem", .act "sfs-2024-172"),
  (123, "avgörande", .act "sfs-1965-723"),
  (124, "avgörande", .act "sfs-1976-108"),
  (138, "badvatten", .act "sfs-2004-660"),
  (139, "badvatten", .act "sfs-2008-218"),
  (148, "barn", .act "sfs-2005-716"),
  (149, "barn", .act "sfs-2007-606"),
  (150, "barn", .chapter "sfs-2010-800" "6"),
  (155, "batteri", .act "sfs-2008-834"),
  (156, "batteri", .act "sfs-2020-614"),
  (160, "bebyggelse", .act "sfs-2010-900"),
  (161, "bebyggelse", .act "sfs-2021-808"),
  (171, "behörig myndighet", .act "sfs-1990-314"),
  (172, "behörig myndighet", .act "sfs-2004-297"),
  (173, "behörig myndighet", .act "sfs-2007-528"),
  (174, "behörig myndighet", .act "sfs-2009-1079"),
  (175, "behörig myndighet", .act "sfs-2012-843"),
  (176, "behörig myndighet", .act "sfs-2026-890"),
  (179, "bekämpningsmedel", .act "sfs-1984-410"),
  (180, "bekämpningsmedel", .chapter "sfs-1998-808" "14"),
  (185, "bensin", .act "sfs-2011-319"),
  (186, "bensin", .act "sfs-2017-1201"),
  (191, "berörda dotterföretag eller berörda filialer", .act "sfs-2006-477"),
  (192, "berörda dotterföretag eller berörda filialer", .act "sfs-2008-9"),
  (195, "beskattade varor", .act "sfs-2022-155"),
  (196, "beskattade varor", .act "sfs-2022-156")]

/-- Each claim names its definition's term, and its scope object covers the place of the definition. -/
theorem covers : ScopeObj.checkAll SweLaw.D.D0.defs claims = true := by decide +kernel

end SweLaw.Scope.Sc0
