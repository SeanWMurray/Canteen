import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The GST credit's exclusions, notices, non-residents' income and bankruptcy, and the training credit's bankruptcy rule
(122.5(2), (6.1), (6.2), (7); 122.91(3))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-122.5-2-6.1-6.2-7-122.91-3.txt`):

**122.5(2)** For a specified month, a person is not an eligible individual, qualified relation or qualified dependant
if the person (a) died before the month; (b) is in prison for at least 90 days including the month's first day; (c) is
non-resident at the start of the month, unless cohabiting with a spouse or common-law partner deemed resident by 250(1)
and resident in Canada at some earlier time; (d) is described in 149(1)(a) or (b) (a diplomat or similar, or a family
member or servant); or (e) has a Children's Special Allowance payable for the month. **(6.1)** The individual must tell
the Minister, before the end of the month after it happens, of ceasing to be eligible, a qualified relation starting or
ending, or a qualified dependant ending other than by turning 19. **(6.2)** A non-resident's income is what it would be
if resident throughout the year. **(7)** In the year of a bankruptcy, income includes the income of the taxation year
that began on January 1 of that year. **122.91(3)** For the Canada training credit, the calendar year of a bankruptcy is
the taxation year, and its working income and income include those of the pre-bankruptcy taxation year.

Months are numbered consecutively; the person's status is given.
-/

namespace Canteen.ITA.GstCreditAdministration

open Canteen

/-- (2): the person's circumstances at the start of a specified month. -/
structure Status where
  diedBefore : Bool := false
  /-- Days of a prison term that includes the month's first day (0 if none). -/
  prisonDays : Nat := 0
  nonResident : Bool := false
  /-- Cohabiting with a spouse or common-law partner deemed resident by 250(1). -/
  spouseDeemedResident : Bool := false
  residentEarlier : Bool := false
  diplomat : Bool := false
  childrensSpecialAllowance : Bool := false
  deriving Repr, DecidableEq

def exclusions (s : Status) : List (Bool × String) :=
  [(s.diedBefore, "ITA 122.5(2)(a)"), (decide (90 ≤ s.prisonDays), "ITA 122.5(2)(b)"),
   (s.nonResident && !(s.spouseDeemedResident && s.residentEarlier), "ITA 122.5(2)(c)"),
   (s.diplomat, "ITA 122.5(2)(d)"), (s.childrensSpecialAllowance, "ITA 122.5(2)(e)")]

def excluded (s : Status) : Bool := (exclusions s).any Prod.fst

/-- (6.1): events to report. -/
inductive Event where
  | ceasesEligible | relationStarts | relationEnds | dependantEnds (turned19 : Bool)
  deriving Repr, DecidableEq

def mustNotify : Event → Bool
  | .dependantEnds t => !t
  | _ => true

/-- The last month in which the notice can be given (it must be given before that month ends). -/
def notifyBy (eventMonth : Nat) : Nat := eventMonth + 1

/-- (6.2): a non-resident's income is the income as if resident throughout the year. -/
def incomeForCredit (resident : Bool) (actualIncome incomeIfResident : Cents) : Cents :=
  if resident then actualIncome else incomeIfResident

/-- (7) and 122.91(3): income for the bankruptcy year includes the pre-bankruptcy taxation year. -/
def bankruptcyYearIncome (preBankruptcy postBankruptcy : Cents) : Cents := preBankruptcy + postBankruptcy

def explain (s : Status) : Finding :=
  ⟨!excluded s,
    (exclusions s).map (fun e => ⟨if e.1 then "This exclusion applies." else "This exclusion does not apply.", e.2⟩),
    ["the person's status at the start of the month"]⟩

/-! ## Truths -/

/-- A person with no exclusion facts is not excluded. -/
theorem default_ok : excluded {} = false := rfl

/-- A non-resident spouse of a deemed resident who once lived in Canada is not excluded for non-residence. -/
theorem diplomat_spouse : excluded { nonResident := true, spouseDeemedResident := true, residentEarlier := true } =
    false := rfl

/-- A dependant turning 19 needs no notice. -/
theorem nineteen_no_notice : mustNotify (.dependantEnds true) = false := rfl

/-- Bankruptcy-year income is never less than the post-bankruptcy part. -/
theorem bankruptcy_ge (a b : Cents) : b ≤ bankruptcyYearIncome a b := Nat.le_add_left _ _

/-- `explain` concludes eligible exactly when no exclusion applies. -/
theorem explain_sound (s : Status) : (explain s).conclusion = !excluded s := rfl

end Canteen.ITA.GstCreditAdministration
