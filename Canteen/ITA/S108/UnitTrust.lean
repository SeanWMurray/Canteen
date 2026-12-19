import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# When a trust is a unit trust (108(2), (2.1))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-108-2-2.1.txt`):

**108(2)** An inter vivos trust whose beneficiaries' interests are described by units is a *unit trust* if (a) units
redeemable on demand (or qualified by prescribed redemption conditions) are at least 95% of the value of all units
(ignoring votes); or (b) throughout the year it is resident in Canada and, in the periods when (a) is not met, (ii) its
only undertaking is investing in property other than real property, or holding and managing capital real property, or
both, (iii) at least 80% of its property is shares, convertible property, cash, debt, marketable securities, Canadian
real property, or Canadian resource royalties, (iv) at least 95% of its income (for the year, or for each period) comes
from those investments, (v) no more than 10% of its property is securities of any one issuer other than governments, and
(vi) if it qualifies only because of Canadian real property, its units are listed on a designated Canadian exchange in
the year or the next; or (c) it was a real-estate unit trust before 1994 whose property remains primarily qualified
investments or real property. **(2.1)** Income from interest rate hedges on debt to acquire such property counts as from
that property.

Percentages are in hundredths of a percent of value; the classification of property and income is given.
-/

namespace Canteen.ITA.UnitTrust

open Canteen

structure Facts where
  interVivos : Bool := true
  describedByUnits : Bool := true
  /-- Value of redeemable units, and of all units. -/
  redeemableValue : Cents
  allUnitsValue : Cents
  residentThroughout : Bool := true
  /-- Its only undertaking is investing, or holding capital real property, or both. -/
  investingOnly : Bool := true
  /-- Value of the listed investments, of Canadian real property among them, and of all property. -/
  qualifyingProperty : Cents := 0
  realProperty : Cents := 0
  allProperty : Cents := 0
  /-- Income from the listed investments (including (2.1) hedges), and all income. -/
  qualifyingIncome : Cents := 0
  allIncome : Cents := 0
  /-- The largest holding of one non-government issuer. -/
  largestIssuer : Cents := 0
  listed : Bool := false
  /-- 108(2)(c): a pre-1994 real estate unit trust still primarily in qualified investments or real property. -/
  grandfathered : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 108(2)(a). -/
def redeemable (f : Facts) : Bool := decide (f.allUnitsValue * 95 ≤ f.redeemableValue * 100)

/-- 108(2)(b)(iii) to (v), with or without Canadian real property counting. -/
def investmentTests (f : Facts) (withRealProperty : Bool) : Bool :=
  let q := if withRealProperty then f.qualifyingProperty else f.qualifyingProperty - f.realProperty
  decide (f.allProperty * 80 ≤ q * 100) && decide (f.allIncome * 95 ≤ f.qualifyingIncome * 100) &&
    decide (f.largestIssuer * 100 ≤ f.allProperty * 10)

/-- 108(2)(b). -/
def closedEnd (f : Facts) : Bool :=
  f.residentThroughout && f.investingOnly && investmentTests f true &&
    (investmentTests f false || f.listed)

/-- 108(2): a unit trust. -/
def unitTrust (f : Facts) : Bool :=
  f.interVivos && f.describedByUnits && (redeemable f || closedEnd f || f.grandfathered)

def explain (f : Facts) : Finding :=
  ⟨unitTrust f,
    [⟨s!"Redeemable units at least 95%: {redeemable f}.", "ITA 108(2)(a)"⟩,
      ⟨s!"Closed-end tests met: {closedEnd f}.", "ITA 108(2)(b), (2.1)"⟩,
      ⟨s!"Pre-1994 real estate trust: {f.grandfathered}.", "ITA 108(2)(c)"⟩],
    ["the units' terms and values", "the trust's property and income", "listing"]⟩

/-! ## Truths -/

/-- A testamentary trust is never a unit trust. -/
theorem testamentary (f : Facts) (h : f.interVivos = false) : unitTrust f = false := by simp [unitTrust, h]

/-- An open-end trust with only redeemable units is one. -/
theorem open_end (f : Facts) (hi : f.interVivos = true) (hu : f.describedByUnits = true)
    (h : f.redeemableValue = f.allUnitsValue) : unitTrust f = true := by
  have key : ∀ x : Nat, x * 95 ≤ x * 100 := fun x => Nat.mul_le_mul_left x (by decide)
  have : redeemable f = true := by simp [redeemable, h]; exact key _
  simp [unitTrust, hi, hu, this]

/-- A closed-end trust not resident throughout the year relies on redemption or grandfathering. -/
theorem non_resident (f : Facts) (h : f.residentThroughout = false) : closedEnd f = false := by simp [closedEnd, h]

/-- `explain` concludes exactly as `unitTrust`. -/
theorem explain_sound (f : Facts) : (explain f).conclusion = unitTrust f := rfl

end Canteen.ITA.UnitTrust
