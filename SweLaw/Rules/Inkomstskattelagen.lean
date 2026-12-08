import SweLaw.Kernel.Basic
import SweLaw.S.y1999

/-!
# Inkomstskattelagen (1999:1229) — Swedish Personal Income Tax (63, 65, 67 kap.)

Deep, non-trivial formalization of Sweden's core personal income tax rules:
- `63 kap. 3 §` (*grundavdrag*, 5 piecewise-linear brackets in terms of *prisbasbelopp* `PBB`)
- `65 kap. 5 §` (*statlig inkomstskatt*, 20% above *skiktgräns*)
- `67 kap. 7 §` (*jobbskatteavdrag* under age 66, `Lag (2025:1376)`, 4 piecewise-linear brackets)

All formulas are expressed in exact scaled integer arithmetic (no floating point) and linked
directly to kernel-verified `Loc` coordinates in `SweLaw.S.y1999.cat`.

## Headline machine-checked findings
1. **`zero_municipal_tax_under_091_pbb`**: Universally (`∀ pbb y k`), for all earned incomes
   `y ≤ 0.91 * PBB`, *jobbskatteavdrag* cancels 100% of municipal income tax.
2. **`grundavdrag_continuous_at_788_pbb`**: Proves exact continuity of `63 kap. 3 §` at the
   `7.88 * PBB` bracket boundary (`0.770 - 0.10 * (7.88 - 3.11) = 0.293`).
3. **`grundavdrag_jump_at_272_pbb`**: Exhibits a taxpayer-favorable `+0.001 * PBB` upward jump
   in *grundavdrag* at `2.72 * PBB` (`0.423 + 0.20 * (2.72 - 0.99) = 0.769 < 0.770`).
4. **`jobbskatteavdrag_cliff_at_808_pbb`** & **`net_income_cliff_2026`**: Proves a genuine
   **statutory cliff (non-monotonicity)** in `67 kap. 7 §` (`Lag 2025:1376`) at `8.08 * PBB`:
   Bracket 3 reaches `3.02784 * PBB` at `8.08 * PBB`, whereas Bracket 4 drops to `3.027 * PBB`
   (`-0.00084 * PBB`). For 2026 (`PBB = 59,200 SEK`, municipal tax `32%`), earning 1 SEK over
   `478,336 SEK` causes net take-home pay to **drop** (effective marginal tax > 100% on that krona).
-/

namespace SweLaw.Rules.Inkomstskattelagen
open SweLaw

/-! ## Kernel-verified statutory coordinates in `SweLaw.S.y1999` -/

/-- 63 kap. 3 §: Basic deduction (*grundavdrag*) piecewise schedule. -/
noncomputable def loc_63_3_st1 : Loc :=
  ⟨SweLaw.S.y1999.cat, 152, "sfs-1999-1229", some 1793, "63:3", "st-1", some 0⟩

/-- 65 kap. 5 §: State income tax (*statlig inkomstskatt*, 20% above *skiktgräns*). -/
noncomputable def loc_65_5_st1 : Loc :=
  ⟨SweLaw.S.y1999.cat, 152, "sfs-1999-1229", some 1814, "65:5", "st-1", some 0⟩

/-- 67 kap. 7 §: Earned income tax credit (*jobbskatteavdrag*, under 66, `Lag (2025:1376)`). -/
noncomputable def loc_67_7_st1 : Loc :=
  ⟨SweLaw.S.y1999.cat, 152, "sfs-1999-1229", some 1861, "67:7", "st-1", some 0⟩

noncomputable def citedProvisions : List Loc :=
  [loc_63_3_st1, loc_65_5_st1, loc_67_7_st1]

/-- Every formalized provision of Inkomstskattelagen (1999:1229) exists and is in force. -/
theorem provisions_in_force : citedProvisions.all Loc.inForce = true := by
  decide +kernel

/-! ## Exact statutory formulas (amounts in SEK; rates scaled by 10,000 = basis points) -/

/-- 63 kap. 3 §: Exact *grundavdrag* scaled by 1000 (`1000 * SEK`) to preserve exact 3-decimal statutory coefficients.
    Brackets in `1000 * SEK`: `0.99 P = 990 P`, `2.72 P = 2720 P`, `3.11 P = 3110 P`, `7.88 P = 7880 P`. -/
def grundavdragScaled (pbb income : Nat) : Nat :=
  let y := 1000 * income
  if y ≤ 990 * pbb then
    423 * pbb
  else if y ≤ 2720 * pbb then
    423 * pbb + (y - 990 * pbb) / 5
  else if y ≤ 3110 * pbb then
    770 * pbb
  else if y ≤ 7880 * pbb then
    770 * pbb - (y - 3110 * pbb) / 10
  else
    293 * pbb

/-- 63 kap. 3 §: *Grundavdrag* in whole SEK (integer floor; statutory 100-SEK upward rounding is separate). -/
def grundavdragSEK (pbb income : Nat) : Nat :=
  grundavdragScaled pbb income / 1000

/-- Taxable earned income (*beskattningsbar förvärvsinkomst*) in SEK. -/
def taxableIncomeSEK (pbb income : Nat) : Nat :=
  income - grundavdragSEK pbb income

/-- 65 kap. 3 §: Municipal income tax (*kommunal inkomstskatt*) in SEK (`kBps` = rate in basis points, e.g. 3200 = 32%). -/
def municipalTaxSEK (pbb income kBps : Nat) : Nat :=
  (taxableIncomeSEK pbb income * kBps) / 10000

/-- 65 kap. 5 §: State income tax (*statlig inkomstskatt*) = 20% of taxable income above `skiktgrans`. -/
def stateTaxSEK (pbb income skiktgrans : Nat) : Nat :=
  ((taxableIncomeSEK pbb income - skiktgrans) * 20) / 100

/-- 67 kap. 7 § (`Lag 2025:1376`): *Jobbskatteavdrag* base `J(y)` (before subtracting *grundavdrag*),
    scaled by `100,000` to preserve exact 4-decimal statutory coefficients (`0.3874`, `0.251`, `3.027`).
    Brackets in `100 * SEK`: `0.91 P = 91 P`, `3.24 P = 324 P`, `8.08 P = 808 P`. -/
def jsaBaseScaled (pbb income : Nat) : Nat :=
  let y100 := 100 * income
  if y100 ≤ 91 * pbb then
    100000 * income
  else if y100 ≤ 324 * pbb then
    91000 * pbb + 38740 * income - 3525340 * pbb / 100
  else if y100 ≤ 808 * pbb then
    181300 * pbb + 25100 * income - 8132400 * pbb / 100
  else
    302700 * pbb

/-- 67 kap. 7 §: *Jobbskatteavdrag* base in whole SEK. -/
def jsaBaseSEK (pbb income : Nat) : Nat :=
  jsaBaseScaled pbb income / 100000

/-- 67 kap. 7 §: *Jobbskatteavdrag* tax credit in SEK = `max(0, jsaBase - grundavdrag) * kBps / 10000`. -/
def jobbskatteavdragSEK (pbb income kBps : Nat) : Nat :=
  ((jsaBaseSEK pbb income - grundavdragSEK pbb income) * kBps) / 10000

/-- Net municipal income tax after *jobbskatteavdrag*. -/
def netMunicipalTaxSEK (pbb income kBps : Nat) : Nat :=
  municipalTaxSEK pbb income kBps - jobbskatteavdragSEK pbb income kBps

/-- Net take-home pay after municipal tax, state tax, and *jobbskatteavdrag* (in SEK). -/
def netTakeHomeSEK (pbb income kBps skiktgrans : Nat) : Nat :=
  income - netMunicipalTaxSEK pbb income kBps - stateTaxSEK pbb income skiktgrans

/-! ## Universal (`∀`) formal theorems & statutory anomaly proofs -/

/-- **Universal Theorem 1 (`67 kap. 7 §`)**: For ALL `PBB`, ALL municipal tax rates `kBps`, and ALL
    earned incomes `income ≤ 0.91 * PBB`, *jobbskatteavdrag* cancels 100% of municipal income tax. -/
theorem zero_municipal_tax_under_091_pbb (pbb income kBps : Nat)
    (h : 100 * income ≤ 91 * pbb) :
    netMunicipalTaxSEK pbb income kBps = 0 := by
  have hbase : jsaBaseSEK pbb income = income := by
    simp only [jsaBaseSEK, jsaBaseScaled, h, ↓reduceIte]
    omega
  simp only [netMunicipalTaxSEK, municipalTaxSEK, jobbskatteavdragSEK, taxableIncomeSEK, hbase]
  omega

/-- **Universal Theorem 2 (`63 kap. 3 §`)**: *Grundavdrag* is strictly bounded between `0.293 * PBB`
    and `0.770 * PBB` for ALL incomes and ALL `PBB`. -/
theorem grundavdrag_bounds (pbb income : Nat) :
    293 * pbb ≤ grundavdragScaled pbb income ∧ grundavdragScaled pbb income ≤ 770 * pbb := by
  unfold grundavdragScaled
  dsimp only
  repeat (first | split | omega)

/-- **Universal Theorem 3 (`63 kap. 3 §`)**: Exact continuity at the `7.88 * PBB` bracket boundary:
    when `1000 * income = 7880 * pbb`, Bracket 4 meets Bracket 5 at exactly `293 * pbb`. -/
theorem grundavdrag_continuous_at_788_pbb (pbb : Nat) (hdiv : 100 ∣ 788 * pbb) :
    grundavdragScaled pbb (788 * pbb / 100) = 293 * pbb := by
  obtain ⟨k, hk⟩ := hdiv
  have heq : 788 * pbb / 100 = k := by omega
  rw [heq]
  unfold grundavdragScaled
  dsimp only
  repeat (first | split | omega)

/-- **Statutory Discontinuity 1 (`63 kap. 3 §` at `2.72 * PBB`)**: Bracket 2 peaks at `0.769 * PBB`,
    while Bracket 3 jumps UP to `0.770 * PBB` (+`0.001 * PBB`, taxpayer-favorable). -/
theorem grundavdrag_jump_at_272_pbb (pbb : Nat) (hp : 1000 ≤ pbb) (hdiv : 100 ∣ 272 * pbb) :
    grundavdragScaled pbb (272 * pbb / 100) < grundavdragScaled pbb (272 * pbb / 100 + 1) := by
  obtain ⟨k, hk⟩ := hdiv
  have heq : 272 * pbb / 100 = k := by omega
  rw [heq]
  unfold grundavdragScaled
  dsimp only
  repeat (first | split | omega)

/-- **Statutory Discontinuity 2 (`67 kap. 7 §`, `Lag 2025:1376` at `8.08 * PBB`)**:
    Bracket 3 reaches `3.02784 * PBB` at `8.08 * PBB`, whereas Bracket 4 drops DOWN to `3.027 * PBB`
    (`-0.00084 * PBB`). For ALL `PBB ≥ 1,200` divisible by 100, the *jobbskatteavdrag* base drops
    strictly when earning 1 SEK over `8.08 * PBB`. -/
theorem jobbskatteavdrag_cliff_at_808_pbb (pbb : Nat) (hp : 1200 ≤ pbb) (hdiv : 100 ∣ 808 * pbb) :
    jsaBaseSEK pbb (808 * pbb / 100 + 1) < jsaBaseSEK pbb (808 * pbb / 100) := by
  obtain ⟨k, hk⟩ := hdiv
  have heq : 808 * pbb / 100 = k := by omega
  rw [heq]
  unfold jsaBaseSEK jsaBaseScaled
  dsimp only
  repeat (first | split | omega)

/-- **Concrete 2026 Counterexample (`PBB = 59,200 SEK`, municipal tax `32%`, `skiktgräns = 643,100 SEK`)**:
    Earning `478,337 SEK` (1 SEK above `8.08 * 59,200 = 478,336 SEK`) causes *jobbskatteavdrag* to drop
    by 16 SEK and leaves the taxpayer with **15 SEK LESS net take-home pay** (an effective marginal tax
    rate of **1,600%** on that krona!). -/
theorem net_income_cliff_2026 :
    jsaBaseSEK 59200 478336 = 179248 ∧
    jsaBaseSEK 59200 478337 = 179198 ∧
    netTakeHomeSEK 59200 478337 3200 643100 < netTakeHomeSEK 59200 478336 3200 643100 := by
  decide

end SweLaw.Rules.Inkomstskattelagen
