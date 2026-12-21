import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The Canada workers benefit: exempt income, parents on social assistance, shared dependants, bankruptcy, death, and
advance payments (122.7(1.1), (1.2), (10) to (12); 122.72)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-122.7-1.1-1.2-10-12-122.72.txt`):

**122.7(1.1)** An individual may compute working income for the individual and an eligible spouse as if the 81(1)(a) and
81(4) exemptions did not apply, and must then compute adjusted net income the same way. **(1.2)** A social assistance
payment for a child does not stop the individual being the child's parent, unless it is a Children's Special Allowance.
**(10)** A child who would be the eligible dependant of more than one individual is the dependant of the one they agree
on, or else of the one the Minister designates. **(11)** In the calendar year of a bankruptcy, that year is the taxation
year, and its working income and adjusted net income include those of the pre-bankruptcy year. **(12)** An individual
who dies after June 30 is treated as resident to the end of the year at the same place, of the age the individual would
have reached, still the cohabiting spouse of a survivor who has no new partner, and the legal representative's return is
the individual's.

**122.72(1)** An eligible individual who files the preceding year's return by November 1 is deemed to have paid, in each
specified month, 1/6 of the preceding year's 122.7(2) and (3) amounts; **(4)** the specified months are July, October
and the following January. **(2), (3)** If each payment would be under $33, they are paid together in the first month.
**(5)** None is paid if the individual died before July 1, began a prison term of 90 days or more on or before the
month's first day, or left Canada on or before that day; **(6)** these events must be reported by the end of the next
month. **(7)** If a spouse is ineligible under (5), the individual's advance is computed as if there were no spouse.

The preceding year's benefit (computed alone where (7) applies), the elections and the events are given.
-/

namespace Canteen.ITA.CwbAdvances

open Canteen

/-- (1.1): working income (or adjusted net income) with or without the 81(1)(a) and 81(4) exemptions. -/
def withExempt (taxable exempt : Cents) (elected : Bool) : Cents := if elected then taxable + exempt else taxable

/-- (1.2): whether an individual remains a parent despite assistance paid for the child. -/
def remainsParent (assistancePaid childrensSpecialAllowance : Bool) : Bool :=
  !(assistancePaid && childrensSpecialAllowance)

/-- (10): who claims a shared child. -/
def claimant (agreed : Option String) (designated : String) : String := agreed.getD designated

/-- (11): bankruptcy-year income. -/
def bankruptcyYearIncome (preBankruptcy postBankruptcy : Cents) : Cents := preBankruptcy + postBankruptcy

/-- (12): whether a deceased individual is treated as alive at year end (deaths after June). -/
def treatedAliveAtYearEnd (deathMonth : Nat) : Bool := decide (6 < deathMonth)

/-- 122.72(5): the individual's circumstances. -/
structure Facts where
  filedByNovember1 : Bool
  eligiblePriorYear : Bool
  /-- Month of death in the payment year (1 to 12), if any. -/
  deathMonth : Option Nat := none
  /-- Prison term of 90 days or more beginning on or before the first of July. -/
  jailedByJuly : Bool := false
  /-- Left Canada on or before the first of July. -/
  emigratedByJuly : Bool := false
  deriving Repr, DecidableEq

def Facts.entitled (f : Facts) : Bool :=
  f.filedByNovember1 && f.eligiblePriorYear && !f.jailedByJuly && !f.emigratedByJuly &&
    match f.deathMonth with
    | some m => decide (7 ≤ m)
    | none => true

/-- 122.72(1) to (4): the advances for July, October and January. -/
def advances (priorBenefit : Cents) (f : Facts) : List Cents :=
  if !f.entitled then [0, 0, 0]
  else if priorBenefit / 6 < 3300 then [3 * (priorBenefit / 6), 0, 0]
  else [priorBenefit / 6, priorBenefit / 6, priorBenefit / 6]

/-- 122.72(6): the last month (numbered consecutively) by which an event must be reported. -/
def reportBy (eventMonth : Nat) : Nat := eventMonth + 1

def explain (priorBenefit : Cents) (f : Facts) : Finding :=
  ⟨f.entitled,
    [⟨if f.filedByNovember1 then "The preceding year's return was filed by November 1." else "It was filed late.",
        "ITA 122.72(1)"⟩,
     ⟨if f.jailedByJuly || f.emigratedByJuly then "A prison term or emigration began by the first of the month."
        else "No prison term or emigration began by then.", "ITA 122.72(5)(b), (c)"⟩,
     ⟨s!"The advances are {(advances priorBenefit f).map formatCents}.", "ITA 122.72(1) to (4)"⟩],
    ["the preceding year's benefit and the individual's circumstances"]⟩

/-! ## Truths -/

/-- The advances total half the preceding year's benefit (rounded down by sixths), whether lumped or not. -/
theorem total_half (b : Cents) (f : Facts) (h : f.entitled = true) : (advances b f).sum = 3 * (b / 6) := by
  simp only [advances, h, Bool.not_true, Bool.false_eq_true, ite_false]
  have k1 : ∀ x : Nat, 3 * x + (0 + (0 + 0)) = 3 * x := by intro x; omega
  have k2 : ∀ x : Nat, x + (x + (x + 0)) = 3 * x := by intro x; omega
  split
  · simp only [List.sum_cons, List.sum_nil]; exact k1 _
  · simp only [List.sum_cons, List.sum_nil]; exact k2 _

/-- Someone who died in June gets nothing. -/
theorem june_death (f : Facts) (h : f.deathMonth = some 6) : f.entitled = false := by
  simp [Facts.entitled, h]

/-- Without the election, exempt income is ignored. -/
theorem no_election (t e : Cents) : withExempt t e false = t := rfl

/-- `explain` concludes entitled exactly when the individual is. -/
theorem explain_sound (b : Cents) (f : Facts) : (explain b f).conclusion = f.entitled := rfl

end Canteen.ITA.CwbAdvances
