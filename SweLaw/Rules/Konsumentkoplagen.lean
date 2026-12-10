import SweLaw.Kernel.Basic
import SweLaw.S.y2022

/-!
# Konsumentköplagen (2022:260) — Consumer Sales Act

End-to-end Lean 4 formalization of Sweden's 3-year seller liability period (`4 kap. 14 §`),
the 2-year reversed burden-of-proof presumption (`4 kap. 17 §`), and the 2-month post-liability
claim cutoff (`5 kap. 2 §`), linked directly to kernel-verified `Loc` coordinates in `SweLaw.S.y2022.cat`.
-/

namespace SweLaw.Rules.Konsumentkoplagen
open SweLaw

/-! ## Kernel-verified statutory coordinates in `SweLaw.S.y2022` -/

/-- 4 kap. 14 § st. 1: Seller is liable for defects appearing within 3 years (36 months) of delivery. -/
noncomputable def loc_4_14_st1 : Loc :=
  ⟨SweLaw.S.y2022.cat, 38, "sfs-2022-260", some 35, "4:14", "st-1", some 0⟩

/-- 4 kap. 17 § st. 1: Defects appearing within 2 years (24 months) are presumed original (reversed burden of proof). -/
noncomputable def loc_4_17_st1 : Loc :=
  ⟨SweLaw.S.y2022.cat, 38, "sfs-2022-260", some 38, "4:17", "st-1", some 0⟩

/-- 5 kap. 2 § st. 2: Claim prescribes if not notified within 2 months after the 3-year liability window ends. -/
noncomputable def loc_5_2_st2 : Loc :=
  ⟨SweLaw.S.y2022.cat, 38, "sfs-2022-260", some 46, "5:2", "st-2", some 1⟩

noncomputable def citedProvisions : List Loc :=
  [loc_4_14_st1, loc_4_17_st1, loc_5_2_st2]

/-- Every formalized provision of Konsumentköplagen (2022:260) exists and is in force. -/
theorem provisions_in_force : citedProvisions.all Loc.inForce = true := by
  decide +kernel

/-! ## Statutory windows (in months from delivery) -/

def liabilityWindowMonths : Nat := 36
def presumptionWindowMonths : Nat := 24
def postLiabilityGraceMonths : Nat := 2

/-- 4 kap. 14 §: Defect appeared within the 3-year seller liability window. -/
def withinLiability (monthsSinceDelivery : Nat) : Bool :=
  decide (monthsSinceDelivery ≤ liabilityWindowMonths)

/-- 4 kap. 17 §: Defect enjoys the 2-year reversed burden of proof. -/
def presumedOriginalDefect (monthsSinceDelivery : Nat) : Bool :=
  decide (monthsSinceDelivery ≤ presumptionWindowMonths)

/-- 5 kap. 2 § st. 2: Ultimate notice deadline = 36 + 2 = 38 months from delivery. -/
def ultimateClaimDeadlineMonths : Nat :=
  liabilityWindowMonths + postLiabilityGraceMonths

/-! ## Machine-checked properties -/

/-- Every defect covered by the 2-year reversed burden of proof is strictly within the 3-year liability window. -/
theorem presumption_implies_liability {m : Nat}
    (h : presumedOriginalDefect m = true) : withinLiability m = true := by
  simp only [presumedOriginalDefect, withinLiability, decide_eq_true_eq] at h ⊢
  simp only [presumptionWindowMonths, liabilityWindowMonths] at h ⊢
  omega

/-- The reversed burden of proof covers exactly two-thirds of the 3-year statutory liability period (`3 * 24 = 2 * 36`). -/
theorem presumption_is_two_thirds_of_liability :
    3 * presumptionWindowMonths = 2 * liabilityWindowMonths := by
  decide

/-- Ultimate claim deadline is 38 months from delivery (`36 + 2`). -/
theorem ultimate_deadline_eq_38 : ultimateClaimDeadlineMonths = 38 := by
  decide

end SweLaw.Rules.Konsumentkoplagen
