import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Tax shelters: the definition, identification numbers, promoters' duties, investors' claims and penalties: 237.1

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-237.1.txt`):

**237.1(1)** A *gifting arrangement* is one under which, on the representations made, a participant would (a) give
property acquired under it to a qualified donee (or as a 127(4.1) political contribution), or (b) incur a 143.2(6.1)
limited-recourse debt relating to such a gift. A *tax shelter* is (a) every (b) gifting arrangement, and (b) every (a)
gifting arrangement, and every property (other than a flow-through share or prescribed property), for which, on the
representations, at the end of some taxation year ending within four years of entering into it or acquiring it, the
amounts represented as deductible (or losses for a partnership interest) and other amounts represented as deemed paid
on account of tax or deductible, for that and earlier years, would equal or exceed its cost then (ignoring 143.2) less
the prescribed benefits expected by the person or non-arm's length persons. A *promoter* sells, issues or promotes it,
acts as agent or adviser for that, or accepts consideration for it, in the course of a business.

**(2), (3)** A promoter applies for an identification number, issued on an undertaking to keep books in Canada. **(4)**
It may be sold, issued or paid for only after the number is issued and in the calendar year designated for it. **(5)**
Promoters give investors the number, show it on statements of earnings, and print the prescribed English or French
legend (both if neither language is used). **(6)** No amount is deducted or claimed without the prescribed form with the
number; **(6.1)** nor while a 237.1(7.4) or 162(9) penalty or interest is unpaid (or refunded or applied); **(6.2)**
reassessments to give effect to it are allowed. **(7) to (7.3)** Promoters file information returns of investors and
amounts by the end of February of the next year (or within 30 days of discontinuing, if earlier) and give investors two
copies. **(7.4)** False information in an application, or selling before the number is issued: the greater of $500 and
25% of the greater of the consideration received before the correction or issuance and, for a gifting arrangement, the
value represented as donatable. **(7.5)** Failing to comply with a demand to file, or to report investors and amounts:
25% of the greater of the unreported consideration and the represented donation values. **(8)** Audit powers apply.

The representations, costs, benefits, dates (as day numbers) and amounts are given.
-/

namespace Canteen.ITA.TaxShelters

open Canteen

/-! ## The definition, 237.1(1) -/

inductive Offering where
  /-- "gifting arrangement" (a): a gift of property acquired under the arrangement. -/
  | giftOfProperty
  /-- "gifting arrangement" (b): a limited-recourse debt relating to a gift. -/
  | limitedRecourseGift
  /-- A property (including a right to income), and whether a flow-through share or prescribed property. -/
  | property (flowThroughOrPrescribed : Bool)
  /-- Neither. -/
  | other
  deriving Repr, DecidableEq, Inhabited

/-- For a taxation year ending within four years: the deductions or losses, and the other amounts (deemed paid on
account of tax, or deductible), represented for that year, and the cost at its end. -/
structure YearRep where
  deductions : Cents := 0
  otherAmounts : Cents := 0
  costAtEnd : Cents
  deriving Repr, DecidableEq, Inhabited

/-- The representation test for each year, with the represented amounts cumulative: (i) ≥ (ii). -/
def testYears (benefits : Cents) : Cents → List YearRep → Bool
  | _, [] => false
  | acc, y :: ys =>
    let total := acc + y.deductions + y.otherAmounts
    decide (y.costAtEnd - benefits ≤ total) || testYears benefits total ys

/-- "tax shelter". Only the years ending within four years are to be given. -/
def taxShelter (o : Offering) (years : List YearRep) (prescribedBenefits : Cents) : Bool :=
  match o with
  | .limitedRecourseGift => true
  | .giftOfProperty => testYears prescribedBenefits 0 years
  | .property fp => !fp && testYears prescribedBenefits 0 years
  | .other => false

/-- "promoter". -/
def promoter (inCourseOfBusiness sellsOrPromotes agentOrAdviser acceptsConsideration : Bool) : Bool :=
  inCourseOfBusiness && (sellsOrPromotes || agentOrAdviser || acceptsConsideration)

/-! ## Identification numbers, 237.1(2) to (5) -/

/-- (4): a sale, issuance or acceptance of consideration in a calendar year is permitted. -/
def salePermitted (numberIssued : Bool) (designatedYear year : Nat) : Bool := numberIssued && designatedYear == year

inductive Legend where
  | english | french
  deriving Repr, DecidableEq, Inhabited

/-- (5)(c): the legends to print, by the statement's languages. -/
def legends (english french : Bool) : List Legend :=
  match english, french with
  | false, false => [.english, .french]
  | e, f => (if e then [Legend.english] else []) ++ (if f then [Legend.french] else [])

/-! ## Investors' claims, 237.1(6), (6.1) -/

/-- (6), (6.1): the amount an investor may deduct or claim. -/
def claimable (formFiledWithNumber penaltyOutstanding : Bool) (claim : Cents) : Cents :=
  if formFiledWithNumber && !penaltyOutstanding then claim else 0

/-! ## Information returns, 237.1(7) to (7.3) -/

/-- (7.1), (7.2): the day the information return for a year is due: the end of February of the next year, or 30 days
after discontinuing, if earlier. -/
def returnDue (endOfFebruaryNext : Nat) (discontinued : Option Nat) : Nat :=
  match discontinued with
  | some d => min endOfFebruaryNext (d + 30)
  | none => endOfFebruaryNext

/-! ## Penalties, 237.1(7.4), (7.5) -/

/-- (7.4): false information in the application, or selling before the number is issued. -/
def earlySalePenalty (considerationBefore representedDonationValues : Cents) : Cents :=
  max 500_00 (max considerationBefore representedDonationValues / 4)

/-- (7.5): failing to comply with a demand to file, or to report investors and amounts. -/
def unreportedPenalty (unreportedConsideration representedDonationValues : Cents) : Cents :=
  max unreportedConsideration representedDonationValues / 4

theorem limitedRecourse_always (ys : List YearRep) (b : Cents) : taxShelter .limitedRecourseGift ys b = true := rfl

theorem flowThrough_never (ys : List YearRep) (b : Cents) : taxShelter (.property true) ys b = false := by
  simp [taxShelter]

theorem penalty_floor (c v : Cents) : 500_00 ≤ earlySalePenalty c v := Nat.le_max_left _ _

theorem due_le (f : Nat) (d : Option Nat) : returnDue f d ≤ f := by
  unfold returnDue; split
  · exact Nat.min_le_left _ _
  · exact Nat.le_refl _

def explain (o : Offering) (years : List YearRep) (benefits : Cents) : Finding :=
  ⟨taxShelter o years benefits,
    [⟨if taxShelter o years benefits then "The offering is a tax shelter." else "The offering is not a tax shelter.",
      "ITA 237.1(1)"⟩], []⟩

end Canteen.ITA.TaxShelters
