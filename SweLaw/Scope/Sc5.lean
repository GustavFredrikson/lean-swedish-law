import SweLaw.Kernel.Scope
import SweLaw.D.D5

namespace SweLaw.Scope.Sc5
open SweLaw

/-- Definitions in `SweLaw.D.D5.defs` (by position) of terms defined in more than one act, with the act, chapter or paragraph their scope words name. -/
def claims : List (Nat × String × ScopeObj) := [
  (1, "infrastrukturavgift", .act "sfs-2014-52"),
  (2, "infrastrukturavgift", .act "sfs-2024-172"),
  (5, "ingrepp i köldmediesystem", .act "sfs-2016-1128"),
  (6, "ingrepp i köldmediesystem", .act "sfs-2016-1129"),
  (23, "insiderinformation", .act "sfs-2016-1307"),
  (24, "insiderinformation", .act "sfs-2018-1625"),
  (58, "järnvägsfordon", .act "sfs-2008-475"),
  (59, "järnvägsfordon", .act "sfs-2011-725"),
  (66, "kapitalbas", .act "sfs-2007-528"),
  (67, "kapitalbas", .act "sfs-2010-751"),
  (74, "kemiskt växtskyddsmedel", .act "sfs-2013-63"),
  (75, "kemiskt växtskyddsmedel", .act "sfs-2014-425"),
  (81, "klimatskärm", .act "sfs-2006-985"),
  (82, "klimatskärm", .act "sfs-2011-338"),
  (83, "klimatskärm", .act "sfs-2023-402"),
  (95, "kollektivtrafik", .act "sfs-2016-836"),
  (96, "kollektivtrafik", .act "sfs-2026-1391"),
  (101, "kommunal nämnd", .act "sfs-2011-13"),
  (102, "kommunal nämnd", .act "sfs-2014-425"),
  (106, "kompatibilitet", .act "sfs-2008-486"),
  (107, "kompatibilitet", .act "sfs-2022-260"),
  (111, "koncern", .act "sfs-1987-1245"),
  (112, "koncern", .chapter "sfs-1999-1229" "11a"),
  (113, "koncern", .chapter "sfs-1999-1229" "39b"),
  (114, "koncern", .chapter "sfs-1999-1229" "40"),
  (115, "koncern", .chapter "sfs-1999-1229" "43"),
  (116, "koncern", .act "sfs-2007-528"),
  (117, "koncernföretag", .act "sfs-1994-1220"),
  (118, "koncernföretag", .act "sfs-1995-1554"),
  (119, "koncernföretag", .act "sfs-2005-551"),
  (120, "koncernföretag", .act "sfs-2018-672"),
  (125, "konsument", .act "sfs-2003-862"),
  (126, "konsument", .act "sfs-2004-347"),
  (127, "konsument", .act "sfs-2008-263"),
  (128, "konsument", .act "sfs-2008-486"),
  (129, "konsument", .act "sfs-2010-751"),
  (130, "konsument", .act "sfs-2016-1067"),
  (131, "konsument", .act "sfs-2022-260"),
  (132, "konsument", .act "sfs-2023-730"),
  (133, "konsumentelavfall", .act "sfs-2020-614"),
  (134, "konsumentelavfall", .act "sfs-2022-1276"),
  (150, "konventionsstat", .chapter "sfs-1994-1009" "10a"),
  (151, "konventionsstat", .chapter "sfs-1994-1009" "13"),
  (152, "konventionsstat", .act "sfs-2010-950"),
  (153, "konvertering", .act "sfs-2005-551"),
  (154, "konvertering", .act "sfs-2016-1128"),
  (170, "kreditinstitut", .act "sfs-2003-1223"),
  (171, "kreditinstitut", .act "sfs-2007-528"),
  (172, "kreditinstitut", .act "sfs-2010-751"),
  (177, "krigsmateriel", .act "sfs-2007-704"),
  (178, "krigsmateriel", .act "sfs-2011-67"),
  (179, "krigsmateriel", .act "sfs-2012-114"),
  (180, "krigsmateriel", .act "sfs-2014-1448"),
  (196, "kvalificerat innehav", .act "sfs-2007-528"),
  (197, "kvalificerat innehav", .act "sfs-2010-751")]

/-- Each claim names its definition's term, and its scope object covers the place of the definition. -/
theorem covers : ScopeObj.checkAll SweLaw.D.D5.defs claims = true := by decide +kernel

end SweLaw.Scope.Sc5
