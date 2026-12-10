import SweLaw.Kernel.Basic
import SweLaw.S.y2017

/-!
# Förvaltningslagen (2017:900) — Administrative Procedure Act

End-to-end Lean 4 formalization of Sweden's statutory agency-delay remedy (*dröjsmålstalan*,
`12 §`: demand decision after 6 months, agency must reply within 4 weeks) and the 3-week
(21-day) appeal deadline (`44 §`), linked directly to kernel-verified `Loc` coordinates in
`SweLaw.S.y2017.cat`.
-/

namespace SweLaw.Rules.Forvaltningslagen
open SweLaw

/-! ## Kernel-verified statutory coordinates in `SweLaw.S.y2017` -/

/-- 12 § st. 1: Party may demand decision after 6 months; agency must decide within 4 weeks. -/
noncomputable def loc_12_st1 : Loc :=
  ⟨SweLaw.S.y2017.cat, 83, "sfs-2017-900", some 11, "12", "st-1", some 0⟩

/-- 44 § st. 1: Appeal must reach the deciding agency within 3 weeks (21 days) of notification. -/
noncomputable def loc_44_st1 : Loc :=
  ⟨SweLaw.S.y2017.cat, 83, "sfs-2017-900", some 43, "44", "st-1", some 0⟩

noncomputable def citedProvisions : List Loc :=
  [loc_12_st1, loc_44_st1]

/-- Every formalized provision of Förvaltningslagen (2017:900) exists and is in force. -/
theorem provisions_in_force : citedProvisions.all Loc.inForce = true := by
  decide +kernel

/-! ## Statutory deadlines -/

def delayDemandThresholdMonths : Nat := 6
def agencyReplyDeadlineWeeks : Nat := 4
def appealDeadlineDays : Nat := 21   -- 3 weeks

/-- 12 § st. 1: Individual party may file a delay demand once ≥ 6 months have elapsed without a decision. -/
def canDemandDecision (monthsElapsed : Nat) (alreadyUsedOnce : Bool) : Bool :=
  !alreadyUsedOnce && decide (delayDemandThresholdMonths ≤ monthsElapsed)

/-- 44 § st. 1: Appeal is timely if received within 21 days (3 weeks) of notification. -/
def appealTimely (daysSinceNotification : Nat) : Bool :=
  decide (daysSinceNotification ≤ appealDeadlineDays)

/-! ## Machine-checked properties -/

/-- Under 12 § st. 3, a delay demand cannot be invoked a second time in the same proceeding. -/
theorem delay_demand_single_use (m : Nat) : canDemandDecision m true = false := by
  simp [canDemandDecision]

/-- Once 6 months have passed (and unused), waiting longer preserves the right to demand a decision. -/
theorem delay_demand_mono {m₁ m₂ : Nat} (hle : m₁ ≤ m₂)
    (h : canDemandDecision m₁ false = true) : canDemandDecision m₂ false = true := by
  simp only [canDemandDecision, Bool.not_false, Bool.true_and, decide_eq_true_eq] at h ⊢
  omega

/-- Filing an appeal earlier never makes a timely appeal untimely. -/
theorem appeal_timely_earlier {d₁ d₂ : Nat} (hle : d₁ ≤ d₂)
    (h : appealTimely d₂ = true) : appealTimely d₁ = true := by
  simp only [appealTimely, decide_eq_true_eq] at h ⊢
  omega

/-- Exact boundary checks (`21 days = timely`, `22 days = late`, `6 months = eligible`). -/
theorem examples_forvaltningslagen :
    canDemandDecision 5 false = false ∧
    canDemandDecision 6 false = true ∧
    appealTimely 21 = true ∧
    appealTimely 22 = false := by
  decide

end SweLaw.Rules.Forvaltningslagen
