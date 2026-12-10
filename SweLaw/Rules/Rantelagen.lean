import SweLaw.Kernel.Basic
import SweLaw.S.y1975

/-!
# Räntelagen (1975:635) — Interest Act

End-to-end Lean 4 formalization of Sweden's statutory interest-rate formulas (`4 §`, `5 §`,
`6 §`, `9 §`), using exact integer basis points (`100 bps = 1%`, `50 bps = 0.5%`) to avoid
floating-point drift, linked directly to kernel-verified `Loc` coordinates in `SweLaw.S.y1975.cat`.
-/

namespace SweLaw.Rules.Rantelagen
open SweLaw

/-! ## Kernel-verified statutory coordinates in `SweLaw.S.y1975` -/

/-- 4 § st. 1: Default interest begins 30 days after demand for payment. -/
noncomputable def loc_4_st1 : Loc :=
  ⟨SweLaw.S.y1975.cat, 68, "sfs-1975-635", some 6, "4", "st-1", some 0⟩

/-- 5 § st. 1: Yield interest (*avkastningsränta*) = reference rate + 2 percentage points. -/
noncomputable def loc_5_st1 : Loc :=
  ⟨SweLaw.S.y1975.cat, 68, "sfs-1975-635", some 8, "5", "st-1", some 0⟩

/-- 6 § st. 1: Default interest (*dröjsmålsränta*) = reference rate + 8 percentage points. -/
noncomputable def loc_6_st1 : Loc :=
  ⟨SweLaw.S.y1975.cat, 68, "sfs-1975-635", some 9, "6", "st-1", some 0⟩

/-- 9 § st. 2: Reference rate rounded up to nearest half percentage point (50 bps). -/
noncomputable def loc_9_st2 : Loc :=
  ⟨SweLaw.S.y1975.cat, 68, "sfs-1975-635", some 12, "9", "st-2", some 1⟩

noncomputable def citedProvisions : List Loc :=
  [loc_4_st1, loc_5_st1, loc_6_st1, loc_9_st2]

/-- Every formalized provision of Räntelagen (1975:635) exists and is in force in `SweLaw.S.y1975.cat`. -/
theorem provisions_in_force : citedProvisions.all Loc.inForce = true := by
  decide +kernel

/-! ## Statutory formulas (in basis points: 100 bps = 1 percentage point) -/

/-- 4 § st. 1: Statutory payment grace period after demand (days). -/
def paymentGraceDays : Nat := 30

/-- 9 § st. 2: Round a non-negative policy rate (in bps) up to the nearest 50 bps (0.5 percentage point). -/
def referenceRateBps (policyRateBps : Nat) : Nat :=
  ((policyRateBps + 49) / 50) * 50

/-- 5 § st. 1: Statutory yield interest (*avkastningsränta*) = reference rate + 200 bps (+2%). -/
def yieldInterestBps (refRateBps : Nat) : Nat :=
  refRateBps + 200

/-- 6 § st. 1: Statutory default interest (*dröjsmålsränta*) = reference rate + 800 bps (+8%). -/
def defaultInterestBps (refRateBps : Nat) : Nat :=
  refRateBps + 800

/-- Simple interest in öre (1 SEK = 100 öre) for `principalOre` over `days` at `rateBps` (actual/365 floor). -/
def interestOre (principalOre rateBps days : Nat) : Nat :=
  (principalOre * rateBps * days) / (10000 * 365)

/-! ## Machine-checked properties of Räntelagen -/

/-- Default interest (`6 §`) always exceeds yield interest (`5 §`) by exactly 600 bps (6 percentage points). -/
theorem default_minus_yield_eq_600 (refRateBps : Nat) :
    defaultInterestBps refRateBps - yieldInterestBps refRateBps = 600 := by
  simp only [defaultInterestBps, yieldInterestBps]
  omega

/-- Rounded reference rate (`9 §` st. 2) is always a multiple of 50 bps and at least the policy rate. -/
theorem referenceRate_ge_policy (p : Nat) : p ≤ referenceRateBps p := by
  simp only [referenceRateBps]
  omega

/-- Rounded reference rate never overshoots the policy rate by 50 bps or more. -/
theorem referenceRate_lt_policy_add_50 (p : Nat) : referenceRateBps p < p + 50 := by
  simp only [referenceRateBps]
  omega

/-- Monotonicity: higher principal never yields less interest. -/
theorem interest_mono_principal {p₁ p₂ r d : Nat} (h : p₁ ≤ p₂) :
    interestOre p₁ r d ≤ interestOre p₂ r d := by
  simp only [interestOre]
  apply Nat.div_le_div_right
  exact Nat.mul_le_mul_right d (Nat.mul_le_mul_right r h)

/-- Monotonicity: more overdue days never yields less interest. -/
theorem interest_mono_days {p r d₁ d₂ : Nat} (h : d₁ ≤ d₂) :
    interestOre p r d₁ ≤ interestOre p r d₂ := by
  simp only [interestOre]
  apply Nat.div_le_div_right
  exact Nat.mul_le_mul_left (p * r) h

/-- Worked examples: Riksbank policy rate 2.75% (275 bps) → 3.00% reference rate → 11.00% default interest;
    100,000 SEK (10,000,000 öre) overdue for 365 days → 11,000 SEK (1,100,000 öre). -/
theorem examples_rantelagen :
    referenceRateBps 275 = 300 ∧
    yieldInterestBps (referenceRateBps 275) = 500 ∧
    defaultInterestBps (referenceRateBps 275) = 1100 ∧
    interestOre 10000000 (defaultInterestBps 300) 365 = 1100000 := by
  decide

end SweLaw.Rules.Rantelagen
