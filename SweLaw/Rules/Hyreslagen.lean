import SweLaw.Kernel.Basic
import SweLaw.S.y1970

/-!
# Jordabalken (1970:994) 12 kap. — Hyreslagen (Tenancy Act)

End-to-end Lean 4 formalization of Sweden's statutory residential vs. commercial tenancy
notice periods (`12 kap. 4 §`, `12 kap. 5 §`) and rent-default forfeiture grace periods
(`12 kap. 42 §`), linked directly to kernel-verified `Loc` coordinates in `SweLaw.S.y1970.cat`.
-/

namespace SweLaw.Rules.Hyreslagen
open SweLaw

/-! ## Kernel-verified statutory coordinates in `SweLaw.S.y1970` -/

/-- 12 kap. 4 § st. 1: Default indefinite-term notice periods (3 mo residential, 9 mo commercial). -/
noncomputable def loc_12_4_st1 : Loc :=
  ⟨SweLaw.S.y1970.cat, 91, "sfs-1970-994", some 240, "12:4", "st-1", some 0⟩

/-- 12 kap. 5 § st. 1: Residential tenant always has the right to terminate with 3 months' notice. -/
noncomputable def loc_12_5_st1 : Loc :=
  ⟨SweLaw.S.y1970.cat, 91, "sfs-1970-994", some 241, "12:5", "st-1", some 0⟩

/-- 12 kap. 42 § st. 1: Forfeiture (*förverkande*) for unpaid rent (> 1 week residential, > 2 weekdays commercial). -/
noncomputable def loc_12_42_st1 : Loc :=
  ⟨SweLaw.S.y1970.cat, 91, "sfs-1970-994", some 293, "12:42", "st-1", some 0⟩

noncomputable def citedProvisions : List Loc :=
  [loc_12_4_st1, loc_12_5_st1, loc_12_42_st1]

/-- Every formalized provision of Jordabalken 12 kap. exists and is in force. -/
theorem provisions_in_force : citedProvisions.all Loc.inForce = true := by
  decide +kernel

/-! ## Statutory formulas -/

inductive LeaseKind where
  | residential  -- bostadslägenhet
  | commercial   -- lokal
  deriving DecidableEq, Repr, Inhabited

/-- 12 kap. 4 § st. 1: Default indefinite-term notice period in months (3 residential, 9 commercial). -/
def defaultNoticeMonths : LeaseKind → Nat
  | .residential => 3
  | .commercial => 9

/-- 12 kap. 5 § st. 1: Effective notice period for a residential tenant is capped at 3 months even if a longer period was agreed. -/
def residentialTenantEffectiveNotice (agreedMonths : Nat) : Nat :=
  min agreedMonths 3

/-- 12 kap. 42 § st. 1: Rent-arrears grace threshold before forfeiture (7 days residential, 2 weekdays commercial). -/
def rentForfeitureGraceDays : LeaseKind → Nat
  | .residential => 7
  | .commercial => 2

/-- Whether rent delay triggers forfeiture (`daysLate > graceDays`). -/
def rentForfeitureTriggered (k : LeaseKind) (daysLate : Nat) : Bool :=
  decide (rentForfeitureGraceDays k < daysLate)

/-! ## Machine-checked properties -/

/-- A residential tenant's statutory notice period never exceeds 3 months regardless of contract wording (`12 kap. 5 §`). -/
theorem residential_tenant_notice_le_3 (agreed : Nat) :
    residentialTenantEffectiveNotice agreed ≤ 3 := by
  simp only [residentialTenantEffectiveNotice]
  exact Nat.min_le_right _ _

/-- Residential tenants enjoy a strictly longer rent-arrears grace period than commercial tenants (7 > 2 days). -/
theorem residential_grace_gt_commercial :
    rentForfeitureGraceDays .commercial < rentForfeitureGraceDays .residential := by
  decide

/-- Any delay that triggers residential rent forfeiture would also trigger commercial forfeiture. -/
theorem residential_forfeiture_implies_commercial {d : Nat}
    (h : rentForfeitureTriggered .residential d = true) :
    rentForfeitureTriggered .commercial d = true := by
  simp only [rentForfeitureTriggered, decide_eq_true_eq] at h ⊢
  simp only [rentForfeitureGraceDays] at h ⊢
  omega

/-- Boundary check: 7 days late does not forfeit a residential lease; 8 days does. -/
theorem examples_hyreslagen :
    rentForfeitureTriggered .residential 7 = false ∧
    rentForfeitureTriggered .residential 8 = true ∧
    rentForfeitureTriggered .commercial 2 = false ∧
    rentForfeitureTriggered .commercial 3 = true := by
  decide

end SweLaw.Rules.Hyreslagen
