import SweLaw.Kernel.Scope
import SweLaw.D.D11

namespace SweLaw.Scope.Sc11
open SweLaw

/-- Definitions in `SweLaw.D.D11.defs` (by position) of terms defined in more than one act, with the act, chapter or paragraph their scope words name. -/
def claims : List (Nat × String × ScopeObj) := [
  (1, "väg", .act "sfs-2006-418"),
  (2, "väg", .act "sfs-2007-1157"),
  (3, "väg", .act "sfs-2025-753"),
  (4, "vägavsnitt", .act "sfs-2014-52"),
  (5, "vägavsnitt", .act "sfs-2024-172"),
  (8, "vägtrafikregistret", .act "sfs-2020-750"),
  (9, "vägtrafikregistret", .act "sfs-2025-1574"),
  (15, "värdepapperscentral", .act "sfs-1998-1479"),
  (16, "värdepapperscentral", .act "sfs-1999-1309"),
  (17, "värdepapperscentral", .act "sfs-2007-528"),
  (20, "värdepappersinstitut", .act "sfs-1998-1479"),
  (21, "värdepappersinstitut", .act "sfs-2007-528"),
  (23, "värdeöverföring", .chapter "sfs-1999-1229" "43"),
  (24, "värdeöverföring", .act "sfs-2005-551"),
  (25, "värdeöverföring", .act "sfs-2010-800"),
  (26, "värdeöverföring", .act "sfs-2018-672"),
  (27, "värdeöverföring", .act "sfs-2022-900"),
  (35, "vårdgivare", .act "sfs-1996-799"),
  (36, "vårdgivare", .act "sfs-2009-302"),
  (37, "vårdgivare", .act "sfs-2010-659"),
  (38, "vårdgivare", .act "sfs-2017-30"),
  (43, "yrkesmässig aktivitet", .act "sfs-2016-1067"),
  (44, "yrkesmässig aktivitet", .act "sfs-2018-696"),
  (63, "årsproduktion", .act "sfs-2021-1234"),
  (64, "årsproduktion", .act "sfs-2022-156"),
  (68, "återkallelse", .paragraph "sfs-1998-488" "5:16"),
  (69, "återkallelse", .paragraph "sfs-1998-488" "5:20"),
  (70, "återkallelse", .paragraph "sfs-1998-488" "5:24"),
  (71, "återkallelse", .paragraph "sfs-1998-488" "5:25"),
  (72, "återkallelse", .act "sfs-2012-861"),
  (80, "öppenhetsdirektivet", .act "sfs-1991-980"),
  (81, "öppenhetsdirektivet", .act "sfs-2007-528"),
  (82, "öppenvårdsapotek", .act "sfs-2009-367"),
  (83, "öppenvårdsapotek", .act "sfs-2009-730"),
  (84, "öppenvårdsapotek", .act "sfs-2016-526"),
  (85, "östersjöområdet", .act "sfs-2011-1494"),
  (86, "östersjöområdet", .act "sfs-2014-509")]

/-- Each claim names its definition's term, and its scope object covers the place of the definition. -/
theorem covers : ScopeObj.checkAll SweLaw.D.D11.defs claims = true := by decide +kernel

end SweLaw.Scope.Sc11
