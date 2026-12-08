import SweLaw.Kernel.Basic

/-!
# Statutory definitions

Every statutory definition extracted by fixed rules from Swedish acts in force ("Med X avses i denna lag ...",
"I denna lag avses med: ..."). Each `Def` carries a positional `Loc` witness so `decide +kernel` checks in O(1)
that the defining stycke exists and is in force (`Def.ok_sound`).
-/

namespace SweLaw

/-- Stated scope of a statutory definition ("i denna lag", "i detta kapitel", "i denna paragraf"). -/
inductive DefScope where
  | act | chapter | paragraph
  deriving DecidableEq, Repr, Inhabited

/-- A statutory definition read from the words of `site`. -/
structure Def where
  /-- normalized lowercase term being defined (e.g. "konsument", "luftfartyg") -/
  term : String
  /-- scope stated in the provision -/
  scope : DefScope
  /-- where the definition sits -/
  site : Loc
  /-- opening words of the definition (quoted from the official text) -/
  words : String
  deriving Repr, Inhabited

/-- A definition is sound when its term is non-empty and its defining subdivision exists and is in force. -/
def Def.ok (d : Def) : Bool := d.term != "" && d.site.inForce

theorem Def.ok_sound {d : Def} (h : d.ok = true) :
    d.term ≠ "" ∧ ∃ c ∈ d.site.cat, c.id = d.site.act ∧ c.live d.site.art d.site.path = true := by
  simp only [Def.ok, Bool.and_eq_true, bne_iff_ne] at h
  exact ⟨h.1, Loc.inForce_live h.2⟩

theorem Def.all_sound {ds : List Def} (h : ds.all Def.ok = true) :
    ∀ d ∈ ds, d.term ≠ "" ∧ ∃ c ∈ d.site.cat, c.id = d.site.act ∧ c.live d.site.art d.site.path = true := by
  intro d hd
  exact Def.ok_sound (List.all_eq_true.1 h d hd)

end SweLaw
