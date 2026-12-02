import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 13(7.1), (7.2) and paragraph 12(1)(t): assistance and investment tax credits reduce capital cost

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-13-7.1-7.2-12-1-t.txt`):

**13(7.1)** Where section 80 reduced the capital cost of a depreciable property, an investment tax credit was deducted
under 127(5) or (6) (or 127.44 to 127.491) in respect of it, or government assistance (a grant, subsidy, forgivable loan,
deduction from tax, investment allowance or other form, other than 37(1)(d), 65, 12(1)(u), 56(1)(s) and 12(11)
excluded loan amounts) was received or receivable for it, its capital cost at a particular time is (c) its capital cost
otherwise, plus (d) assistance repaid under an obligation before then; less (e) if it was acquired in a year ending
before then, the credits deducted for years ending before then, (f) the assistance received or receivable before then,
and (g) section 80 reductions. **(7.2)** A partner's or beneficiary's assistance reasonably in respect of the
partnership's or trust's depreciable property is assistance to the partnership or trust.

**12(1)(t)** A credit deducted under 127(5) or (6) for a preceding year in respect of property acquired or an expenditure
made in a preceding year is income, to the extent it did not reduce a capital cost (13(7.1)(e)), an SR&ED pool (37(1)(e)),
an adjusted cost base (53(2)(c)(vi) to (vi.5), (h)(ii)), the undepreciated capital cost (its I) or the exploration pool
(66.1(6) L), and was not included before.

So an investment tax credit on a depreciable property reduces its capital cost only from the year after it is claimed;
if the property is gone by then, the credit is income instead. The amounts are given.
-/

namespace Canteen.ITA.GovernmentAssistance

structure Property where
  /-- (c): the capital cost otherwise (without 13(7.1), (7.4) and section 80). -/
  capitalCost : Cents
  /-- (f): assistance received or receivable before the time; (d) the part repaid under an obligation. -/
  assistance : Cents := 0
  repaid : Cents := 0
  /-- (e): investment tax credits deducted for years ending before the time (counted only if the property was acquired
  in a year ending before it). -/
  creditsDeducted : Cents := 0
  acquiredInEarlierYear : Bool := true
  /-- (g): section 80 reductions. -/
  section80 : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 13(7.1): the deemed capital cost. -/
def Property.cost (p : Property) : Cents :=
  (p.capitalCost + p.repaid) - ((if p.acquiredInEarlierYear then p.creditsDeducted else 0) + p.assistance + p.section80)

/-- 13(7.2): a partner's (or beneficiary's) share of assistance to the partnership's property, as reasonable. -/
def partnershipShare (assistance memberShare allShares : Cents) : Cents :=
  if allShares = 0 then 0 else assistance * memberShare / allShares

/-- 12(1)(t): a credit deducted for an earlier year, less what reduced a cost, pool or balance, and less what was
already included. -/
def creditInclusion (creditDeducted reducedElsewhere includedBefore : Cents) : Cents :=
  creditDeducted - (reducedElsewhere + includedBefore)

def explain (p : Property) : Finding :=
  let c := formatCents
  ⟨p.cost < p.capitalCost, [
    ⟨s!"Capital cost {c p.capitalCost}, plus {c p.repaid} repaid, less assistance {c p.assistance}" ++
      (if p.acquiredInEarlierYear then s!", credits {c p.creditsDeducted}" else " (credits wait until next year)") ++
      s!" and section 80 {c p.section80}: {c p.cost}.", "ITA 13(7.1)"⟩], []⟩

/-! ## Truths -/

/-- Assistance never increases capital cost beyond the cost plus repayments. -/
theorem cost_le (p : Property) : p.cost ≤ p.capitalCost + p.repaid := Nat.sub_le _ _

/-- 13(7.1)(e): in the year of acquisition, the credit does not yet reduce the cost. -/
theorem credit_waits (p : Property) (h : p.acquiredInEarlierYear = false) :
    p.cost = (p.capitalCost + p.repaid) - (p.assistance + p.section80) := by
  simp [Property.cost, h]

/-- (d): repaying all the assistance restores the cost (with no credits or section 80). -/
theorem repaid_restores (p : Property) (h : p.repaid = p.assistance) (hc : p.creditsDeducted = 0) (h80 : p.section80 = 0) :
    p.cost = p.capitalCost := by
  simp [Property.cost, h, hc, h80]

/-- 12(1)(t): a credit that fully reduced a cost is never income. -/
theorem no_double (d i : Cents) : creditInclusion d d i = 0 := by
  unfold creditInclusion; exact Nat.sub_eq_zero_of_le (Nat.le_add_right _ _)

end Canteen.ITA.GovernmentAssistance
