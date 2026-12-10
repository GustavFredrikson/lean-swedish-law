import SweLaw.Kernel.Basic
import SweLaw.S.d1960

/-!
# Upphovsrättslagen (1960:729) — Copyright Act (Protection Terms)

End-to-end Lean 4 formalization of Sweden's statutory copyright protection duration
(`43 §`: 70 years post-mortem, `44 §`: 70 years from publication for anonymous works)
and database/catalogue right (`49 §`: 15 years), linked directly to kernel-verified
`Loc` coordinates in `SweLaw.S.d1960.cat`.
-/

namespace SweLaw.Rules.Upphovsratt
open SweLaw

/-! ## Kernel-verified statutory coordinates in `SweLaw.S.d1960` -/

/-- 43 § st. 1: Copyright lasts until the end of the 70th year after the author's death year. -/
noncomputable def loc_43_st1 : Loc :=
  ⟨SweLaw.S.d1960.cat, 48, "sfs-1960-729", some 102, "4:43", "st-1", some 0⟩

/-- 44 § st. 1: Anonymous/pseudonymous works last 70 years after publication year. -/
noncomputable def loc_44_st1 : Loc :=
  ⟨SweLaw.S.d1960.cat, 48, "sfs-1960-729", some 103, "4:44", "st-1", some 0⟩

/-- 49 § st. 2: Catalogue/database right (*katalogskydd*) lasts 15 years after production/publication year. -/
noncomputable def loc_49_st2 : Loc :=
  ⟨SweLaw.S.d1960.cat, 48, "sfs-1960-729", some 117, "5:49", "st-2", some 1⟩

noncomputable def citedProvisions : List Loc :=
  [loc_43_st1, loc_44_st1, loc_49_st2]

/-- Every formalized provision of Upphovsrättslagen (1960:729) exists and is in force. -/
theorem provisions_in_force : citedProvisions.all Loc.inForce = true := by
  decide +kernel

/-! ## Statutory protection windows (calendar years) -/

def copyrightPostMortemYears : Nat := 70
def catalogueProtectionYears : Nat := 15

/-- 43 §: A work is in the public domain in `currentYear` iff `deathYear + 70 < currentYear`. -/
def inPublicDomain (deathYear currentYear : Nat) : Bool :=
  decide (deathYear + copyrightPostMortemYears < currentYear)

/-- 49 § st. 2: Catalogue right has expired in `currentYear` iff `baseYear + 15 < currentYear`. -/
def catalogueExpired (baseYear currentYear : Nat) : Bool :=
  decide (baseYear + catalogueProtectionYears < currentYear)

/-! ## Machine-checked properties -/

/-- Standard copyright term strictly outlasts catalogue/database protection (`15 < 70`). -/
theorem copyright_longer_than_catalogue :
    catalogueProtectionYears < copyrightPostMortemYears := by
  decide

/-- Irreversibility: once a work enters the public domain, it stays in the public domain in all later years. -/
theorem public_domain_mono {d y₁ y₂ : Nat} (hle : y₁ ≤ y₂)
    (h : inPublicDomain d y₁ = true) : inPublicDomain d y₂ = true := by
  simp only [inPublicDomain, decide_eq_true_eq] at h ⊢
  omega

/-- If copyright has expired for a work whose base year is `b`, catalogue protection from `b` has also expired. -/
theorem copyright_expired_implies_catalogue_expired {b y : Nat}
    (h : inPublicDomain b y = true) : catalogueExpired b y = true := by
  simp only [inPublicDomain, catalogueExpired, decide_eq_true_eq] at h ⊢
  simp only [copyrightPostMortemYears, catalogueProtectionYears] at h ⊢
  omega

/-- Concrete 2026 public-domain boundary: authors who died in 1955 entered public domain on 1 Jan 2026;
    authors who died in 1956 remain protected through 31 Dec 2026. -/
theorem examples_upphovsratt_2026 :
    inPublicDomain 1955 2026 = true ∧
    inPublicDomain 1956 2026 = false ∧
    catalogueExpired 2010 2026 = true ∧
    catalogueExpired 2011 2026 = false := by
  decide

end SweLaw.Rules.Upphovsratt
