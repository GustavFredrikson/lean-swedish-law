import SweLaw.Kernel.Def

/-!
# The scope of a definition covers the place where it sits

A word can mean different things in different acts: every statutory definition states its own scope ("i denna lag",
"i detta kapitel", "i denna paragraf"). A `ScopeObj` names what a scope covers: an act, one chapter of an act, or one
paragraph of an act. `ScopeObj.covers o d` checks that the definition `d` has the matching kind of scope and sits in
`o`: in that act, and for a chapter in a paragraph "K:N" of chapter K, for a paragraph in that paragraph.

`tools/terms_several_meanings.py` writes one `ScopeObj` for every definition of a term defined in more than one act
whose scope words are plain (`SweLaw/Scope`). Scopes that need legal reading ("i denna lag och i lagen (...)") are
not written here; they are listed in `results/terms_scope_not_proved.csv`.
-/

namespace SweLaw

/-- What a stated scope covers: an act (by key), chapter `kap` of an act, or paragraph `art` of an act. -/
inductive ScopeObj where
  | act (act : String)
  | chapter (act : String) (kap : String)
  | paragraph (act : String) (art : String)
  deriving DecidableEq, Repr, Inhabited

/-- The chapter part of a paragraph designation: "10" for "10:1". -/
def chapOf (art : String) : List Char := art.toList.takeWhile (· != ':')

/-- The paragraph `art` is in chapter `kap`: it is written "kap:N". -/
def inChapter (art kap : String) : Bool := art.toList.contains ':' && chapOf art == kap.toList

namespace ScopeObj

/-- The scope object covers the definition: same kind of scope, and the definition sits in it. -/
def covers : ScopeObj → Def → Bool
  | .act a, d => d.scope == .act && d.site.act == a
  | .chapter a k, d => d.scope == .chapter && d.site.act == a && inChapter d.site.art k
  | .paragraph a p, d => d.scope == .paragraph && d.site.act == a && d.site.art == p

/-- Every claim `(i, term, o)`: the `i`th definition (from 0) exists, defines `term`, and `o` covers it. -/
def checkAll (ds : List Def) (cs : List (Nat × String × ScopeObj)) : Bool :=
  cs.all fun c => match nth ds c.1 with
    | some d => d.term == c.2.1 && c.2.2.covers d
    | none => false

theorem covers_chapter {a k : String} {d : Def} (h : (ScopeObj.chapter a k).covers d = true) :
    d.scope = .chapter ∧ d.site.act = a ∧ inChapter d.site.art k = true := by
  simp only [covers, Bool.and_eq_true, beq_iff_eq] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

theorem covers_act {a : String} {d : Def} (h : (ScopeObj.act a).covers d = true) :
    d.scope = .act ∧ d.site.act = a := by
  simp only [covers, Bool.and_eq_true, beq_iff_eq] at h
  exact h

theorem covers_paragraph {a p : String} {d : Def} (h : (ScopeObj.paragraph a p).covers d = true) :
    d.scope = .paragraph ∧ d.site.act = a ∧ d.site.art = p := by
  simp only [covers, Bool.and_eq_true, beq_iff_eq] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

/-- A checked claim gives a definition in the list with that term, covered by its scope object. -/
theorem checkAll_sound {ds : List Def} {cs : List (Nat × String × ScopeObj)} (h : checkAll ds cs = true) :
    ∀ c ∈ cs, ∃ d ∈ ds, d.term = c.2.1 ∧ c.2.2.covers d = true := by
  intro c hc
  have := List.all_eq_true.1 h c hc
  cases hn : nth ds c.1 with
  | none => simp [hn] at this
  | some d =>
    simp only [hn, Bool.and_eq_true, beq_iff_eq] at this
    exact ⟨d, nth_mem ds c.1 d hn, this.1, this.2⟩

end ScopeObj

end SweLaw
