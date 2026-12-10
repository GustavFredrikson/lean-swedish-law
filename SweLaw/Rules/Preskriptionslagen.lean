import SweLaw.Kernel.Basic
import SweLaw.S.y1981

/-!
# Preskriptionslagen (1981:130) — Limitation Act

End-to-end Lean 4 formalization of Sweden's statutory limitation periods (`2 §` st. 1–2)
and interruption/reset rules (`5 §`, `6 §`), linked directly to kernel-verified `Loc`
coordinates in `SweLaw.S.y1981.cat`.
-/

namespace SweLaw.Rules.Preskriptionslagen
open SweLaw

/-! ## Kernel-verified statutory coordinates in `SweLaw.S.y1981` -/

/-- 2 § st. 1: General limitation period of 10 years. -/
noncomputable def loc_2_st1 : Loc :=
  ⟨SweLaw.S.y1981.cat, 13, "sfs-1981-130", some 1, "2", "st-1", some 0⟩

/-- 2 § st. 2: Consumer claim limitation period of 3 years. -/
noncomputable def loc_2_st2 : Loc :=
  ⟨SweLaw.S.y1981.cat, 13, "sfs-1981-130", some 1, "2", "st-2", some 1⟩

/-- 5 § st. 1: Ways limitation is interrupted (*preskriptionsavbrott*). -/
noncomputable def loc_5_st1 : Loc :=
  ⟨SweLaw.S.y1981.cat, 13, "sfs-1981-130", some 4, "5", "st-1", some 0⟩

/-- 6 § st. 1: After interruption, a fresh limitation period runs under 2 §. -/
noncomputable def loc_6_st1 : Loc :=
  ⟨SweLaw.S.y1981.cat, 13, "sfs-1981-130", some 5, "6", "st-1", some 0⟩

noncomputable def citedProvisions : List Loc :=
  [loc_2_st1, loc_2_st2, loc_5_st1, loc_6_st1]

/-- Every formalized provision of Preskriptionslagen (1981:130) exists and is in force. -/
theorem provisions_in_force : citedProvisions.all Loc.inForce = true := by
  decide +kernel

/-! ## Statutory formulas -/

inductive ClaimKind where
  | general
  | consumer
  deriving DecidableEq, Repr, Inhabited

/-- 2 § st. 1–2: Statutory limitation period in years (10 general, 3 consumer). -/
def limitationYears : ClaimKind → Nat
  | .general => 10
  | .consumer => 3

/-- Whether a claim has become time-barred (`elapsedYears ≥ limitationYears`). -/
def isPrescribed (kind : ClaimKind) (elapsedYears : Nat) : Bool :=
  decide (limitationYears kind ≤ elapsedYears)

/-- 6 § st. 1: Elapsed years since creation or last interruption (if interrupted before expiry). -/
def effectiveElapsed (kind : ClaimKind) (createdAt : Nat) (lastInterruption : Option Nat) (now : Nat) : Nat :=
  match lastInterruption with
  | none => now - createdAt
  | some t =>
    if t ≥ createdAt ∧ t - createdAt < limitationYears kind ∧ now ≥ t then
      now - t
    else
      now - createdAt

/-! ## Machine-checked properties -/

/-- Consumer claims prescribe strictly faster than general claims (3 < 10 years). -/
theorem consumer_shorter_than_general :
    limitationYears .consumer < limitationYears .general := by
  decide

/-- If a general claim is prescribed, a consumer claim of the same age is also prescribed. -/
theorem general_prescribed_implies_consumer {e : Nat}
    (h : isPrescribed .general e = true) : isPrescribed .consumer e = true := by
  simp only [isPrescribed, decide_eq_true_eq] at h ⊢
  simp only [limitationYears] at h ⊢
  omega

/-- Monotonicity: once prescribed, passing more time never revives the claim. -/
theorem prescribed_mono {k : ClaimKind} {e₁ e₂ : Nat} (hle : e₁ ≤ e₂)
    (h : isPrescribed k e₁ = true) : isPrescribed k e₂ = true := by
  simp only [isPrescribed, decide_eq_true_eq] at h ⊢
  omega

/-- A timely interruption on day/year `t` resets the elapsed clock to 0 on `t`, preventing prescription. -/
theorem timely_interruption_prevents_prescription (k : ClaimKind) {created t : Nat}
    (hge : t ≥ created) (hlt : t - created < limitationYears k) :
    isPrescribed k (effectiveElapsed k created (some t) t) = false := by
  have hpos : 0 < limitationYears k := by cases k <;> decide
  have hcond : t ≥ created ∧ t - created < limitationYears k ∧ t ≥ t := ⟨hge, hlt, Nat.le_refl t⟩
  simp only [isPrescribed, decide_eq_false_iff_not]
  simp only [effectiveElapsed]
  rw [ite_eq_left_iff.mpr (fun hn => absurd hcond hn)]
  omega

end SweLaw.Rules.Preskriptionslagen
