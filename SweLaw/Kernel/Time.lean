import SweLaw.Kernel.Basic

/-!
# Temporal validity (`asOf : Date`) and transitional provisions

Models point-in-time validity of Swedish statutes (SFS):
- `Date`: calendar date (`YYYY-MM-DD`) with exact lexicographical key `y * 10000 + m * 100 + d`.
- `Lifespan`: an act's effective start date (`validFrom`, from `in_force` / `record_from`) and repeal date
  (`validUntil`, from `repealed`, exclusive—under Swedish drafting, an act repealed on `2026-06-01` ceases
  to apply at the start of that day), plus its repealing SFS (`repealedBy`).
- `TransitionalRule`: records an *övergångsbestämmelse* that keeps a repealed act applicable for old cases
  or until a sunset date (`appliesUntil`).
-/

namespace SweLaw

/-- Calendar date (`YYYY-MM-DD`). -/
structure Date where
  y : Nat
  m : Nat
  d : Nat
  deriving DecidableEq, Repr, Inhabited

namespace Date

/-- Monotonic integer key (`YYYYMMDD`) for valid calendar dates. -/
def toKey (dt : Date) : Nat := dt.y * 10000 + dt.m * 100 + dt.d

def le (a b : Date) : Bool := decide (a.toKey ≤ b.toKey)
def lt (a b : Date) : Bool := decide (a.toKey < b.toKey)

/-- Reference snapshot date of the SFS corpus: 28 October 2026. -/
def snapshotDate : Date := ⟨2026, 10, 28⟩

end Date

/-- Temporal lifespan of a statute in the SFS catalogue. -/
structure Lifespan where
  actId : String
  validFrom : Option Date
  validUntil : Option Date
  repealedBy : Option String
  deriving DecidableEq, Repr, Inhabited

namespace Lifespan

/-- Whether the statute is in force on date `d` (`validFrom ≤ d < validUntil`). -/
def inForceAt (l : Lifespan) (d : Date) : Bool :=
  (match l.validFrom with | none => true | some f => Date.le f d) &&
  (match l.validUntil with | none => true | some u => Date.lt d u)

/-- Well-formedness: if both start and repeal dates are known, `validFrom ≤ validUntil`. -/
def ordered (l : Lifespan) : Bool :=
  match l.validFrom, l.validUntil with
  | some f, some u => Date.le f u
  | _, _ => true

theorem not_inForce_before_start {l : Lifespan} {f d : Date}
    (hf : l.validFrom = some f) (hlt : d.toKey < f.toKey) : l.inForceAt d = false := by
  simp only [inForceAt, hf, Date.le, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  exact Or.inl (by omega)

theorem not_inForce_at_repeal {l : Lifespan} {u d : Date}
    (hu : l.validUntil = some u) (hle : u.toKey ≤ d.toKey) : l.inForceAt d = false := by
  simp only [inForceAt, hu, Date.lt, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  exact Or.inr (by omega)

theorem inForce_between {l : Lifespan} {f u d : Date}
    (hf : l.validFrom = some f) (hu : l.validUntil = some u)
    (h1 : f.toKey ≤ d.toKey) (h2 : d.toKey < u.toKey) : l.inForceAt d = true := by
  simp only [inForceAt, hf, hu, Date.le, Date.lt, Bool.and_eq_true, decide_eq_true_eq]
  exact ⟨h1, h2⟩

end Lifespan

/-- A transitional provision (*övergångsbestämmelse*) extending a repealed statute's effect. -/
structure TransitionalRule where
  repealedAct : String
  repealingAct : String
  /-- `none` means indefinite for pre-repeal cases; `some u` means active until date `u` (exclusive). -/
  appliesUntil : Option Date
  note : String
  deriving DecidableEq, Repr, Inhabited

/-- Whether a statute is effective on date `d`, either in force directly or kept alive by a transitional rule. -/
def effectiveAt (l : Lifespan) (ts : List TransitionalRule) (d : Date) : Bool :=
  l.inForceAt d || ts.any (fun t =>
    t.repealedAct == l.actId &&
    match t.appliesUntil with
    | none => true
    | some u => Date.lt d u)

theorem inForce_implies_effective {l : Lifespan} {ts : List TransitionalRule} {d : Date}
    (h : l.inForceAt d = true) : effectiveAt l ts d = true := by
  simp [effectiveAt, h]

end SweLaw
