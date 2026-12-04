import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 13, the rest: deemed acquisitions, fixed-place franchises, misclassified property, fiscal periods, and the
class 14.1 transition

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-13-acquisitions-14.1-transition.txt`):

**13(3), (8), (9)** For an individual's business with an off-calendar fiscal period, recapture and terminal loss are
computed by fiscal period and against the business's income; but not for property disposed of after the business
ceased (and not used otherwise). For a non-resident, the purposes are the Canadian business. **(4.2), (4.3)** Where a
franchise, concession or licence for a limited period, wholly for a business at a fixed place, is disposed of or
terminated under a written agreement, and the transferee acquires it (or a similar property for the same place), they
may jointly elect: the transferee owns the former property while it owns it or a similar one, inherits its remaining
life, and amounts that would be class 14.1 cost or proceeds are instead its cost and the transferor's proceeds.
**(6)** Property wrongly added to another class may, at the Minister's direction, be treated as belonging to that class
until the year, then transferred back. **(7.3)** Corporations controlled by the same executor or trustee are not related
for (7)(e) if the estates were created by unrelated individuals and arose on death.

**(7.5)** A payment to a government for the costs of a prescribed property (a public road, say) is deemed the capital
cost of that property, acquired at the later of payment and the costs being incurred; a capital cost of building or
using prescribed property otherwise outside the classes is likewise; intangible property so acquired takes the share
A × B / C (A the lesser of the payment and C, B its value, C the value of all intangibles); and the property is acquired
for the payment's purpose and owned while the taxpayer benefits. **(7.6)** A capital expenditure that would be class 59
or 60 is a property of that class. **(25)** A taxpayer formed in the 12 months before a loss restriction event is deemed
to have existed, and been affiliated with its later affiliates, through the period. **(33)** Cost attributable to
property transferred is at most that property's value.

**(7.41), (7.42)** Assistance repaid after 2016 for an eligible capital expenditure adds to class 14.1 as if repaid
before 2017, deductible only from the year of repayment. **(40)** Class 14.1 property acquired in a series with a
non-arm's length disposition to which (39) applied carries deemed allowances: the lesser of the (39) deemed capital
cost and a quarter of its own capital cost. **(41)** Pre-2017 meanings apply. **(42)** Former eligible capital property's
capital cost is increased, outside the capital cost allowance rules, by 4/3 of what disposing of it before 2017 would
have added to cumulative eligible capital; 14(12)'s deemed ownership continues; duties and assistance before 2017 are
ignored. **(43)** A seller of eligible capital property at arm's length before March 22, 2016 receiving a contingent
amount in 2017 to 2023 may elect to include it as business income (to the extent it would have been in 2016) instead of a
taxable capital gain, still counting for the capital dividend account.

Amounts, values and facts are given. Fractions round down to the cent.
-/

namespace Canteen.ITA.CcaAcquisitions

open Canteen

/-! ## (3), (8), (9) -/

/-- (3), (8): whether recapture and terminal loss are computed by fiscal period. -/
def byFiscalPeriod (individual offCalendar disposedAfterCeasing : Bool) : Bool :=
  individual && offCalendar && !disposedAfterCeasing

/-! ## (4.2), (4.3) -/

structure Franchise where
  /-- (4.2)(a): a franchise, concession or licence for a limited period, wholly for a business at a fixed place. -/
  fixedPlace : Bool
  writtenAgreement : Bool
  /-- (b): the transferee acquired it, or a similar property for the same place. -/
  acquired : Bool
  jointElection : Bool
  /-- The life remaining when the transferor acquired it, in days. -/
  transferorRemainingLife : Nat
  /-- Amounts that would otherwise be class 14.1 cost to the transferee or proceeds to the transferor. -/
  goodwillAmount : Cents
  deriving Repr

def Franchise.applies (f : Franchise) : Bool := f.fixedPlace && f.writtenAgreement && f.acquired && f.jointElection

/-- (4.3)(c): the remaining life the transferee uses. -/
def Franchise.remainingLife (f : Franchise) (ownRemaining : Nat) : Nat :=
  if f.applies then f.transferorRemainingLife else ownRemaining

/-- (4.3)(d): the amount moved from class 14.1 to the former property's cost and proceeds. -/
def Franchise.toFormerProperty (f : Franchise) : Cents := if f.applies then f.goodwillAmount else 0
def Franchise.toClass14_1 (f : Franchise) : Cents := f.goodwillAmount - f.toFormerProperty

/-! ## (6), (7.3) -/

/-- (6): the class property belongs to before the year the Minister directs, and from then. -/
def classBefore (particular other : Nat) (directed : Bool) : Nat := if directed then particular else other

/-- (7.3): corporations controlled by the same executor or trustee are related unless the estates were created by
unrelated individuals and arose on death. -/
def relatedThroughEstate (sameController createdByUnrelated aroseOnDeath : Bool) : Bool :=
  sameController && !(createdByUnrelated && aroseOnDeath)

/-! ## (7.5), (7.6), (33) -/

/-- (7.5)(a): a government payment's capital cost and acquisition time (days). -/
def paymentCost (payment forCosts : Cents) : Cents := min payment forCosts
def acquisitionDay (paidDay incurredDay : Nat) : Nat := max paidDay incurredDay

/-- (7.5)(c): the intangible's share: A × B / C. -/
def intangibleShare (payment intangibleValue allIntangibles : Cents) : Cents :=
  if allIntangibles = 0 then 0 else min payment allIntangibles * intangibleValue / allIntangibles

/-- (7.5)(d)(ii): owned while the taxpayer benefits. -/
def owned (benefits : Bool) : Bool := benefits

/-- (7.6): a capital expenditure that would be class 59 or 60. -/
def deemedProperty (expenditure : Cents) (class59or60 : Bool) : Option (Nat × Cents) :=
  if class59or60 then some (59, expenditure) else none

/-- (33): cost attributable to transferred property, capped at its value. -/
def transferCost (attributed transferredValue : Cents) : Cents := min attributed transferredValue

/-! ## (25) -/

/-- (25): a taxpayer formed in the 12 months is treated as existing (and affiliated) from before them. -/
def existedThroughout (formedInPeriod existedBefore : Bool) : Bool := formedInPeriod || existedBefore

/-! ## (7.41), (7.42), (40) to (43) -/

/-- (7.41): repaid assistance, through cumulative eligible capital (3/4) and (38) (4/3), added to class 14.1. -/
def repaidToClass (repaid : Cents) : Cents := 4 * (3 * repaid / 4) / 3

/-- (7.42): deductible only from the year of repayment. -/
def deductibleIn (year repaidYear : Nat) : Bool := decide (year ≥ repaidYear)

/-- (40): deemed allowances on reacquired class 14.1 property. -/
def deemedAllowed (seriesWithNal rule39Applied : Bool) (deemed39Cost capitalCost : Cents) : Cents :=
  if seriesWithNal && rule39Applied then min deemed39Cost (capitalCost / 4) else 0

/-- (42)(a): capital cost outside the capital cost allowance rules. -/
def costForGains (capitalCost increaseInA : Cents) : Cents := capitalCost + 4 * increaseInA / 3

/-- (43): the elected contingent amount. -/
structure Contingent where
  /-- The taxable capital gain the amount would otherwise be. -/
  taxableGain : Cents
  /-- What would have been business income had it been receivable on December 31, 2016. -/
  wouldHaveBeenIncome : Cents
  /-- (b) arm's length; (c) before March 22, 2016; (d) receivable 2017 to 2023 on an uncertain condition met after 2016. -/
  conditions : Bool
  elected : Bool
  deriving Repr

def Contingent.businessIncome (c : Contingent) : Cents :=
  if c.conditions && c.elected then min c.taxableGain c.wouldHaveBeenIncome else 0
def Contingent.capitalGain (c : Contingent) : Cents := c.taxableGain - c.businessIncome
/-- Still a taxable capital gain for the capital dividend account. -/
def Contingent.forCda (c : Contingent) : Cents := c.taxableGain

/-! ## Results -/

private theorem addSub (a x : Nat) (h : x ≤ a) : x + (a - x) = a := by omega

theorem franchise_split (f : Franchise) : f.toFormerProperty + f.toClass14_1 = f.goodwillAmount := by
  unfold Franchise.toClass14_1
  apply addSub
  unfold Franchise.toFormerProperty
  split
  · exact Nat.le_refl _
  · exact Nat.zero_le _

theorem no_election_life (f : Franchise) (h : f.jointElection = false) (n : Nat) : f.remainingLife n = n := by
  simp [Franchise.remainingLife, Franchise.applies, h]

theorem intangible_le (p v a : Cents) (h : v ≤ a) : intangibleShare p v a ≤ p := by
  unfold intangibleShare
  split
  · exact Nat.zero_le _
  · rename_i ha
    exact Nat.le_trans (Nat.div_le_of_le_mul (by
      rw [Nat.mul_comm a]
      exact Nat.mul_le_mul_left _ h)) (Nat.min_le_left _ _)

theorem transferCost_le (x v : Cents) : transferCost x v ≤ v := Nat.min_le_right _ _

private theorem quarters (r : Nat) : 4 * (3 * r / 4) / 3 ≤ r := by omega

theorem repaid_le (r : Cents) : repaidToClass r ≤ r := quarters r

theorem deemed_le_quarter (s r : Bool) (d c : Cents) : deemedAllowed s r d c ≤ c / 4 := by
  unfold deemedAllowed
  split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

theorem contingent_split (c : Contingent) : c.businessIncome + c.capitalGain = c.taxableGain := by
  unfold Contingent.capitalGain
  apply addSub
  unfold Contingent.businessIncome
  split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

theorem estate_unrelated (s : Bool) : relatedThroughEstate s true true = false := by
  simp [relatedThroughEstate]

def explain (c : Contingent) : Finding :=
  ⟨c.businessIncome > 0,
    [⟨if c.conditions then "An arm's length pre-March 22, 2016 sale with a contingent amount receivable in 2017 to 2023."
      else "The conditions are not met.", "ITA 13(43)(a)-(f)"⟩,
     ⟨if c.elected then "Elected." else "Not elected.", "ITA 13(43)(g)"⟩,
     ⟨s!"Business income {c.businessIncome}; taxable capital gain {c.capitalGain}.", "ITA 13(43)"⟩], []⟩

end Canteen.ITA.CcaAcquisitions
