import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The climate action incentive (Canada Carbon Rebate) for individuals (122.8)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-122.8.txt`):

**122.8(1)** An *eligible individual* is one 19 or older before the specified month, or who has been a parent living
with their child or married or in a common-law partnership; a *qualified relation* is their cohabiting spouse or
common-law partner; a *qualified dependant* is a child or dependant under 19, living with them, who is neither an
eligible individual nor anyone's qualified relation. **(2)** No one who died before the month, has been in prison for
90 days including its first day, is non-resident (other than the spouse of a deemed resident who was once resident),
is exempt under 149(1)(a) or (b), or for whom a children's special allowance is payable, counts. **(3)** One resides
only at one's principal residence. **(4)** An eligible individual who files a return is deemed to have paid in each
specified month (A + B + C × D) × E: A the amount the Minister of Finance specifies for an individual in the province of
residence; B the amount for a qualified relation, or, for a single parent, for the first qualified dependant; C the
amount for each other qualified dependant, D their number; E 1.2 for one living outside a census metropolitan area in
a province that has one, otherwise 1. **(4.1)** A shared-custody parent receives half the sum of that amount and the
amount computed without the shared-custody dependants. **(4.2)** The months are April, July and October of the next year
and January of the year after. **(5)** An amount the Minister does not specify is nil. **(6)** The payment is a rebate
of the federal fuel charge. **(7)** Of two spouses both eligible, only the one the Minister designates is. **(8)** A
dependant of several individuals belongs to the one they agree on, failing which to those who are child benefit
eligible individuals for them, failing which to the one the Minister designates. **(8.1)** Changes must be reported by
the end of the next month. **(9)** A bankrupt's taxation year is read as the calendar year.

The amounts the Minister of Finance specifies, residence, and family status at the start of each month are given.
-/

namespace Canteen.ITA.ClimateActionIncentive

open Canteen

/-- The amounts specified for a province for a month, (5): nil if not specified. -/
structure Specified where
  individual : Cents := 0
  relation : Cents := 0
  dependant : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- The facts at the beginning of a specified month. -/
structure Facts where
  eligible : Bool := true
  filed : Bool := true
  relation : Bool := false
  dependants : Nat := 0
  /-- The province has a census metropolitan area and the individual lives outside every one. -/
  rural : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (4): (A + B + C × D) × E, in cents (E as 12/10). -/
def payment (s : Specified) (f : Facts) : Cents :=
  if !(f.eligible && f.filed) then 0 else
  let singleParent := !f.relation && f.dependants > 0
  let B := if f.relation || singleParent then s.relation else 0
  let D := f.dependants - (if singleParent then 1 else 0)
  let base := s.individual + B + s.dependant * D
  if f.rural then base * 12 / 10 else base

/-- The facts without `n` shared-custody dependants. -/
def without (f : Facts) (n : Nat) : Facts := { f with dependants := f.dependants - n }

/-- (4.1): a shared-custody parent of `n` of the dependants. -/
def sharedPayment (s : Specified) (f : Facts) (n : Nat) : Cents := (payment s f + payment s (without f n)) / 2

/-- (4.2): the months specified for a taxation year, as (year, month). -/
def months (taxYear : Nat) : List (Nat × Nat) :=
  [(taxYear + 1, 4), (taxYear + 1, 7), (taxYear + 1, 10), (taxYear + 2, 1)]

/-- (2): who is excluded in a month. -/
structure Status where
  diedBefore : Bool := false
  imprisoned90 : Bool := false
  nonResident : Bool := false
  /-- The non-resident spouse of a deemed resident who was once resident. -/
  deemedResidentSpouse : Bool := false
  exempt149 : Bool := false
  specialAllowance : Bool := false
  deriving Repr, DecidableEq, Inhabited

def excluded (s : Status) : Bool :=
  s.diedBefore || s.imprisoned90 || (s.nonResident && !s.deemedResidentSpouse) || s.exempt149 || s.specialAllowance

def explain (s : Specified) (f : Facts) : Finding :=
  let c := formatCents
  ⟨payment s f > 0,
    [⟨if f.eligible && f.filed then "An eligible individual who filed a return."
        else "No payment: not eligible or no return.", "ITA 122.8(1), (2), (4)"⟩,
     ⟨s!"The payment for the month is {c (payment s f)}{if f.rural then ", with the 20% rural supplement" else ""}.",
      "ITA 122.8(4), (5)"⟩],
    ["the amounts the Minister of Finance specifies", "residence", "family status at the start of the month"]⟩

/-! ## Truths -/

/-- The rural supplement never reduces the payment. -/
theorem rural_ge (s : Specified) (f : Facts) :
    payment s { f with rural := false } ≤ payment s { f with rural := true } := by
  unfold payment
  split
  · exact Nat.le_refl _
  · simp only [ite_true, Bool.false_eq_true, ite_false]
    have key : ∀ x : Nat, x ≤ x * 12 / 10 := by intro x; omega
    exact key _

/-- No return, no payment. -/
theorem no_return (s : Specified) (f : Facts) (h : f.filed = false) : payment s f = 0 := by
  simp [payment, h]

/-- Without shared custody, the shared formula gives the ordinary payment. -/
theorem shared_none (s : Specified) (f : Facts) : sharedPayment s f 0 = payment s f := by
  have key : ∀ x : Nat, (x + x) / 2 = x := by intro x; omega
  simp [sharedPayment, without]; exact key _

/-- There are four payments for each taxation year. -/
theorem four_months (y : Nat) : (months y).length = 4 := rfl

/-- `explain` concludes a payment exactly when there is one. -/
theorem explain_sound (s : Specified) (f : Facts) : (explain s f).conclusion = decide (payment s f > 0) := rfl

end Canteen.ITA.ClimateActionIncentive
