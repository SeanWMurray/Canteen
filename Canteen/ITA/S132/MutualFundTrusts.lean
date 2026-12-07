import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Mutual fund trusts: the status, the capital gains refund, allocations to redeeming unitholders and TCP gains
# distributions: 132

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-132.txt`):

**132(6)** A *mutual fund trust* is a Canadian-resident unit trust whose only undertaking is investing in property (other
than real property) or holding and managing real property that is capital property, meeting the prescribed conditions;
**(6.1)** one becoming so within 91 days after its first year may elect to be one from the start; **(6.2)** one that stops
qualifying in a calendar year (for redeemability, the prescribed conditions or ceasing to exist) is one for the whole
year; **(7)** it ceases to be one once maintained primarily for non-residents, unless all or substantially all its
property is not taxable Canadian property, or it has issued no units to non-residents since February 20, 1990.

**132(4) "refundable capital gains tax on hand"** The total, for its mutual fund trust years, of the least of the highest
individual percentage of its taxable income, of its taxed capital gains, and its Part I tax; less earlier refunds.
**132(1)** Its *capital gains refund* (if it files within three years) is the lesser of 16.5% of its *capital gains
redemptions* (plus a reasonable adjustment) and that account. **"capital gains redemptions"** A/B × (C + D) − E: the
year's redemption proceeds over the units' value plus those proceeds, times 100/16.5 of the account plus its unrealized
gains ((K + L) − (M + N)), less twice the 104(21) gains designated to redeemed units. **(2.1)** Interest runs from 30
days after the later of 90 days after the year and its filing.

**132(5.3)** For an amount allocated to a redeeming unitholder outside its proceeds, the trust deducts no income part,
and of the taxable capital gains part, none beyond half the unitholder's gain (proceeds plus the allocation less its
cost). **(5.31)** For exchange-traded units in continuous distribution, it instead deducts no more than D × B/(C + B):
its net taxable capital gains times redemptions (up to the greater of its net asset value at the start and end) over
net asset value at the end plus those redemptions (pro rated for mixed funds). **(5.1), (5.2)** Where more than 5% of
its 104(21) designations go to non-residents, each beneficiary's pro rata portion of its TCP gains balance (up to twice
the designation) is a TCP gains distribution, and for non-residents half of it is taxed under Part XIII instead.

Amounts and the facts are given; the highest individual percentage is in basis points (3300).
-/

namespace Canteen.ITA.MutualFundTrusts

open Canteen

/-! ## Status, 132(6) to (7) -/

structure Trust where
  unitTrustResident : Bool := true
  /-- Investing in property other than real property, or holding real property that is capital property. -/
  permittedUndertaking : Bool := true
  prescribedConditions : Bool := true
  /-- (7): maintained primarily for non-residents; not taxable Canadian property; no units to non-residents since
  February 20, 1990. -/
  forNonResidents : Bool := false
  noTcp : Bool := false
  noUnitsToNonResidents : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (6), (7): a mutual fund trust. -/
def Trust.mutualFund (t : Trust) : Bool :=
  t.unitTrustResident && t.permittedUndertaking && t.prescribedConditions &&
    (!t.forNonResidents || t.noTcp || t.noUnitsToNonResidents)

/-- (6.1): elected from the start of the first year, if it qualified within 91 days after its end. -/
def fromStart (daysAfterFirstYear : Nat) (elects : Bool) : Bool := elects && decide (daysAfterFirstYear < 91)

/-- (6.2): a trust qualifying at the start of a calendar year that stops only for redeemability, prescribed conditions or
ceasing to exist is one all year. -/
def wholeYear (atStart stoppedForListedReason otherwiseQualified : Bool) : Bool :=
  atStart && stoppedForListedReason && otherwiseQualified

/-! ## The capital gains refund, 132(1), (2.1), (4) -/

structure Year where
  taxableIncome : Cents
  taxedCapitalGains : Cents
  partITax : Cents
  /-- A, K, L, M, N of "capital gains redemptions", and E's designations to redeemed units. -/
  redemptions : Cents
  unitValue : Cents
  debts : Cents := 0
  costOfProperty : Cents
  money : Cents := 0
  designatedToRedeemed : Cents := 0
  /-- (1)(a)(i)(B): the Minister's reasonable adjustment. -/
  adjustment : Int := 0
  deriving Repr, DecidableEq, Inhabited

/-- (4): the year's addition to refundable capital gains tax on hand. -/
def Year.addition (y : Year) (rateBp : Nat) : Cents :=
  min (min (rateBp * y.taxableIncome / 10000) (rateBp * y.taxedCapitalGains / 10000)) y.partITax

/-- (4): capital gains redemptions, A/B × (C + D) − E. -/
def Year.capitalGainsRedemptions (y : Year) (onHand : Cents) : Cents :=
  let b := y.unitValue + y.redemptions
  let c := onHand * 1000 / 165
  let d := y.unitValue + y.debts - (y.costOfProperty + y.money)
  if b = 0 then 0 else y.redemptions * (c + d) / b - 2 * y.designatedToRedeemed

/-- (1): the capital gains refund. -/
def Year.refund (y : Year) (onHand : Cents) : Cents :=
  min (((165 * y.capitalGainsRedemptions onHand / 1000 : Nat) + y.adjustment : Int).toNat) onHand

/-- Successive years: (the account at the end, the refunds). -/
def run (rateBp : Nat) : Cents → List Year → Cents × List Cents
  | onHand, [] => (onHand, [])
  | onHand, y :: ys =>
    let account := onHand + y.addition rateBp
    let r := y.refund account
    let (final, rs) := run rateBp (account - r) ys
    (final, r :: rs)

/-- (2.1): the day (counted from the year's end) interest on the refund starts. -/
def interestFrom (filedDay : Nat) : Nat := max 90 filedDay + 30

/-! ## Allocations to redeeming unitholders, 132(5.3), (5.31) -/

/-- (5.3)(b): the non-deductible part of an allocated amount's taxable capital gains: A − ½(B + C − D). -/
def nonDeductible (gainsPart proceeds allocated cost : Cents) : Cents := gainsPart - (proceeds + allocated - cost) / 2

/-- (5.31)(a): exchange-traded units: the non-deductible part, A − B/(C + B) × D. -/
def etfNonDeductible (gainsPart redemptionsPaid navEnd navStart netGains : Cents) : Cents :=
  let b := min redemptionsPaid (max navEnd navStart)
  if navEnd + b = 0 then gainsPart else gainsPart - b * netGains / (navEnd + b)

/-! ## TCP gains distributions, 132(5.1), (5.2) -/

/-- (5.2): more than 5% of the designations to non-residents. -/
def tcpApplies (designations toNonResidents : Cents) : Bool := decide (5 * designations < 100 * toNonResidents)

/-- (5.1)(a): the beneficiary's TCP gains distribution. -/
def tcpDistribution (balance designated totalDesignated : Cents) : Cents :=
  if totalDesignated = 0 then 0 else min (2 * designated) (balance * designated / totalDesignated)

/-- (5.1)(b): a non-resident's taxable capital gain and Part XIII amount. -/
def nonResidentSplit (designated distribution : Cents) : Cents × Cents := (designated - distribution / 2, distribution / 2)

theorem refund_le (y : Year) (h : Cents) : y.refund h ≤ h := Nat.min_le_right _ _

theorem addition_le (y : Year) (r : Nat) : y.addition r ≤ y.partITax := Nat.min_le_right _ _

theorem resident_fund (t : Trust) (h : t.forNonResidents = false) (a : t.unitTrustResident = true)
    (b : t.permittedUndertaking = true) (c : t.prescribedConditions = true) : t.mutualFund = true := by
  simp [Trust.mutualFund, h, a, b, c]

theorem nonDeductible_le (a b c d : Cents) : nonDeductible a b c d ≤ a := Nat.sub_le _ _

def explain (rateBp : Nat) (ys : List Year) : Finding :=
  ⟨decide (0 < ((run rateBp 0 ys).2).sum),
    [⟨s!"The trust's capital gains refunds are {formatCents ((run rateBp 0 ys).2).sum}.", "ITA 132(1)"⟩], []⟩

end Canteen.ITA.MutualFundTrusts
