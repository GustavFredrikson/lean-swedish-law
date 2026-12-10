import SweLaw.Kernel.Basic
import SweLaw.S.y2005

/-!
# Distansavtalslagen — Lag (2005:59) om distansavtal och avtal utanför affärslokaler

End-to-end Lean 4 formalization of Sweden's consumer withdrawal window (*ångerfrist*,
`2 kap. 10 §`, `2 kap. 12 §`) and trader refund deadline (`2 kap. 14 §`), linked directly
to kernel-verified `Loc` coordinates in `SweLaw.S.y2005.cat`.
-/

namespace SweLaw.Rules.Distansavtalslagen
open SweLaw

/-! ## Kernel-verified statutory coordinates in `SweLaw.S.y2005` -/

/-- 2 kap. 10 § st. 1: Consumer 14-day right of withdrawal (*ångerfrist*). -/
noncomputable def loc_2_10_st1 : Loc :=
  ⟨SweLaw.S.y2005.cat, 7, "sfs-2005-59", some 19, "2:10", "st-1", some 0⟩

/-- 2 kap. 12 § st. 1: Start of withdrawal period (delivery of goods / contract date for services). -/
noncomputable def loc_2_12_st1 : Loc :=
  ⟨SweLaw.S.y2005.cat, 7, "sfs-2005-59", some 23, "2:12", "st-1", some 0⟩

/-- 2 kap. 14 § st. 1: Trader must refund within 14 days of withdrawal notice. -/
noncomputable def loc_2_14_st1 : Loc :=
  ⟨SweLaw.S.y2005.cat, 7, "sfs-2005-59", some 26, "2:14", "st-1", some 0⟩

noncomputable def citedProvisions : List Loc :=
  [loc_2_10_st1, loc_2_12_st1, loc_2_14_st1]

/-- Every formalized provision of Distansavtalslagen (2005:59) exists and is in force. -/
theorem provisions_in_force : citedProvisions.all Loc.inForce = true := by
  decide +kernel

/-! ## Statutory formulas -/

/-- 2 kap. 10 § st. 1: Standard withdrawal window (14 days). -/
def standardWithdrawalDays : Nat := 14

/-- 2 kap. 14 § st. 1: Maximum trader refund period after withdrawal notice (14 days). -/
def maxRefundDays : Nat := 14

/-- Whether a withdrawal notice sent `daysSinceStart` days after delivery/contract is timely. -/
def withdrawalTimely (daysSinceStart : Nat) : Bool :=
  decide (daysSinceStart ≤ standardWithdrawalDays)

/-- Whether a trader refund made `daysSinceNotice` days after withdrawal notice is timely. -/
def refundTimely (daysSinceNotice : Nat) : Bool :=
  decide (daysSinceNotice ≤ maxRefundDays)

/-! ## Machine-checked properties -/

/-- Symmetry: the consumer's withdrawal window and the trader's refund deadline are both 14 days. -/
theorem withdrawal_eq_refund_window : standardWithdrawalDays = maxRefundDays := rfl

/-- Day 0 through Day 14 are always timely; Day 15 is late. -/
theorem withdrawal_boundary :
    withdrawalTimely 0 = true ∧
    withdrawalTimely 14 = true ∧
    withdrawalTimely 15 = false := by
  decide

/-- Anti-monotonicity: sending notice earlier never makes a timely withdrawal untimely. -/
theorem withdrawal_timely_earlier {d₁ d₂ : Nat} (hle : d₁ ≤ d₂)
    (h : withdrawalTimely d₂ = true) : withdrawalTimely d₁ = true := by
  simp only [withdrawalTimely, decide_eq_true_eq] at h ⊢
  omega

/-- Combined worst-case cycle from delivery to refund when both sides act on time is at most 28 days. -/
theorem timely_cycle_le_28 {dW dR : Nat}
    (hw : withdrawalTimely dW = true) (hr : refundTimely dR = true) : dW + dR ≤ 28 := by
  simp only [withdrawalTimely, decide_eq_true_eq] at hw
  simp only [refundTimely, decide_eq_true_eq] at hr
  simp only [standardWithdrawalDays] at hw
  simp only [maxRefundDays] at hr
  omega

end SweLaw.Rules.Distansavtalslagen
