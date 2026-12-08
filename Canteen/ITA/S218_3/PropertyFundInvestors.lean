import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Part XIII.2: non-resident investors in Canadian property mutual funds: 218.3

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-218.3.txt`):

**218.3(1)** A *Canadian property mutual fund investment* is a listed share of a mutual fund corporation or unit of a
mutual fund trust more than 50% of whose value is attributable to Canadian real property, Canadian resource property
or timber resource property. An *assessable distribution* is the part of an amount the fund pays or credits to a
*non-resident investor* (a non-resident person, or a partnership other than a Canadian partnership) that is not
otherwise taxed under Part I or XIII (nor a SIFT wind-up event). A *Canadian property mutual fund loss*, for a year the
investor files a Part XIII.2 return on time, is the lesser of its loss on disposing of the investment and the
assessable distributions on it since it last acquired it; the *unused* loss is the earlier years' losses not yet used
under (3) or (5).

**218.3(2)** On an assessable distribution, the investor is deemed to dispose of a nil-cost taxable Canadian property
for the distribution, pays 15% tax on the gain, and the payer withholds and remits 15%. **(3)** An investor filing on
time instead pays 15% of its year's (2) gains less its losses of the year and its unused loss; **(4)** amounts
withheld count toward that tax, and **(5)** any excess is refunded. **(6)** On a timely return, the Minister refunds
the lesser of the Part XIII.2 tax of the three preceding years not yet refunded and 15% of the excess of the year's
losses and unused loss over the year's assessable distributions; **(7)** oldest tax first. **(8)** A partnership's
year is its fiscal period, its filing-due date a corporation's. **(9)** A Canadian-resident member's reasonable share
of a partnership's Part XIII.2 tax is paid on account of its Part I tax for its year in which the partnership's year
ends, and not a tax of the partnership. **(10)** The Part I and XIII administrative rules apply.

Values, the parts otherwise taxed, losses and shares are given; 15% amounts are rounded down to the cent.
-/

namespace Canteen.ITA.PropertyFundInvestors

open Canteen

/-! ## Definitions, 218.3(1) -/

structure Investment where
  listed : Bool
  fairMarketValue : Cents
  /-- The part of its value attributable to Canadian real, resource or timber resource property. -/
  canadianPropertyValue : Cents
  deriving Repr, DecidableEq, Inhabited

/-- "Canadian property mutual fund investment": listed, and more than 50% Canadian property. -/
def Investment.qualifies (i : Investment) : Bool :=
  i.listed && decide (i.fairMarketValue < 2 * i.canadianPropertyValue)

/-- "assessable distribution": the part not otherwise taxed under Part I or XIII. -/
def assessable (paid otherwiseTaxed : Cents) : Cents := paid - otherwiseTaxed

/-- 15%, rounded down. -/
def fifteen (a : Cents) : Cents := a * 15 / 100

/-- "Canadian property mutual fund loss": the lesser of the loss and the assessable distributions since acquired. -/
def fundLoss (timelyReturn : Bool) (loss distributionsSinceAcquired : Cents) : Cents :=
  if timelyReturn then min loss distributionsSinceAcquired else 0

/-! ## The flat tax, 218.3(2) -/

/-- (2)(a), (b): a nil-cost disposition, so the gain is the distribution and the tax 15% of it. -/
def flatTax (distribution : Cents) : Cents := fifteen distribution

/-- (2)(c): what the payer withholds and remits. -/
def withheld (distribution : Cents) : Cents := fifteen distribution

/-! ## The elective return, 218.3(3) to (7) -/

structure Year where
  /-- The year's assessable distributions, the (2) gains. -/
  distributions : Cents
  /-- The year's Canadian property mutual fund losses. -/
  losses : Cents
  /-- The unused Canadian property mutual fund loss. -/
  unused : Cents
  /-- Part XIII.2 tax paid in the three preceding years, not yet refunded. -/
  priorTaxUnrefunded : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (3): 15% of the gains less the losses and unused loss. -/
def Year.electiveTax (y : Year) : Cents := fifteen (y.distributions - (y.losses + y.unused))

/-- (4), (5): what was withheld counts toward the (3) tax, and the excess is refunded. -/
def Year.refund (y : Year) (paid : Cents) : Cents := paid - y.electiveTax

/-- (6): the carryback refund. -/
def Year.carrybackRefund (y : Year) : Cents :=
  min y.priorTaxUnrefunded (fifteen (y.losses + y.unused - y.distributions))

/-- (7): refunds come out of the oldest tax first; given each year's unrefunded tax oldest first, what remains. -/
def applyRefund : List Cents → Cents → List Cents
  | [], _ => []
  | t :: ts, r => (t - r) :: applyRefund ts (r - t)

/-! ## Partnerships, 218.3(9) -/

/-- (9)(a): the resident member's reasonable share of the partnership's tax, credited against its Part I tax. -/
def memberCredit (partnershipTax shareNumerator shareDenominator : Nat) : Cents :=
  if shareDenominator = 0 then 0 else partnershipTax * shareNumerator / shareDenominator

theorem elective_le_flat (y : Year) : y.electiveTax ≤ flatTax y.distributions :=
  Nat.div_le_div_right (Nat.mul_le_mul_right 15 (Nat.sub_le _ _))

theorem carryback_le (y : Year) : y.carrybackRefund ≤ y.priorTaxUnrefunded := Nat.min_le_left _ _

theorem withheld_eq (d : Cents) : withheld d = flatTax d := rfl

theorem fundLoss_le (l d : Cents) : fundLoss true l d ≤ d := Nat.min_le_right _ _

def explain (y : Year) (paid : Cents) : Finding :=
  let c := formatCents
  ⟨decide (0 < y.refund paid),
    [⟨s!"Part XIII.2 tax on the elective return {c y.electiveTax}; refund of withholding {c (y.refund paid)}.",
      "ITA 218.3(3), (5)"⟩], []⟩

end Canteen.ITA.PropertyFundInvestors
