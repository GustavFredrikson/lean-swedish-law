import SweLaw.Kernel.Basic
import SweLaw.S.y1982

/-!
# LAS — Lag (1982:80) om anställningsskydd (Employment Protection Act)

End-to-end Lean 4 formalization of the statutory notice periods (`11 §`), fixed-term
conversion thresholds (`5 a §`, SÄVA and *vikariat*), and probationary period cap (`6 §`),
linked directly to their kernel-verified `Loc` coordinates in `SweLaw.S.y1982.cat`.
-/

namespace SweLaw.Rules.LAS
open SweLaw

/-! ## Kernel-verified statutory coordinates in `SweLaw.S.y1982` -/

/-- 5 a § st. 1: Särskild visstidsanställning (SÄVA) converts to permanent after > 12 months in 5 years. -/
noncomputable def loc_5a_st1 : Loc :=
  ⟨SweLaw.S.y1982.cat, 17, "sfs-1982-80", some 11, "5a", "st-1", some 0⟩

/-- 5 a § st. 3: Vikariat converts to permanent after > 2 years (24 months) in 5 years. -/
noncomputable def loc_5a_st3 : Loc :=
  ⟨SweLaw.S.y1982.cat, 17, "sfs-1982-80", some 11, "5a", "st-3", some 4⟩

/-- 6 § st. 1: Probationary employment (*provanställning*) max 6 months. -/
noncomputable def loc_6_st1 : Loc :=
  ⟨SweLaw.S.y1982.cat, 17, "sfs-1982-80", some 13, "6", "st-1", some 0⟩

/-- 11 § st. 1: Minimum 1 month notice period for both employer and employee. -/
noncomputable def loc_11_st1 : Loc :=
  ⟨SweLaw.S.y1982.cat, 17, "sfs-1982-80", some 29, "11", "st-1", some 0⟩

/-- 11 § st. 2: Employer-initiated notice period ladder based on tenure. -/
noncomputable def loc_11_st2 : Loc :=
  ⟨SweLaw.S.y1982.cat, 17, "sfs-1982-80", some 29, "11", "st-2", some 1⟩

noncomputable def citedProvisions : List Loc :=
  [loc_5a_st1, loc_5a_st3, loc_6_st1, loc_11_st1, loc_11_st2]

/-- Every formalized provision of LAS (1982:80) exists and is in force in `SweLaw.S.y1982.cat`. -/
theorem provisions_in_force : citedProvisions.all Loc.inForce = true := by
  decide +kernel

/-! ## Statutory formulas -/

/-- 11 § st. 1: Statutory minimum notice period (months) when the employee resigns. -/
def employeeNoticeMonths : Nat := 1

/-- 11 § st. 1–2: Statutory notice period (months) when the employer gives notice, by completed years of tenure. -/
def employerNoticeMonths (tenureYears : Nat) : Nat :=
  if tenureYears < 2 then 1
  else if tenureYears < 4 then 2
  else if tenureYears < 6 then 3
  else if tenureYears < 8 then 4
  else if tenureYears < 10 then 5
  else 6

/-- 6 § st. 1: Whether a probationary period (in months) is within the statutory 6-month maximum. -/
def validProbationMonths (months : Nat) : Prop :=
  months ≤ 6

/-- 5 a § st. 1: Särskild visstidsanställning (SÄVA) converts to permanent when aggregate months in 5 years > 12. -/
def savaConvertsToPermanent (monthsInFiveYears : Nat) : Bool :=
  decide (monthsInFiveYears > 12)

/-- 5 a § st. 3: Vikariat converts to permanent when aggregate months in 5 years > 24 (2 years). -/
def vikariatConvertsToPermanent (monthsInFiveYears : Nat) : Bool :=
  decide (monthsInFiveYears > 24)

/-! ## Machine-checked properties of LAS -/

/-- Employer notice period is always between 1 and 6 months inclusive. -/
theorem employerNotice_bounds (y : Nat) :
    1 ≤ employerNoticeMonths y ∧ employerNoticeMonths y ≤ 6 := by
  unfold employerNoticeMonths
  repeat (first | split | omega)

/-- Employer notice period is never shorter than the employee's statutory 1-month minimum. -/
theorem employerNotice_ge_employee (y : Nat) :
    employeeNoticeMonths ≤ employerNoticeMonths y := by
  have h := (employerNotice_bounds y).1
  simpa [employeeNoticeMonths] using h

/-- Monotonicity: longer tenure never reduces the employee's statutory notice period. -/
theorem employerNotice_mono {y₁ y₂ : Nat} (h : y₁ ≤ y₂) :
    employerNoticeMonths y₁ ≤ employerNoticeMonths y₂ := by
  unfold employerNoticeMonths
  repeat (first | split | omega)

/-- SÄVA conversion is strictly stricter than vikariat conversion: if vikariat converts, SÄVA would too. -/
theorem vikariat_implies_sava_converts {m : Nat}
    (h : vikariatConvertsToPermanent m = true) : savaConvertsToPermanent m = true := by
  simp only [vikariatConvertsToPermanent, savaConvertsToPermanent, decide_eq_true_eq] at h ⊢
  omega

/-- Concrete worked examples (checked by kernel reduction). -/
theorem examples_las :
    employerNoticeMonths 0 = 1 ∧
    employerNoticeMonths 5 = 3 ∧
    employerNoticeMonths 10 = 6 ∧
    savaConvertsToPermanent 12 = false ∧
    savaConvertsToPermanent 13 = true ∧
    vikariatConvertsToPermanent 24 = false ∧
    vikariatConvertsToPermanent 25 = true := by
  decide

end SweLaw.Rules.LAS
