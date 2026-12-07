import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 52 and 69(14): cost of property included in income, dividends in kind, shares for a branch's property, shares
# of a corporation that becomes resident, and corporations formed in a series: 52(1), (2), (7), (8), 69(14)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-52-1-2-7-8-69-14.txt`):

**52(1)** The cost of a property acquired after 1971 is increased by an amount in respect of its value that was included
(other than under section 7) in the taxpayer's income (or a non-resident's taxable income, or a Part XIII amount), if not
already added, unless it is an annuity contract, a right to enforce a trust payment, property under 52(2) or (3), or
property distributed by a trust for a capital interest. **(2)** Property received as a dividend in kind (not a stock
dividend) is acquired by the shareholder at its fair market value, and disposed of by the corporation for that value.
**(7)** A corporation transferring property in a 219(1)(l) transaction takes the shares received at the lesser of their
cost otherwise and the increase in the class's paid-up capital. **(8)** When a corporation becomes resident in Canada, a
non-resident shareholder's shares (other than taxable Canadian property) cost their fair market value.

**69(14)** For 69(11), a taxpayer formed during a series is deemed to have existed just before it began, affiliated then
with everyone it is affiliated with when formed (other than through 251(5)(b) rights).

Values and the facts are given.
-/

namespace Canteen.ITA.CostRules

open Canteen

/-! ## Amounts included in income, 52(1) -/

inductive Kind where
  | ordinary | annuityContract | trustRight | dividendInKindOrStock | trustDistribution
  deriving Repr, DecidableEq, Inhabited

/-- (1): the cost, with the included amount added (unless already added, or under section 7, or an excluded kind). -/
def costWithInclusion (cost included : Cents) (alreadyAdded underSection7 : Bool) (k : Kind) : Cents :=
  if !alreadyAdded && !underSection7 && k == .ordinary then cost + included else cost

/-! ## Dividends in kind, 52(2) -/

/-- (2): the shareholder's cost and the corporation's proceeds: both the value (not for a stock dividend). -/
def inKind (value : Cents) (stockDividend : Bool) : Option (Cents × Cents) :=
  if stockDividend then none else some (value, value)

/-- The corporation's gain on paying the dividend in kind. -/
def corporationGain (value cost : Cents) : Cents := value - cost

/-! ## Shares for a branch's property, 52(7) -/

/-- (7): the cost of the shares: the lesser of their cost otherwise and the paid-up capital increase. -/
def branchShareCost (costOtherwise pucIncrease : Cents) : Cents := min costOtherwise pucIncrease

/-! ## A corporation becoming resident, 52(8) -/

/-- (8): a non-resident shareholder's cost of its shares (other than taxable Canadian property). -/
def immigrationCost (cost value : Cents) (shareholderNonResident tcp : Bool) : Cents :=
  if shareholderNonResident && !tcp then value else cost

/-! ## Corporations formed in a series, 69(14) -/

/-- (14): affiliated, before the series began, with a person it is affiliated with when formed (other than through
251(5)(b) rights). -/
def affiliatedBeforeSeries (formedInSeries affiliatedWhenFormed onlyThroughRights : Bool) (otherwise : Bool) : Bool :=
  otherwise || (formedInSeries && affiliatedWhenFormed && !onlyThroughRights)

theorem stock_dividend (v : Cents) : inKind v true = none := rfl

theorem branch_le (c p : Cents) : branchShareCost c p ≤ p := Nat.min_le_right _ _

theorem section7_excluded (c i : Cents) (a : Bool) (k : Kind) : costWithInclusion c i a true k = c := by
  simp [costWithInclusion]

def explain (value cost : Cents) : Finding :=
  ⟨decide (0 < corporationGain value cost),
    [⟨s!"Dividend in kind: shareholder's cost and corporation's proceeds {formatCents value}; the corporation's gain {formatCents (corporationGain value cost)}.",
      "ITA 52(2)"⟩], []⟩

end Canteen.ITA.CostRules
