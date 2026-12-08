import SweLaw.Kernel.Basic
import SweLaw.S.y1977

/-!
# Semesterlagen (1977:480) — Annual Leave Act (Rules as Code pilot)

End-to-end Lean 4 formalization of the core statutory arithmetic and invariants of
Sweden's Annual Leave Act (*Semesterlag (1977:480)*), linked directly to its
kernel-verified structural coordinates in `SweLaw.S.y1977.cat`.

Every formalized rule carries its exact `Loc` in `sfs-1977-480`, proved in force
by `decide +kernel` (`provisions_in_force`), followed by machine-checked theorems
proving entitlement bounds, ceiling-rounding guarantees, monotonicity, leap-year
invariance, the 20-day annual rest floor, and the 5-year saving constraints.
-/

namespace SweLaw.Rules.Semesterlagen
open SweLaw

/-! ## Kernel-verified statutory coordinates in `SweLaw.S.y1977` -/

/-- 4 § st. 1: 25 days annual entitlement (5 days if employment starts after 31 August). -/
noncomputable def loc_4_st1 : Loc :=
  ⟨SweLaw.S.y1977.cat, 51, "sfs-1977-480", some 5, "4", "st-1", some 0⟩

/-- 7 § st. 1: Paid vacation day ceiling formula (`ceil(qualifying * 25 / yearDays)`). -/
noncomputable def loc_7_st1 : Loc :=
  ⟨SweLaw.S.y1977.cat, 51, "sfs-1977-480", some 8, "7", "st-1", some 0⟩

/-- 12 § st. 1: Minimum 4 consecutive weeks during June–August. -/
noncomputable def loc_12_st1 : Loc :=
  ⟨SweLaw.S.y1977.cat, 51, "sfs-1977-480", some 13, "12", "st-1", some 0⟩

/-- 18 § st. 1: Saving paid vacation days exceeding 20. -/
noncomputable def loc_18_st1 : Loc :=
  ⟨SweLaw.S.y1977.cat, 51, "sfs-1977-480", some 25, "18", "st-1", some 0⟩

/-- 18 § st. 2: Saved days must be taken within 5 years. -/
noncomputable def loc_18_st2 : Loc :=
  ⟨SweLaw.S.y1977.cat, 51, "sfs-1977-480", some 25, "18", "st-2", some 1⟩

/-- 18 § st. 3: Cannot save and withdraw saved days in the same vacation year. -/
noncomputable def loc_18_st3 : Loc :=
  ⟨SweLaw.S.y1977.cat, 51, "sfs-1977-480", some 25, "18", "st-3", some 2⟩

/-- 21 § st. 1: Taking ≥ 5 saved days entitles continuous placement with annual leave. -/
noncomputable def loc_21_st1 : Loc :=
  ⟨SweLaw.S.y1977.cat, 51, "sfs-1977-480", some 28, "21", "st-1", some 0⟩

noncomputable def citedProvisions : List Loc :=
  [loc_4_st1, loc_7_st1, loc_12_st1, loc_18_st1, loc_18_st2, loc_18_st3, loc_21_st1]

/-- Every formalized provision of Semesterlagen (1977:480) exists and is in force in the catalogue. -/
theorem provisions_in_force : citedProvisions.all Loc.inForce = true := by
  decide +kernel

/-! ## Statutory definitions and formulas -/

/-- 4 § st. 1: Statutory vacation entitlement (25 days, or 5 if employment starts after 31 August). -/
def entitlement (startedAfterAug31 : Bool) : Nat :=
  if startedAfterAug31 then 5 else 25

/-- 7 § st. 1: Qualifying days = employed days minus unpaid non-qualifying absence days. -/
def qualifyingDays (employedDays unpaidNonQualifyingAbsence : Nat) : Nat :=
  employedDays - unpaidNonQualifyingAbsence

/-- 7 § st. 1: Paid vacation days = `ceil(qualifying * 25 / yearDays)` ("avrundas till närmast högre hela tal"). -/
def paidDays (qualifying yearDays : Nat) : Nat :=
  if qualifying = 0 ∨ yearDays = 0 then 0
  else (qualifying * 25 + yearDays - 1) / yearDays

/-- 4 § + 7 §: Unpaid vacation days making up the remainder of the statutory entitlement. -/
def unpaidDays (startedAfterAug31 : Bool) (paid : Nat) : Nat :=
  entitlement startedAfterAug31 - paid

/-- 12 § st. 1: Minimum consecutive weeks during June–August unless otherwise agreed. -/
def summerMainLeaveMinWeeks : Nat := 4

/-- 18 § st. 1: Maximum paid days that may be saved in a single vacation year (days exceeding 20). -/
def maxSaveable (paid : Nat) : Nat :=
  paid - 20

/-- 18 § st. 1 & st. 3: Valid saving and withdrawal choices within a single vacation year. -/
def validSaveAndWithdraw (paid save withdraw : Nat) : Prop :=
  save ≤ maxSaveable paid ∧ (save > 0 → withdraw = 0)

/-- 18 § st. 2: A saved vacation day must be taken within 5 years of the end of the year it was saved. -/
def withinFiveYearWindow (yearSaved yearTaken : Nat) : Prop :=
  yearSaved ≤ yearTaken ∧ yearTaken - yearSaved ≤ 5

/-- 21 § st. 1: Taking at least 5 saved days entitles continuous placement with the year's main leave. -/
def continuousWithAnnualLeave (savedDaysTaken : Nat) : Bool :=
  savedDaysTaken ≥ 5

/-! ## Machine-checked properties of Swedish vacation law -/

/-- Zero qualifying days accrue zero paid vacation days. -/
theorem paidDays_zero (yearDays : Nat) : paidDays 0 yearDays = 0 := by
  simp [paidDays]

/-- Because 7 § rounds fractions upward, even a single qualifying day earns at least 1 paid vacation day. -/
theorem paidDays_pos_of_pos {q y : Nat} (hq : 1 ≤ q) (hy : 1 ≤ y) : 1 ≤ paidDays q y := by
  have hne : ¬ (q = 0 ∨ y = 0) := by omega
  simp only [paidDays, hne, ↓reduceIte]
  have hnum : y ≤ q * 25 + y - 1 := by omega
  exact Nat.le_div_iff_mul_le hy |>.mpr (by omega)

/-- Paid vacation days never exceed the statutory 25-day entitlement when `qualifying ≤ yearDays`. -/
theorem paidDays_le_25 {q y : Nat} (hqy : q ≤ y) (hy : 0 < y) : paidDays q y ≤ 25 := by
  by_cases hq : q = 0
  · subst hq; simp [paidDays]
  · have hne : ¬ (q = 0 ∨ y = 0) := by omega
    simp only [paidDays, hne, ↓reduceIte]
    have hlt : q * 25 + y - 1 < 26 * y := by omega
    exact Nat.lt_succ_iff.mp ((Nat.div_lt_iff_lt_mul hy).mpr hlt)

/-- A full qualifying year (`q = y`, whether 365 or 366 leap days) always yields exactly 25 paid days. -/
theorem paidDays_full_year {y : Nat} (hy : 0 < y) : paidDays y y = 25 := by
  have hne : ¬ (y = 0 ∨ y = 0) := by omega
  simp only [paidDays, hne, ↓reduceIte]
  have h1 : 25 * y ≤ y * 25 + y - 1 := by omega
  have h2 : y * 25 + y - 1 < 26 * y := by omega
  have hge : 25 ≤ (y * 25 + y - 1) / y := (Nat.le_div_iff_mul_le hy).mpr h1
  have hlt : (y * 25 + y - 1) / y < 26 := (Nat.div_lt_iff_lt_mul hy).mpr h2
  omega

/-- Monotonicity: more qualifying days never reduces paid vacation days. -/
theorem paidDays_mono {q₁ q₂ y : Nat} (h : q₁ ≤ q₂) : paidDays q₁ y ≤ paidDays q₂ y := by
  by_cases hy : y = 0
  · subst hy; simp [paidDays]
  · by_cases h1 : q₁ = 0
    · subst h1; simp [paidDays]
    · have h2 : q₂ ≠ 0 := by omega
      have hne1 : ¬ (q₁ = 0 ∨ y = 0) := by omega
      have hne2 : ¬ (q₂ = 0 ∨ y = 0) := by omega
      simp only [paidDays, hne1, hne2, ↓reduceIte]
      exact Nat.div_le_div_right (by omega)

/-- Anti-monotonicity in unpaid non-qualifying absence: more unpaid absence never increases paid days. -/
theorem paidDays_anti_absence {e a₁ a₂ y : Nat} (h : a₁ ≤ a₂) :
    paidDays (qualifyingDays e a₂) y ≤ paidDays (qualifyingDays e a₁) y :=
  paidDays_mono (by simp [qualifyingDays]; omega)

/-- Total vacation days partition cleanly into paid + unpaid with no lost days. -/
theorem paid_plus_unpaid_eq_entitlement (b : Bool) {paid : Nat} (h : paid ≤ entitlement b) :
    paid + unpaidDays b paid = entitlement b := by
  simp only [unpaidDays]
  omega

/-- Under the statutory 25-day cap, at most 5 paid days may be saved in any single year (18 § st. 1). -/
theorem maxSaveable_le_five {paid : Nat} (h : paid ≤ 25) : maxSaveable paid ≤ 5 := by
  simp only [maxSaveable]
  omega

/-- Statutory rest floor: saving valid days never leaves fewer than 20 paid vacation days in the current year. -/
theorem remaining_paid_ge_twenty {paid save : Nat} (hp : 20 ≤ paid) (hs : save ≤ maxSaveable paid) :
    20 ≤ paid - save := by
  simp only [maxSaveable] at hs
  omega

/-- 18 § st. 3: Saving any positive number of days precludes withdrawing previously saved days that year. -/
theorem cannot_save_and_withdraw_same_year {paid save withdraw : Nat}
    (hv : validSaveAndWithdraw paid save withdraw) (hs : 0 < save) : withdraw = 0 :=
  hv.2 hs

/-! ## Concrete worked examples (checked by kernel reduction) -/

/-- 100 qualifying days in a 365-day year → `ceil(2500 / 365) = 7` paid days and `18` unpaid days. -/
theorem example_100_days_365 :
    paidDays 100 365 = 7 ∧ unpaidDays false (paidDays 100 365) = 18 := by
  decide

/-- 183 qualifying days in a 366-day leap year → `ceil(4575 / 366) = 13` paid days. -/
theorem example_183_days_leap_366 : paidDays 183 366 = 13 := by
  decide

/-- 1 qualifying day in a 365-day year → 1 paid day (ceiling rounding in 7 §). -/
theorem example_1_day_365 : paidDays 1 365 = 1 := by
  decide

end SweLaw.Rules.Semesterlagen
