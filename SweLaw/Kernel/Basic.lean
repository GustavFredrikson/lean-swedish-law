/-!
# The kernel: acts, paragraphs, stycken, places, references

Adapted from the kernel of `lexifina/lean-romania-law` (CC0 1.0), with Romanian articles and subdivisions read as
Swedish paragraphs (§) and their stycken and punkter.

Everything in `SweLaw` is built on these definitions. The generated modules state every act of the Swedish Code of
Statutes (Svensk författningssamling, SFS) held in `lexifina/sweden-law`, in force or not, as data (`Act`, `Art`),
every cross-reference read from the words of the acts in force (`Ref`) and every fault found (`Fault`, in
`Fault.lean`). Theorems beside the data are checked by Lean's kernel with `decide +kernel`.

What a theorem here establishes:
* `Ref.ok`: the citing stycke exists, and the cited act, paragraph, stycke or punkt exists and is in force in the
  structure read from the consolidated text (`Ref.ok_sound` states it in terms of `Act.has` and `Act.live`).
* Fault certificates prove a fault from that structure (the cited paragraph is not in an act in force, the cited
  stycke is not in the paragraph, the cited paragraph reads "har upphävts", the cited act is repealed). Every fault
  quotes its words.

A theorem proves a statement about the text as it was read by the fixed rules of `tools/`; it does not prove that the
reading is right. Every fault quotes the words it rests on.

A paragraph (`Art`) is named "3:1" (3 kap. 1 §) in an act divided into chapters and "1" (1 §) in one that is not;
"ingress" holds the words of an act written without paragraphs, and "kap-3" stands for a chapter that "har upphävts"
as a whole. Its stycken are paths "st-1", "st-2", and the punkter of a stycke "st-1/p-1", "st-1/p-2", ...
A place (`Loc`) names its act by position in a catalogue bucket (`cat`, `ci`), its paragraph by position in the act
(`ai`) and its stycke by position in the paragraph (`idx`), so the kernel checks one entry at each level instead of
searching; `Loc.valid_has` and `Loc.inForce_live` show that the check at the positions implies the search.
The catalogue buckets and every act's list of paragraphs are checked against the declarations themselves
(`SweLaw.Kernel.Index`): a list that leaves out or adds a declaration fails the build.
-/

namespace SweLaw

/-- Status of an act or of a paragraph. For an act, as `laws.csv` of the source gives it: in force, repealed,
`future` (adopted, not yet in force, or waiting for a day the Government decides), `neverInForce`, or `unknown` (the
source could not read it). For a paragraph: in force, or `repealed` ("har upphävts"). -/
inductive Status where
  | inForce | repealed | future | neverInForce | unknown
  deriving DecidableEq, Repr, Inhabited

/-- A paragraph: its designation ("3:1", "3:1a", "12", "ingress", "kap-3"), its status, and every stycke and punkt
below it as a path ("st-1", "st-2/p-3") with its status. The paragraph as a whole is the path "". -/
structure Art where
  id : String
  status : Status
  subs : List (String × Status)
  deriving Repr, Inhabited

/-- An act: its key ("sfs-1962-700" for SFS 1962:700, brottsbalken), its status, and its paragraphs in order (empty
for an act not in force, which the catalogue keeps so that a reference to it is told apart from one to nothing). -/
structure Act where
  id : String
  status : Status
  /-- the year of its SFS number -/
  year : Nat
  arts : List Art
  deriving Repr, Inhabited

/-- The entry at position `i` (from 0). -/
def nth {α : Type} : List α → Nat → Option α
  | [], _ => none
  | x :: _, 0 => some x
  | _ :: xs, n + 1 => nth xs n

theorem nth_mem {α : Type} : ∀ (l : List α) (i : Nat) (x : α), nth l i = some x → x ∈ l
  | [], _, _, h => by simp [nth] at h
  | y :: ys, 0, x, h => by
      simp only [nth, Option.some.injEq] at h
      subst h
      exact List.mem_cons.2 (Or.inl rfl)
  | y :: ys, i + 1, x, h => by
      simp only [nth] at h
      exact List.mem_cons.2 (Or.inr (nth_mem ys i x h))

namespace Art

/-- The subdivision `path` exists ("" is the caput). -/
def has (a : Art) (path : String) : Bool :=
  path == "" || a.subs.any (fun x => x.1 == path)

/-- The subdivision `path` exists and is in force. -/
def live (a : Art) (path : String) : Bool :=
  a.status == .inForce && (path == "" || a.subs.any (fun x => x.1 == path && x.2 == .inForce))

/-- How many subdivisions carry the path `path` (two means a duplicate designation). -/
def count (a : Art) (path : String) : Nat :=
  (a.subs.filter (fun x => x.1 == path)).length

end Art

namespace Act

/-- Article `art` exists in the act and has the subdivision `path` ("" with art "" is the act itself). -/
def has (a : Act) (art path : String) : Bool :=
  (art == "" && path == "") || a.arts.any (fun x => x.id == art && x.has path)

/-- The act is in force, and so are article `art` and its subdivision `path`. -/
def live (a : Act) (art path : String) : Bool :=
  a.status == .inForce && ((art == "" && path == "") || a.arts.any (fun x => x.id == art && x.live path))

/-- How many articles carry the designation `art`. -/
def count (a : Act) (art : String) : Nat :=
  (a.arts.filter (fun x => x.id == art)).length

end Act

/-- A place in the law. `cat` is the catalogue bucket holding the act and `ci` its position there; `ai` is the article's
position in the act (`none`: the act itself, with `art` and `path` empty); `idx` the subdivision's position in the
article (`none`: the caput, with `path` empty). -/
structure Loc where
  cat : List Act
  ci : Nat
  act : String
  ai : Option Nat
  art : String
  path : String
  idx : Option Nat
  deriving Repr, Inhabited

namespace Loc

/-- The article a place names (when it exists). -/
def artOf (l : Loc) : Option Art :=
  match nth l.cat l.ci with
  | none => none
  | some c =>
    match l.ai with
    | none => none
    | some j => nth c.arts j

/-- The subdivision at the positions inside article `a` matches the path. -/
def subOk (a : Art) (path : String) (idx : Option Nat) : Bool :=
  match idx with
  | none => path == ""
  | some i =>
    match nth a.subs i with
    | some x => x.1 == path
    | none => false

def subLive (a : Art) (path : String) (idx : Option Nat) : Bool :=
  a.status == .inForce &&
  match idx with
  | none => path == ""
  | some i =>
    match nth a.subs i with
    | some x => x.1 == path && x.2 == .inForce
    | none => false

/-- The place exists. -/
def valid (l : Loc) : Bool :=
  match nth l.cat l.ci with
  | none => false
  | some c =>
    c.id == l.act &&
    match l.ai with
    | none => l.art == "" && l.path == ""
    | some j =>
      match nth c.arts j with
      | none => false
      | some a => a.id == l.art && subOk a l.path l.idx

/-- The place exists and is in force (the act, the article and the subdivision). -/
def inForce (l : Loc) : Bool :=
  match nth l.cat l.ci with
  | none => false
  | some c =>
    c.id == l.act && c.status == .inForce &&
    match l.ai with
    | none => l.art == "" && l.path == ""
    | some j =>
      match nth c.arts j with
      | none => false
      | some a => a.id == l.art && subLive a l.path l.idx

theorem subOk_has {a : Art} {p : String} {i : Option Nat} (h : subOk a p i = true) : a.has p = true := by
  cases i with
  | none =>
    simp only [subOk, beq_iff_eq] at h
    simp [Art.has, h]
  | some i =>
    simp only [subOk] at h
    cases hx : nth a.subs i with
    | none => simp [hx] at h
    | some x =>
      simp only [hx, beq_iff_eq] at h
      simp only [Art.has, Bool.or_eq_true, List.any_eq_true, beq_iff_eq]
      exact Or.inr ⟨x, nth_mem _ _ _ hx, h⟩

theorem subLive_live {a : Art} {p : String} {i : Option Nat} (h : subLive a p i = true) : a.live p = true := by
  simp only [subLive, Bool.and_eq_true] at h
  obtain ⟨hs, h⟩ := h
  cases i with
  | none =>
    simp only [beq_iff_eq] at h
    simp only [Art.live, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at hs ⊢
    exact ⟨hs, Or.inl h⟩
  | some i =>
    cases hx : nth a.subs i with
    | none => simp [hx] at h
    | some x =>
      simp only [hx, Bool.and_eq_true, beq_iff_eq] at h
      simp only [Art.live, Bool.and_eq_true, Bool.or_eq_true, List.any_eq_true, beq_iff_eq] at hs ⊢
      exact ⟨hs, Or.inr ⟨x, nth_mem _ _ _ hx, h⟩⟩

/-- A valid place names an act of the catalogue that has the article and the subdivision. -/
theorem valid_has {l : Loc} (h : l.valid = true) : ∃ c ∈ l.cat, c.id = l.act ∧ c.has l.art l.path = true := by
  unfold valid at h
  split at h
  · contradiction
  · rename_i c hc
    simp only [Bool.and_eq_true, beq_iff_eq] at h
    obtain ⟨hid, h⟩ := h
    refine ⟨c, nth_mem _ _ _ hc, hid, ?_⟩
    split at h
    · simp only [Bool.and_eq_true, beq_iff_eq] at h
      simp [Act.has, h.1, h.2]
    · split at h
      · contradiction
      · rename_i a ha
        simp only [Bool.and_eq_true, beq_iff_eq] at h
        simp only [Act.has, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, List.any_eq_true]
        exact Or.inr ⟨a, nth_mem _ _ _ ha, h.1, subOk_has h.2⟩

/-- A place in force names an act of the catalogue in which the article and the subdivision are in force. -/
theorem inForce_live {l : Loc} (h : l.inForce = true) : ∃ c ∈ l.cat, c.id = l.act ∧ c.live l.art l.path = true := by
  unfold inForce at h
  split at h
  · contradiction
  · rename_i c hc
    simp only [Bool.and_eq_true, beq_iff_eq] at h
    obtain ⟨⟨hid, hst⟩, h⟩ := h
    refine ⟨c, nth_mem _ _ _ hc, hid, ?_⟩
    split at h
    · simp only [Bool.and_eq_true, beq_iff_eq] at h
      simp [Act.live, hst, h.1, h.2]
    · split at h
      · contradiction
      · rename_i a ha
        simp only [Bool.and_eq_true, beq_iff_eq] at h
        simp only [Act.live, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, List.any_eq_true]
        exact ⟨hst, Or.inr ⟨a, nth_mem _ _ _ ha, h.1, subLive_live h.2⟩⟩

end Loc

/-- A cross-reference read from the words of `src` to `dst`. -/
structure Ref where
  src : Loc
  dst : Loc
  deriving Repr, Inhabited

/-- A reference is sound when the citing subdivision exists and the cited one exists and is in force. -/
def Ref.ok (r : Ref) : Bool := r.src.valid && r.dst.inForce

theorem Ref.ok_sound {r : Ref} (h : r.ok = true) :
    (∃ c ∈ r.src.cat, c.id = r.src.act ∧ c.has r.src.art r.src.path = true) ∧
    (∃ c ∈ r.dst.cat, c.id = r.dst.act ∧ c.live r.dst.art r.dst.path = true) := by
  simp only [Ref.ok, Bool.and_eq_true] at h
  exact ⟨Loc.valid_has h.1, Loc.inForce_live h.2⟩

theorem Ref.all_sound {rs : List Ref} (h : rs.all Ref.ok = true) :
    ∀ r ∈ rs, (∃ c ∈ r.src.cat, c.id = r.src.act ∧ c.has r.src.art r.src.path = true) ∧
      (∃ c ∈ r.dst.cat, c.id = r.dst.act ∧ c.live r.dst.art r.dst.path = true) := by
  intro r hr
  exact Ref.ok_sound (List.all_eq_true.1 h r hr)

end SweLaw
