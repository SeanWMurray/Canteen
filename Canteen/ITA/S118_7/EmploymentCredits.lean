import Canteen.Core.Money

/-!
# The Canada employment credit (118(10)), and the credits and deductions for CPP and EI (118.7, 60(e), (e.1))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-118-10-118.7-60-e.1.txt` and `statute/ITA-60-e.txt`):

* **118(10)** 14% of the lesser of $1,000 (indexed) and the individual's income from an office or
  employment.
* **118.7** 14% of (a) employment insurance premiums (an employee's or a self-employment premium) and (b) Canada
  Pension Plan contributions under subsection 8(1) of that Act (the base contributions), each up to the year's maximum,
  and (c) the contributions on self-employed earnings (up to their maximum) less the 60(e) deduction.
* **60(e)** half of the base contributions on self-employed earnings (CPP 10(1)), up to their maximum, and all the
  enhanced ones (10(1.1), (1.2)), up to theirs, are deducted in computing income.
* **60(e.1)** the enhanced contributions under 8(1.1) and (1.2) of that Act, up to their maximum, are
  deducted in computing income.

The premiums and contributions are computed under the Employment Insurance Act and the Canada Pension
Plan, and are given here; the maximums and the 118(10) amount default to their 2025 values ($1,471,
EI $1,077.48, base CPP $3,356.10, enhanced CPP $678 + $396; on self-employed earnings, twice the CPP ones). Where the
individual also has employment, the self-employed maximums are what is left of them, given. In an individual's year, the 118(10) amount
is the year's indexed amount (`YearAmounts`), and the maximums are the year's from `maxima`. Not encoded: Quebec plans (118.7(a.1), (a.2), 60(g)),
56(1)(r)(v). Rounded down to the cent.
-/

namespace Canteen.ITA.EmploymentCredits

structure Amounts where
  employmentAmount : Cents := 147100
  eiMaximum : Cents := 107748
  cppBaseMaximum : Cents := 335610
  cppEnhancedMaximum : Cents := 107400
  /-- The maximums on self-employed earnings (CPP 10(1), and 10(1.1), (1.2)). -/
  selfBaseMaximum : Cents := 671220
  selfEnhancedMaximum : Cents := 214800
  deriving Repr, DecidableEq, Inhabited

/-- The maximum EI premiums and CPP contributions for each year, set under the Employment Insurance
Act and the Canada Pension Plan (not the Income Tax Act). Only years whose maximums are confirmed are
listed. -/
def maxima : List (Nat × Amounts) := [(2025, {})]

/-- The year's maximums, with the year's 118(10) amount. -/
def amountsFor (year : Nat) (employmentAmount : Cents) : Option Amounts :=
  ((maxima.find? (·.1 == year)).map (·.2)).map fun a => { a with employmentAmount }

structure Facts where
  /-- Income from an office or employment. -/
  employmentIncome : Cents := 0
  eiPremiums : Cents := 0
  /-- Employee's contributions under CPP 8(1), and under 8(1.1) and (1.2). -/
  cppBase : Cents := 0
  cppEnhanced : Cents := 0
  /-- Contributions on self-employed earnings under CPP 10(1), and under 10(1.1) and (1.2). -/
  selfBase : Cents := 0
  selfEnhanced : Cents := 0
  amounts : Amounts := {}
  deriving Repr, DecidableEq, Inhabited

/-- 118(10). -/
def employmentCredit (f : Facts) : Cents := min f.amounts.employmentAmount f.employmentIncome * 1400 / 10000

/-- 60(e): half the base contributions on self-employed earnings, and all the enhanced ones, each up to its maximum. -/
def selfDeduction (f : Facts) : Cents :=
  min f.selfBase f.amounts.selfBaseMaximum / 2 + min f.selfEnhanced f.amounts.selfEnhancedMaximum

/-- 118.7(c): the contributions on self-employed earnings, up to their maximum, less the 60(e) deduction. -/
def selfCreditBase (f : Facts) : Cents :=
  min (f.selfBase + f.selfEnhanced) (f.amounts.selfBaseMaximum + f.amounts.selfEnhancedMaximum) - selfDeduction f

/-- 118.7. -/
def contributionCredit (f : Facts) : Cents :=
  (min f.eiPremiums f.amounts.eiMaximum + min f.cppBase f.amounts.cppBaseMaximum + selfCreditBase f) * 1400 / 10000

/-- 60(e.1). -/
def enhancedDeduction (f : Facts) : Cents := min f.cppEnhanced f.amounts.cppEnhancedMaximum

def credits (f : Facts) : Cents := employmentCredit f + contributionCredit f

/-! ## Truths -/

/-- The employment credit is at most 14% of the indexed amount: $205.94 for 2025. -/
theorem employmentCredit_le (f : Facts) : employmentCredit f ≤ f.amounts.employmentAmount * 1400 / 10000 :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.min_le_left _ _))

/-- With no employment income, no employment credit. -/
theorem no_employment (f : Facts) (h : f.employmentIncome = 0) : employmentCredit f = 0 := by
  simp [employmentCredit, h]

private theorem half_add (b e mb me : Nat) (hb : b ≤ mb) (he : e ≤ me) :
    min (b + e) (mb + me) - (min b mb / 2 + min e me) = b - b / 2 := by
  rw [Nat.min_eq_left (Nat.add_le_add hb he), Nat.min_eq_left hb, Nat.min_eq_left he]; omega

/-- 60(e), 118.7(c): within the maximums, half the base contributions are deducted and the other half credited;
the enhanced ones are all deducted. -/
theorem self_split (f : Facts) (hb : f.selfBase ≤ f.amounts.selfBaseMaximum) (he : f.selfEnhanced ≤ f.amounts.selfEnhancedMaximum) :
    selfCreditBase f = f.selfBase - f.selfBase / 2 :=
  half_add _ _ _ _ hb he

/-- 60(e): never more than the contributions. -/
theorem selfDeduction_le (f : Facts) : selfDeduction f ≤ f.selfBase + f.selfEnhanced :=
  Nat.add_le_add (Nat.le_trans (Nat.div_le_self _ _) (Nat.min_le_left _ _)) (Nat.min_le_left _ _)

end Canteen.ITA.EmploymentCredits
