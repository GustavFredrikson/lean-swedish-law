import SweLaw.Kernel.Basic
import SweLaw.S.d1960

/-!
# Brottsbalken (1962:700) — Criminal Code (Age of Responsibility & Fines)

End-to-end Lean 4 formalization of criminal responsibility age (`1 kap. 6 §`, including
the 2026 rule for age 14 on offenses with ≥ 4 years minimum imprisonment), day-fines
(*dagsböter*, `25 kap. 2 §`, `25 kap. 6 §`), and fixed fines (*penningböter*, `25 kap. 3 §`),
linked directly to kernel-verified `Loc` coordinates in `SweLaw.S.d1960.cat`.
-/

namespace SweLaw.Rules.Brottsbalken
open SweLaw

/-! ## Kernel-verified statutory coordinates in `SweLaw.S.d1960` -/

/-- 1 kap. 6 § st. 1: General criminal responsibility age = 15 years. -/
noncomputable def loc_1_6_st1 : Loc :=
  ⟨SweLaw.S.d1960.cat, 139, "sfs-1962-700", some 5, "1:6", "st-1", some 0⟩

/-- 1 kap. 6 § st. 2: Age 14 exception for serious offenses (≥ 4 years minimum imprisonment). -/
noncomputable def loc_1_6_st2 : Loc :=
  ⟨SweLaw.S.d1960.cat, 139, "sfs-1962-700", some 5, "1:6", "st-2", some 1⟩

/-- 25 kap. 2 § st. 1–3: Day-fines (30–150 days, 50–1,000 SEK/day, min total 750 SEK). -/
noncomputable def loc_25_2_st1 : Loc :=
  ⟨SweLaw.S.d1960.cat, 139, "sfs-1962-700", some 348, "25:2", "st-1", some 0⟩

noncomputable def loc_25_2_st2 : Loc :=
  ⟨SweLaw.S.d1960.cat, 139, "sfs-1962-700", some 348, "25:2", "st-2", some 1⟩

noncomputable def loc_25_2_st3 : Loc :=
  ⟨SweLaw.S.d1960.cat, 139, "sfs-1962-700", some 348, "25:2", "st-3", some 2⟩

/-- 25 kap. 3 § st. 1: Fixed fines (*penningböter*, 200–4,000 SEK). -/
noncomputable def loc_25_3_st1 : Loc :=
  ⟨SweLaw.S.d1960.cat, 139, "sfs-1962-700", some 349, "25:3", "st-1", some 0⟩

/-- 25 kap. 6 § st. 2: Combined offenses (up to 200 day-fines or 10,000 SEK fixed fine). -/
noncomputable def loc_25_6_st2 : Loc :=
  ⟨SweLaw.S.d1960.cat, 139, "sfs-1962-700", some 352, "25:6", "st-2", some 1⟩

noncomputable def citedProvisions : List Loc :=
  [loc_1_6_st1, loc_1_6_st2, loc_25_2_st1, loc_25_2_st2, loc_25_2_st3, loc_25_3_st1, loc_25_6_st2]

/-- Every formalized provision of Brottsbalken (1962:700) exists and is in force. -/
theorem provisions_in_force : citedProvisions.all Loc.inForce = true := by
  decide +kernel

/-! ## Statutory formulas -/

/-- 1 kap. 6 § st. 1–2: Whether a criminal sanction (*påföljd*) may be imposed given age and offense minimum prison years. -/
def sanctionPermitted (ageYears minPrisonYears : Nat) : Bool :=
  decide (15 ≤ ageYears ∨ (ageYears = 14 ∧ 4 ≤ minPrisonYears))

/-- 25 kap. 2 § & 6 §: Valid day-fine parameters (single offense: 30–150 days; combined: 30–200 days; 50–1,000 SEK/day). -/
def validDayFine (days amountSEK : Nat) (combined : Bool) : Prop :=
  30 ≤ days ∧ days ≤ (if combined then 200 else 150) ∧
  50 ≤ amountSEK ∧ amountSEK ≤ 1000

/-- 25 kap. 2 § st. 3: Total day-fine amount in SEK (statutory floor 750 SEK). -/
def totalDayFineSEK (days amountSEK : Nat) : Nat :=
  max 750 (days * amountSEK)

/-- 25 kap. 3 § & 6 §: Valid fixed fine (*penningböter*) in SEK. -/
def validFixedFine (amountSEK : Nat) (combined : Bool) : Prop :=
  200 ≤ amountSEK ∧ amountSEK ≤ (if combined then 10000 else 4000)

/-! ## Machine-checked properties -/

/-- Under 14 years of age, no criminal sanction is ever permitted regardless of offense severity. -/
theorem under_14_never_sanctioned {age minPrison : Nat} (h : age < 14) :
    sanctionPermitted age minPrison = false := by
  simp only [sanctionPermitted, decide_eq_false_iff_not]
  omega

/-- At 15 years or older, age never bars criminal sanction. -/
theorem age_15_plus_permitted {age minPrison : Nat} (h : 15 ≤ age) :
    sanctionPermitted age minPrison = true := by
  simp only [sanctionPermitted, decide_eq_true_eq]
  omega

/-- Single-offense day-fines always fall between 1,500 SEK and 150,000 SEK (and strictly above the 750 SEK floor). -/
theorem single_dayFine_bounds {d a : Nat} (h : validDayFine d a false) :
    1500 ≤ totalDayFineSEK d a ∧ totalDayFineSEK d a ≤ 150000 := by
  obtain ⟨hd1, hd2, ha1, ha2⟩ := h
  change d ≤ 150 at hd2
  have hlo : 1500 ≤ d * a := by
    calc 1500 = 30 * 50 := by decide
      _ ≤ d * 50 := Nat.mul_le_mul_right 50 hd1
      _ ≤ d * a := Nat.mul_le_mul_left d ha1
  have hhi : d * a ≤ 150000 := by
    calc d * a ≤ 150 * a := Nat.mul_le_mul_right a hd2
      _ ≤ 150 * 1000 := Nat.mul_le_mul_left 150 ha2
      _ = 150000 := by decide
  simp only [totalDayFineSEK]
  omega

/-- Combined-offense day-fines never exceed 200,000 SEK (`25 kap. 6 §` st. 2). -/
theorem combined_dayFine_le_200000 {d a : Nat} (h : validDayFine d a true) :
    totalDayFineSEK d a ≤ 200000 := by
  obtain ⟨_, hd2, _, ha2⟩ := h
  change d ≤ 200 at hd2
  have hhi : d * a ≤ 200000 := by
    calc d * a ≤ 200 * a := Nat.mul_le_mul_right a hd2
      _ ≤ 200 * 1000 := Nat.mul_le_mul_left 200 ha2
      _ = 200000 := by decide
  simp only [totalDayFineSEK]
  omega

/-- Concrete worked examples (checked by kernel reduction). -/
theorem examples_brottsbalken :
    sanctionPermitted 13 10 = false ∧
    sanctionPermitted 14 2 = false ∧
    sanctionPermitted 14 4 = true ∧
    totalDayFineSEK 60 200 = 12000 := by
  decide

end SweLaw.Rules.Brottsbalken
