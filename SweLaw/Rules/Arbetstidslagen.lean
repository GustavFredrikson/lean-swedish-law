import SweLaw.Kernel.Basic
import SweLaw.S.y1982

/-!
# Arbetstidslagen (1982:673) — Working Hours Act

End-to-end Lean 4 formalization of Sweden's statutory working-time caps, overtime limits,
and daily/weekly rest minimums (`5 §`, `8 §`, `8 a §`, `10 b §`, `13 §`, `14 §`), linked
directly to their kernel-verified `Loc` coordinates in `SweLaw.S.y1982.cat`.
-/

namespace SweLaw.Rules.Arbetstidslagen
open SweLaw

/-! ## Kernel-verified statutory coordinates in `SweLaw.S.y1982` -/

/-- 5 § st. 1: Ordinary working hours max 40 hours/week. -/
noncomputable def loc_5_st1 : Loc :=
  ⟨SweLaw.S.y1982.cat, 97, "sfs-1982-673", some 4, "5", "st-1", some 0⟩

/-- 8 § st. 1: General overtime (*allmän övertid*) max 48h/4 weeks or 50h/month, max 200h/year. -/
noncomputable def loc_8_st1 : Loc :=
  ⟨SweLaw.S.y1982.cat, 97, "sfs-1982-673", some 7, "8", "st-1", some 0⟩

/-- 8 a § st. 1: Extra overtime (*extra övertid*) max 150h/calendar year. -/
noncomputable def loc_8a_st1 : Loc :=
  ⟨SweLaw.S.y1982.cat, 97, "sfs-1982-673", some 8, "8a", "st-1", some 0⟩

/-- 8 a § st. 2: Combined general + extra overtime max 48h/4 weeks or 50h/month. -/
noncomputable def loc_8a_st2 : Loc :=
  ⟨SweLaw.S.y1982.cat, 97, "sfs-1982-673", some 8, "8a", "st-2", some 1⟩

/-- 10 b § st. 1: Total working time max 48h/week averaged over up to 4 months. -/
noncomputable def loc_10b_st1 : Loc :=
  ⟨SweLaw.S.y1982.cat, 97, "sfs-1982-673", some 12, "10b", "st-1", some 0⟩

/-- 13 § st. 1: Daily rest (*dygnsvila*) ≥ 11 consecutive hours per 24-hour period. -/
noncomputable def loc_13_st1 : Loc :=
  ⟨SweLaw.S.y1982.cat, 97, "sfs-1982-673", some 15, "13", "st-1", some 0⟩

/-- 14 § st. 1: Weekly rest (*veckovila*) ≥ 36 consecutive hours per 7-day period. -/
noncomputable def loc_14_st1 : Loc :=
  ⟨SweLaw.S.y1982.cat, 97, "sfs-1982-673", some 17, "14", "st-1", some 0⟩

noncomputable def citedProvisions : List Loc :=
  [loc_5_st1, loc_8_st1, loc_8a_st1, loc_8a_st2, loc_10b_st1, loc_13_st1, loc_14_st1]

/-- Every formalized provision of Arbetstidslagen (1982:673) exists and is in force in `SweLaw.S.y1982.cat`. -/
theorem provisions_in_force : citedProvisions.all Loc.inForce = true := by
  decide +kernel

/-! ## Statutory caps and compliance predicates -/

def maxOrdinaryHoursPerWeek : Nat := 40
def maxGeneralOvertimePerYear : Nat := 200
def maxExtraOvertimePerYear : Nat := 150
def maxOvertimePerFourWeeks : Nat := 48
def maxOvertimePerMonth : Nat := 50
def maxAvgTotalHoursPerWeek : Nat := 48
def minDailyRestHours : Nat := 11
def minWeeklyRestHours : Nat := 36

/-- Annual overtime compliance (`8 §` + `8 a §`). -/
def annualOvertimeCompliant (generalOvertime extraOvertime : Nat) : Prop :=
  generalOvertime ≤ maxGeneralOvertimePerYear ∧
  extraOvertime ≤ maxExtraOvertimePerYear

/-- 4-week schedule compliance (`5 §` + `8 §` + `8 a §` st. 2). -/
def fourWeekCompliant (ordinaryHours generalOT extraOT : Nat) : Prop :=
  ordinaryHours ≤ 4 * maxOrdinaryHoursPerWeek ∧
  generalOT + extraOT ≤ maxOvertimePerFourWeeks

/-- Daily 24-hour rest compliance (`13 §` st. 1). -/
def dailyRestCompliant (workHours restHours : Nat) : Prop :=
  workHours + restHours = 24 ∧ minDailyRestHours ≤ restHours

/-- Weekly 7-day (168h) rest compliance (`14 §` st. 1). -/
def weeklyRestCompliant (activeHours restHours : Nat) : Prop :=
  activeHours + restHours = 168 ∧ minWeeklyRestHours ≤ restHours

/-! ## Machine-checked invariants -/

/-- Total annual overtime (general + extra) can never exceed 350 hours (`8 §` + `8 a §`). -/
theorem total_annual_overtime_le_350 {g e : Nat} (h : annualOvertimeCompliant g e) :
    g + e ≤ 350 := by
  obtain ⟨hg, he⟩ := h
  simp only [maxGeneralOvertimePerYear, maxExtraOvertimePerYear] at hg he
  omega

/-- Over any compliant 4-week window, total hours (ordinary + overtime) never exceed 208 hours (52h/week). -/
theorem fourWeek_total_le_208 {ord g e : Nat} (h : fourWeekCompliant ord g e) :
    ord + g + e ≤ 208 := by
  obtain ⟨ho, hot⟩ := h
  simp only [maxOrdinaryHoursPerWeek, maxOvertimePerFourWeeks] at ho hot
  omega

/-- Daily rest of at least 11 hours (`13 §`) implies at most 13 working hours in any 24-hour period. -/
theorem daily_work_le_13 {w r : Nat} (h : dailyRestCompliant w r) : w ≤ 13 := by
  obtain ⟨hsum, hrest⟩ := h
  simp only [minDailyRestHours] at hrest
  omega

/-- Weekly rest of at least 36 hours (`14 §`) implies at most 132 non-rest hours in any 7-day period. -/
theorem weekly_active_le_132 {a r : Nat} (h : weeklyRestCompliant a r) : a ≤ 132 := by
  obtain ⟨hsum, hrest⟩ := h
  simp only [minWeeklyRestHours] at hrest
  omega

/-- An employee hitting the 40h/week ordinary cap + 48h/4-week overtime cap exceeds the 48h/week long-term average (`10 b §`),
    proving the 4-week overtime cap cannot be sustained every month over a 4-month averaging period. -/
theorem sustained_max_overtime_exceeds_eu_cap :
    4 * maxOrdinaryHoursPerWeek + maxOvertimePerFourWeeks > 4 * maxAvgTotalHoursPerWeek := by
  decide

end SweLaw.Rules.Arbetstidslagen
