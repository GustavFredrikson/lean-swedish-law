import SweLaw.Kernel.Basic
import SweLaw.S.y1991

/-!
# Sjuklönelagen — Lag (1991:1047) om sjuklön (Sick Pay Act)

End-to-end Lean 4 formalization of Sweden's statutory sick pay (`6 §`: 80% of lost income,
20% *karensavdrag* capped at 10 occasions per 12 months), 14-day employer sick-pay period
(`7 §`), and 8th-day doctor's certificate requirement (`8 §` st. 2), linked directly to
kernel-verified `Loc` coordinates in `SweLaw.S.y1991.cat`.
-/

namespace SweLaw.Rules.Sjuklonelagen
open SweLaw

/-! ## Kernel-verified statutory coordinates in `SweLaw.S.y1991` -/

/-- 6 § st. 1: Sick pay = 80% of lost employment benefits. -/
noncomputable def loc_6_st1 : Loc :=
  ⟨SweLaw.S.y1991.cat, 120, "sfs-1991-1047", some 7, "6", "st-1", some 0⟩

/-- 6 § st. 2: Karensavdrag = 20% of average weekly sick pay. -/
noncomputable def loc_6_st2 : Loc :=
  ⟨SweLaw.S.y1991.cat, 120, "sfs-1991-1047", some 7, "6", "st-2", some 1⟩

/-- 6 § st. 3: High-risk protection — no karensavdrag after 10 occasions in 12 months. -/
noncomputable def loc_6_st3 : Loc :=
  ⟨SweLaw.S.y1991.cat, 120, "sfs-1991-1047", some 7, "6", "st-3", some 2⟩

/-- 7 § st. 1: Employer sick-pay period = day 1 + 13 following calendar days (14 days). -/
noncomputable def loc_7_st1 : Loc :=
  ⟨SweLaw.S.y1991.cat, 120, "sfs-1991-1047", some 8, "7", "st-1", some 0⟩

/-- 8 § st. 2: Doctor's certificate (*läkarintyg*) required from the 7th calendar day after reporting (day 8). -/
noncomputable def loc_8_st2 : Loc :=
  ⟨SweLaw.S.y1991.cat, 120, "sfs-1991-1047", some 9, "8", "st-2", some 1⟩

noncomputable def citedProvisions : List Loc :=
  [loc_6_st1, loc_6_st2, loc_6_st3, loc_7_st1, loc_8_st2]

/-- Every formalized provision of Sjuklönelagen (1991:1047) exists and is in force. -/
theorem provisions_in_force : citedProvisions.all Loc.inForce = true := by
  decide +kernel

/-! ## Statutory formulas (amounts in öre) -/

/-- 7 § st. 1: Employer sick-pay period length (14 calendar days). -/
def sickPayPeriodDays : Nat := 14

/-- 6 § st. 1: Gross sick pay = 80% of lost income. -/
def grossSickPay (lostIncomeOre : Nat) : Nat :=
  (lostIncomeOre * 80) / 100

/-- 6 § st. 2–3: Karensavdrag = 20% of weekly sick pay, or 0 if already deducted ≥ 10 times in last 12 months. -/
def karensavdrag (weeklySickPayOre priorOccasions12m : Nat) : Nat :=
  if priorOccasions12m ≥ 10 then 0 else (weeklySickPayOre * 20) / 100

/-- 6 §: Net sick pay = gross sick pay minus karensavdrag (never negative). -/
def netSickPay (lostIncomeOre weeklySickPayOre priorOccasions12m : Nat) : Nat :=
  grossSickPay lostIncomeOre - karensavdrag weeklySickPayOre priorOccasions12m

/-- 8 § st. 2: Doctor's certificate required from day 8 (7th calendar day after day 1). -/
def requiresDoctorCertificate (sickDay : Nat) : Bool :=
  decide (8 ≤ sickDay)

/-! ## Machine-checked properties -/

/-- Gross sick pay never exceeds lost income (`grossSickPay x ≤ x`). -/
theorem grossSickPay_le_income (x : Nat) : grossSickPay x ≤ x := by
  simp only [grossSickPay]
  omega

/-- Karensavdrag never exceeds 20% of weekly sick pay (and is 0 after 10 prior occasions). -/
theorem karensavdrag_le_weekly (w n : Nat) : karensavdrag w n ≤ w / 5 := by
  simp only [karensavdrag]
  split <;> omega

/-- High-risk protection (`6 §` st. 3): after 10 occasions in 12 months, net sick pay equals gross sick pay. -/
theorem high_risk_no_deduction {x w n : Nat} (h : 10 ≤ n) :
    netSickPay x w n = grossSickPay x := by
  simp only [netSickPay, karensavdrag]
  rw [ite_eq_left_iff.mpr (fun hn => absurd h hn)]
  omega

/-- Worked examples: 10,000 SEK weekly income → 8,000 SEK weekly sick pay → 1,600 SEK karensavdrag;
    day 7 needs no certificate, day 8 does. -/
theorem examples_sjuklonelagen :
    grossSickPay 10000 = 8000 ∧
    karensavdrag 8000 0 = 1600 ∧
    karensavdrag 8000 10 = 0 ∧
    requiresDoctorCertificate 7 = false ∧
    requiresDoctorCertificate 8 = true := by
  decide

end SweLaw.Rules.Sjuklonelagen
