import SweLaw.Kernel.Scope
import SweLaw.D.D6

namespace SweLaw.Scope.Sc6
open SweLaw

/-- Definitions in `SweLaw.D.D6.defs` (by position) of terms defined in more than one act, with the act, chapter or paragraph their scope words name. -/
def claims : List (Nat × String × ScopeObj) := [
  (0, "kvicksilver", .act "sfs-1998-944"),
  (1, "kvicksilver", .act "sfs-2013-253"),
  (3, "kväveoxider", .act "sfs-2010-477"),
  (4, "kväveoxider", .act "sfs-2013-253"),
  (23, "köldmediesystem", .act "sfs-2016-1128"),
  (24, "köldmediesystem", .act "sfs-2016-1129"),
  (25, "köldmedium", .act "sfs-2016-1128"),
  (26, "köldmedium", .act "sfs-2016-1129"),
  (44, "leasing", .act "sfs-2020-486"),
  (45, "leasing", .act "sfs-2020-750"),
  (46, "leasing", .act "sfs-2025-1574"),
  (76, "läkemedel", .act "sfs-2002-160"),
  (77, "läkemedel", .act "sfs-2009-1031"),
  (78, "läkemedel", .act "sfs-2011-13"),
  (102, "markanvisning", .act "sfs-2010-900"),
  (103, "markanvisning", .act "sfs-2014-899"),
  (109, "marknadskontrollmyndighet", .act "sfs-2014-1039"),
  (110, "marknadskontrollmyndighet", .act "sfs-2018-550"),
  (111, "marknadskontrollmyndighet", .act "sfs-2018-551"),
  (112, "marknadsmissbruksförordningen", .act "sfs-1991-980"),
  (113, "marknadsmissbruksförordningen", .act "sfs-2007-528"),
  (114, "marknadsmissbruksförordningen", .act "sfs-2016-1307"),
  (138, "medling", .act "sfs-2002-445"),
  (139, "medling", .act "sfs-2011-860"),
  (141, "medverkan", .act "sfs-2004-559"),
  (142, "medverkan", .act "sfs-2006-477"),
  (143, "medverkan", .act "sfs-2008-9"),
  (163, "miljötillstånd", .act "sfs-2010-1341"),
  (164, "miljötillstånd", .act "sfs-2025-27"),
  (196, "märkning", .act "sfs-1975-49"),
  (197, "märkning", .act "sfs-2001-1084")]

/-- Each claim names its definition's term, and its scope object covers the place of the definition. -/
theorem covers : ScopeObj.checkAll SweLaw.D.D6.defs claims = true := by decide +kernel

end SweLaw.Scope.Sc6
