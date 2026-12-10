import SweLaw.Kernel.Basic
import SweLaw.S.d1950

/-!
# Ärvdabalken (1958:637) — Inheritance Code

End-to-end Lean 4 formalization of equal shares for direct heirs (*bröstarvingar*, `2 kap. 1 §`),
the surviving spouse's 4-prisbasbelopp minimum rule (`3 kap. 1 §` st. 2), statutory forced share
(*laglott*, `7 kap. 1 §`), and testamentary witness requirement (`10 kap. 1 §`), linked directly
to kernel-verified `Loc` coordinates in `SweLaw.S.d1950.cat`.
-/

namespace SweLaw.Rules.Arvdabalken
open SweLaw

/-! ## Kernel-verified statutory coordinates in `SweLaw.S.d1950` -/

/-- 2 kap. 1 § st. 2: Direct descendants (*bröstarvingar*) take equal shares (*lika lott*). -/
noncomputable def loc_2_1_st2 : Loc :=
  ⟨SweLaw.S.d1950.cat, 216, "sfs-1958-637", some 3, "2:1", "st-2", some 1⟩

/-- 3 kap. 1 § st. 2: Surviving spouse's 4-prisbasbelopp floor (*prisbasbeloppsregeln*). -/
noncomputable def loc_3_1_st2 : Loc :=
  ⟨SweLaw.S.d1950.cat, 216, "sfs-1958-637", some 7, "3:1", "st-2", some 1⟩

/-- 7 kap. 1 § st. 1: Forced share (*laglott*) is half of the statutory inheritance share (*arvslott*). -/
noncomputable def loc_7_1_st1 : Loc :=
  ⟨SweLaw.S.d1950.cat, 216, "sfs-1958-637", some 28, "7:1", "st-1", some 0⟩

/-- 10 kap. 1 § st. 1: A will requires 2 simultaneously present witnesses. -/
noncomputable def loc_10_1_st1 : Loc :=
  ⟨SweLaw.S.d1950.cat, 216, "sfs-1958-637", some 38, "10:1", "st-1", some 0⟩

noncomputable def citedProvisions : List Loc :=
  [loc_2_1_st2, loc_3_1_st2, loc_7_1_st1, loc_10_1_st1]

/-- Every formalized provision of Ärvdabalken (1958:637) exists and is in force. -/
theorem provisions_in_force : citedProvisions.all Loc.inForce = true := by
  decide +kernel

/-! ## Statutory formulas (amounts in SEK) -/

/-- 2 kap. 1 § st. 2: Each child's statutory share (*arvslott*) = `estate / numChildren`. -/
def arvslott (estate numChildren : Nat) : Nat :=
  if numChildren = 0 then 0 else estate / numChildren

/-- 7 kap. 1 § st. 1: Each child's forced share (*laglott*) = half of *arvslott*. -/
def laglott (estate numChildren : Nat) : Nat :=
  arvslott estate numChildren / 2

/-- 3 kap. 1 § st. 2: Surviving spouse's guaranteed minimum top-up to reach `4 * prisbasbelopp` (capped by estate). -/
def spouseMinFloor (estate ownProperty prisbasbelopp : Nat) : Nat :=
  min estate (4 * prisbasbelopp - ownProperty)

/-- 10 kap. 1 § st. 1: Minimum simultaneous witnesses required for a valid will. -/
def minWillWitnesses : Nat := 2

/-! ## Machine-checked properties -/

/-- Twice a child's forced share never exceeds their full statutory share (`2 * laglott ≤ arvslott`). -/
theorem two_laglott_le_arvslott (estate n : Nat) :
    2 * laglott estate n ≤ arvslott estate n := by
  simp only [laglott]
  omega

/-- Combined forced shares across all `n` children never exceed half the estate (`n * laglott ≤ estate / 2`). -/
theorem total_laglott_le_half_estate (estate n : Nat) :
    n * laglott estate n ≤ estate / 2 := by
  by_cases hn : n = 0
  · subst hn; simp
  · simp only [laglott, arvslott, hn, ↓reduceIte]
    have h1 : n * (estate / n / 2) * 2 ≤ n * (estate / n) := by
      have h2 : (estate / n / 2) * 2 ≤ estate / n := by omega
      calc n * (estate / n / 2) * 2 = n * ((estate / n / 2) * 2) := by rw [Nat.mul_assoc]
        _ ≤ n * (estate / n) := Nat.mul_le_mul_left n h2
    have h3 : n * (estate / n) ≤ estate := Nat.mul_div_le estate n
    omega

/-- The surviving spouse's statutory top-up never exceeds the estate itself. -/
theorem spouseMinFloor_le_estate (estate own pbb : Nat) :
    spouseMinFloor estate own pbb ≤ estate := by
  simp only [spouseMinFloor]
  exact Nat.min_le_left _ _

/-- Worked example: 1,200,000 SEK estate with 3 children → 400,000 SEK arvslott and 200,000 SEK laglott each. -/
theorem examples_arvdabalken :
    arvslott 1200000 3 = 400000 ∧
    laglott 1200000 3 = 200000 ∧
    spouseMinFloor 500000 100000 58800 = 135200 := by
  decide

end SweLaw.Rules.Arvdabalken
