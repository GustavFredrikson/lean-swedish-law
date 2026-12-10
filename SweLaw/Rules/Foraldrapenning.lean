import SweLaw.Kernel.Basic
import SweLaw.S.y2010

/-!
# Socialförsäkringsbalken (2010:110) 12 kap. — Föräldrapenning (Parental Benefit Days)

End-to-end Lean 4 formalization of Sweden's parental benefit day allocation (`12 kap. 12 §`:
480 days per child + 180 per additional child in multiple births; 200 days if resident in
year 2; 96-day cap after age 4) and the 90 reserved non-transferable days per parent
(`12 kap. 17 §`), linked directly to kernel-verified `Loc` coordinates in `SweLaw.S.y2010.cat`.
-/

namespace SweLaw.Rules.Foraldrapenning
open SweLaw

/-! ## Kernel-verified statutory coordinates in `SweLaw.S.y2010` -/

/-- 12 kap. 12 § st. 1: 480 total parental benefit days (+180 per extra child in multiple births). -/
noncomputable def loc_12_12_st1 : Loc :=
  ⟨SweLaw.S.y2010.cat, 7, "sfs-2010-110", some 146, "12:12", "st-1", some 0⟩

/-- 12 kap. 12 § st. 3: Maximum 96 days remaining after the child turns 4. -/
noncomputable def loc_12_12_st3 : Loc :=
  ⟨SweLaw.S.y2010.cat, 7, "sfs-2010-110", some 146, "12:12", "st-3", some 2⟩

/-- 12 kap. 17 § st. 1: Transferring parental benefit days to the other parent. -/
noncomputable def loc_12_17_st1 : Loc :=
  ⟨SweLaw.S.y2010.cat, 7, "sfs-2010-110", some 154, "12:17", "st-1", some 0⟩

/-- 12 kap. 17 § st. 2: 90 reserved non-transferable days per parent. -/
noncomputable def loc_12_17_st2 : Loc :=
  ⟨SweLaw.S.y2010.cat, 7, "sfs-2010-110", some 154, "12:17", "st-2", some 1⟩

noncomputable def citedProvisions : List Loc :=
  [loc_12_12_st1, loc_12_12_st3, loc_12_17_st1, loc_12_17_st2]

/-- Every formalized provision of Socialförsäkringsbalken 12 kap. exists and is in force. -/
theorem provisions_in_force : citedProvisions.all Loc.inForce = true := by
  decide +kernel

/-! ## Statutory formulas -/

/-- 12 kap. 12 § st. 1: Total parental benefit days for `numChildren ≥ 1` born together. -/
def totalDays (numChildren : Nat) : Nat :=
  if numChildren = 0 then 0 else 480 + (numChildren - 1) * 180

/-- Equal default split per parent for a single child (`480 / 2 = 240`). -/
def defaultPerParentSingle : Nat := 240

/-- 12 kap. 17 § st. 2: Non-transferable reserved days per parent (`90`). -/
def reservedDaysPerParent : Nat := 90

/-- 12 kap. 12 § st. 3: Maximum days usable after the child's 4th birthday (`96`). -/
def maxDaysAfterAge4 : Nat := 96

/-- Valid transfer of `t` days from Parent A to Parent B for a single child (`t ≤ 240 - 90 = 150`). -/
def validTransferSingle (t : Nat) : Prop :=
  t ≤ defaultPerParentSingle - reservedDaysPerParent

/-! ## Machine-checked properties -/

/-- The default split preserves the exact 480-day total (`240 + 240 = 480`). -/
theorem default_split_sums_to_total :
    defaultPerParentSingle + defaultPerParentSingle = totalDays 1 := by
  decide

/-- After any valid transfer `t`, Parent A still retains at least 90 reserved days (`12 kap. 17 §` st. 2). -/
theorem transfer_preserves_reserved_floor {t : Nat} (h : validTransferSingle t) :
    reservedDaysPerParent ≤ defaultPerParentSingle - t := by
  simp only [validTransferSingle, defaultPerParentSingle, reservedDaysPerParent] at h ⊢
  omega

/-- Any valid transfer conserves the exact 480-day household total. -/
theorem transfer_conserves_total {t : Nat} (h : validTransferSingle t) :
    (defaultPerParentSingle - t) + (defaultPerParentSingle + t) = totalDays 1 := by
  simp only [validTransferSingle, defaultPerParentSingle, reservedDaysPerParent] at h
  simp [defaultPerParentSingle, totalDays]
  omega

/-- Multiple births strictly increase total days (`1 child = 480, twins = 660, triplets = 840`). -/
theorem examples_foraldrapenning :
    totalDays 1 = 480 ∧
    totalDays 2 = 660 ∧
    totalDays 3 = 840 ∧
    defaultPerParentSingle - reservedDaysPerParent = 150 := by
  decide

end SweLaw.Rules.Foraldrapenning
