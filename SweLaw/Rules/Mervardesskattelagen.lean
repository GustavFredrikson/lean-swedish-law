import SweLaw.Kernel.Basic
import SweLaw.S.y2023

/-!
# Mervärdesskattelagen (2023:200) — Value Added Tax (VAT / Moms)

End-to-end Lean 4 formalization of Sweden's three statutory VAT rates (`9 kap. 2 §`: 25%,
`9 kap. 4 §`: 12%, `9 kap. 8 §`: 6%), exact integer VAT & gross-price arithmetic in öre,
linked directly to kernel-verified `Loc` coordinates in `SweLaw.S.y2023.cat`.
-/

namespace SweLaw.Rules.Mervardesskattelagen
open SweLaw

/-! ## Kernel-verified statutory coordinates in `SweLaw.S.y2023` -/

/-- 9 kap. 2 § st. 1: Standard VAT rate = 25%. -/
noncomputable def loc_9_2_st1 : Loc :=
  ⟨SweLaw.S.y2023.cat, 19, "sfs-2023-200", some 260, "9:2", "st-1", some 0⟩

/-- 9 kap. 4 § st. 1: Reduced VAT rate = 12% (e.g. hotel/accommodation). -/
noncomputable def loc_9_4_st1 : Loc :=
  ⟨SweLaw.S.y2023.cat, 19, "sfs-2023-200", some 262, "9:4", "st-1", some 0⟩

/-- 9 kap. 8 § st. 1: Low VAT rate = 6% (e.g. passenger transport). -/
noncomputable def loc_9_8_st1 : Loc :=
  ⟨SweLaw.S.y2023.cat, 19, "sfs-2023-200", some 266, "9:8", "st-1", some 0⟩

noncomputable def citedProvisions : List Loc :=
  [loc_9_2_st1, loc_9_4_st1, loc_9_8_st1]

/-- Every formalized provision of Mervärdesskattelagen (2023:200) exists and is in force. -/
theorem provisions_in_force : citedProvisions.all Loc.inForce = true := by
  decide +kernel

/-! ## Statutory VAT rates and calculations -/

inductive VatTier where
  | standard  -- 25%
  | reduced   -- 12%
  | low       -- 6%
  deriving DecidableEq, Repr, Inhabited

/-- Statutory VAT rate in percent. -/
def vatPercent : VatTier → Nat
  | .standard => 25
  | .reduced  => 12
  | .low      => 6

/-- VAT amount in öre (`netOre * rate / 100`). -/
def vatOre (tier : VatTier) (netOre : Nat) : Nat :=
  (netOre * vatPercent tier) / 100

/-- Gross price inclusive of VAT (`netOre + vatOre`). -/
def grossOre (tier : VatTier) (netOre : Nat) : Nat :=
  netOre + vatOre tier netOre

/-! ## Machine-checked properties -/

/-- Strict tier ordering: `6% < 12% < 25%`. -/
theorem vat_tier_ordering :
    vatPercent .low < vatPercent .reduced ∧ vatPercent .reduced < vatPercent .standard := by
  decide

/-- Gross price is always at least the net price. -/
theorem gross_ge_net (tier : VatTier) (net : Nat) : net ≤ grossOre tier net := by
  simp only [grossOre]
  omega

/-- Monotonicity: higher net price never reduces VAT. -/
theorem vat_mono_net (tier : VatTier) {n₁ n₂ : Nat} (h : n₁ ≤ n₂) :
    vatOre tier n₁ ≤ vatOre tier n₂ := by
  simp only [vatOre]
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Low VAT never exceeds reduced VAT, and reduced VAT never exceeds standard VAT. -/
theorem vat_mono_tier (net : Nat) :
    vatOre .low net ≤ vatOre .reduced net ∧ vatOre .reduced net ≤ vatOre .standard net := by
  simp only [vatOre, vatPercent]
  constructor <;> exact Nat.div_le_div_right (by omega)

/-- Worked examples: 1,000 SEK net → 1,250 SEK (25%), 1,120 SEK (12%), 1,060 SEK (6%). -/
theorem examples_moms :
    grossOre .standard 100000 = 125000 ∧
    grossOre .reduced  100000 = 112000 ∧
    grossOre .low      100000 = 106000 := by
  decide

end SweLaw.Rules.Mervardesskattelagen
