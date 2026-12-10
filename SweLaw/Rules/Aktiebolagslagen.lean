import SweLaw.Kernel.Basic
import SweLaw.S.y2005

/-!
# Aktiebolagslagen (2005:551) — Swedish Companies Act

End-to-end Lean 4 formalization of minimum share capital (`1 kap. 5 §`, `1 kap. 14 §`)
and the mandatory control balance sheet trigger (*kontrollbalansräkning*, `25 kap. 13 §`),
linked directly to kernel-verified `Loc` coordinates in `SweLaw.S.y2005.cat`.
-/

namespace SweLaw.Rules.Aktiebolagslagen
open SweLaw

/-! ## Kernel-verified statutory coordinates in `SweLaw.S.y2005` -/

/-- 1 kap. 5 § st. 1: Minimum share capital for private AB = 25,000 SEK. -/
noncomputable def loc_1_5_st1 : Loc :=
  ⟨SweLaw.S.y2005.cat, 62, "sfs-2005-551", some 4, "1:5", "st-1", some 0⟩

/-- 1 kap. 14 § st. 1: Minimum share capital for public AB (publ) = 500,000 SEK. -/
noncomputable def loc_1_14_st1 : Loc :=
  ⟨SweLaw.S.y2005.cat, 62, "sfs-2005-551", some 17, "1:14", "st-1", some 0⟩

/-- 25 kap. 13 § st. 1: Mandatory *kontrollbalansräkning* when equity < half of registered share capital. -/
noncomputable def loc_25_13_st1 : Loc :=
  ⟨SweLaw.S.y2005.cat, 62, "sfs-2005-551", some 896, "25:13", "st-1", some 0⟩

noncomputable def citedProvisions : List Loc :=
  [loc_1_5_st1, loc_1_14_st1, loc_25_13_st1]

/-- Every formalized provision of Aktiebolagslagen (2005:551) exists and is in force. -/
theorem provisions_in_force : citedProvisions.all Loc.inForce = true := by
  decide +kernel

/-! ## Statutory formulas (amounts in SEK) -/

inductive CompanyKind where
  | privateAB
  | publicAB
  deriving DecidableEq, Repr, Inhabited

/-- 1 kap. 5 § & 14 §: Minimum registered share capital in SEK. -/
def minShareCapitalSEK : CompanyKind → Nat
  | .privateAB => 25000
  | .publicAB => 500000

/-- Whether a company's registered share capital meets the statutory minimum. -/
def validShareCapital (k : CompanyKind) (shareCapitalSEK : Nat) : Prop :=
  minShareCapitalSEK k ≤ shareCapitalSEK

/-- 25 kap. 13 § st. 1: Control balance sheet (*kontrollbalansräkning*) is triggered when `2 * equity < shareCapital`. -/
def controlBalanceTriggered (equitySEK shareCapitalSEK : Nat) : Bool :=
  decide (2 * equitySEK < shareCapitalSEK)

/-! ## Machine-checked properties -/

/-- Public AB minimum share capital is exactly 20× the private AB minimum. -/
theorem public_eq_20x_private :
    minShareCapitalSEK .publicAB = 20 * minShareCapitalSEK .privateAB := by
  decide

/-- Any valid public AB automatically satisfies the private AB share capital requirement. -/
theorem valid_public_implies_valid_private {c : Nat}
    (h : validShareCapital .publicAB c) : validShareCapital .privateAB c := by
  simp only [validShareCapital, minShareCapitalSEK] at h ⊢
  omega

/-- A company whose equity is at least its registered share capital never triggers `kontrollbalansräkning`. -/
theorem full_equity_never_triggers {eq cap : Nat} (h : cap ≤ eq) :
    controlBalanceTriggered eq cap = false := by
  simp only [controlBalanceTriggered, decide_eq_false_iff_not]
  omega

/-- Zero equity in any validly capitalized AB always triggers `kontrollbalansräkning`. -/
theorem zero_equity_always_triggers (k : CompanyKind) {cap : Nat} (h : validShareCapital k cap) :
    controlBalanceTriggered 0 cap = true := by
  have hpos : 0 < cap := by
    cases k <;> simp only [validShareCapital, minShareCapitalSEK] at h <;> omega
  simp only [controlBalanceTriggered, decide_eq_true_eq]
  omega

/-- Concrete thresholds: private AB at 25,000 SEK triggers at 12,499 SEK equity, not at 12,500 SEK. -/
theorem examples_abl :
    controlBalanceTriggered 12499 25000 = true ∧
    controlBalanceTriggered 12500 25000 = false ∧
    controlBalanceTriggered 249999 500000 = true ∧
    controlBalanceTriggered 250000 500000 = false := by
  decide

end SweLaw.Rules.Aktiebolagslagen
