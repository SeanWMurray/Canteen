import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 131: mutual fund corporations: capital gains dividends, the capital gains refund and its accounts

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-131.txt`):

**131(8)** A mutual fund corporation is a Canadian public corporation whose only undertaking is investing in property
(other than real property), or holding and managing real property that is capital property, with redeemable shares
making up at least 95% of the value of its shares. **(8.1)** It is not one after it can reasonably be considered
maintained primarily for non-residents, unless (a) all or substantially all its property has always been other than
taxable Canadian property, or (b) it has issued no shares to non-residents since February 20, 1990. **(8.2)** Nor is it
one while a person or a non-arm's length group holds more than 10% of its share value and it is controlled by or for
them, unless **(8.3)** it is no more than two years old and their shares are worth no more than $5 million.

**131(1)** A dividend it elects on is a capital gains dividend to the extent of its *capital gains dividend account*,
and is a capital gain to the shareholder. **(1.1), (1.3)** A late election is allowed with a penalty of the lesser of
1% a year of the dividend for each month or part month late and $500 a year for the same months.

**131(6) "refundable capital gains tax on hand"** The total, for each year it was a mutual fund corporation, of the
least of 28% of its taxable income, 28% of its taxed capital gains, and its Part I tax; less its earlier capital gains
refunds. **131(2)** Its *capital gains refund* is the lesser of (i) 14% of its capital gains dividends (paid from 60 days
after the start of the year to 60 days after its end) and its *capital gains redemptions*, plus an amount the Minister
determines reasonable, and (ii) that account at the end of the year.

**"capital gains redemptions"** A/B × (C + D): the year's redemptions (and fund-switch exchanges) A over the shares'
value at the end of the year plus A (B), times 100/14 of its refundable capital gains tax on hand (C) plus its unrealized
gains, (K + L) − (M + N): its share value and debts less the cost of its property and its money.

**"capital gains dividend account"** Its capital gains (and twice the non-taxable part of trusts' capital gains
distributions) less its capital losses, its capital gains dividends and 100/14 of its capital gains refunds.

**(5.1), (5.2), "TCP gains balance", "pro rata portion"** Where more than 5% of a capital gains dividend goes to
non-residents, each shareholder's pro rata portion of the corporation's net gains on taxable Canadian property is a TCP
gains distribution.

Investment corporations use these rules under 130(2) (`SpecialCorporations`).
-/

namespace Canteen.ITA.MutualFundCorporations

/-! ## Status: 131(8) to (8.3) -/

structure Corporation where
  canadianPublic : Bool
  /-- 131(8)(b): its only undertaking was investing (not in real property), or holding real capital property. -/
  investmentOnly : Bool
  redeemableValue : Cents
  shareValue : Cents
  /-- 131(8.1): maintained primarily for non-residents, and whether either exception holds. -/
  forNonResidents : Bool := false
  noTaxableCanadianProperty : Bool := false
  noSharesToNonResidents : Bool := false
  /-- 131(8.2), (8.3): the value of the shares of a person or non-arm's length group, whether they control it, and its
  age in days. -/
  specifiedValue : Cents := 0
  specifiedControl : Bool := false
  ageDays : Nat := 0
  deriving Repr

def Corporation.basic (c : Corporation) : Bool :=
  c.canadianPublic && c.investmentOnly && decide (95 * c.shareValue ≤ 100 * c.redeemableValue)

def Corporation.nonResidentTaint (c : Corporation) : Bool :=
  c.forNonResidents && !c.noTaxableCanadianProperty && !c.noSharesToNonResidents

/-- 131(8.3): no more than two years old, and specified persons' shares worth no more than $5 million. -/
def Corporation.startUp (c : Corporation) : Bool := decide (c.ageDays ≤ 730) && decide (c.specifiedValue ≤ 500000000)

def Corporation.concentrated (c : Corporation) : Bool :=
  decide (10 * c.shareValue < 100 * c.specifiedValue) && c.specifiedControl && !c.startUp

def Corporation.mutualFund (c : Corporation) : Bool := c.basic && !c.nonResidentTaint && !c.concentrated

/-! ## Late elections: 131(1.1), (1.3) -/

/-- The penalty: the lesser of 1% a year of the dividend and $500 a year, for each month or part month. -/
def latePenalty (dividend months : Nat) : Cents := min (dividend * months / 1200) (50000 * months / 12)

/-! ## The year: 131(2), (6) -/

structure Year where
  taxableIncome : Cents
  taxedCapitalGains : Cents
  partITax : Cents
  capitalGains : Cents := 0
  capitalLosses : Cents := 0
  /-- Twice the non-taxable part of trusts' capital gains distributions ((6)(a)(ii)). -/
  trustGains : Cents := 0
  /-- Dividends the corporation elects under 131(1) to treat as capital gains dividends. -/
  electedDividends : Cents := 0
  /-- "capital gains redemptions": A, the redemptions and exchanges; K, the share value at the end of the year; L, its
  debts; M, the cost amounts of its properties; N, its money. -/
  redemptions : Cents := 0
  shareValue : Cents
  debts : Cents := 0
  costAmounts : Cents
  money : Cents := 0
  /-- 131(2)(a)(i)(B): the amount the Minister determines reasonable. -/
  reasonable : Cents := 0
  deriving Repr

/-- "refundable capital gains tax on hand", A: the least of 28% of taxable income, 28% of taxed capital gains and the
Part I tax. -/
def Year.addition (y : Year) : Cents := min (min (28 * y.taxableIncome / 100) (28 * y.taxedCapitalGains / 100)) y.partITax

/-- "capital gains redemptions": A/B × (C + D), where C is 100/14 of the refundable account `onHand`. Nil when no shares
are redeemed or the formula is negative. -/
def Year.capitalGainsRedemptions (y : Year) (onHand : Cents) : Cents :=
  let b := y.shareValue + y.redemptions
  if b = 0 then 0 else
    let d : Int := ((y.shareValue + y.debts : Nat) : Int) - ((y.costAmounts + y.money : Nat) : Int)
    ((y.redemptions : Int) * ((onHand * 100 / 14 : Nat) + d) / (b : Int)).toNat

/-- 131(2): the capital gains refund, given the year's capital gains dividends and the account at the end of the year. -/
def Year.refund (y : Year) (dividends onHand : Cents) : Cents :=
  min (14 * (dividends + y.capitalGainsRedemptions onHand) / 100 + y.reasonable) onHand

structure State where
  /-- "refundable capital gains tax on hand", before this year's addition. -/
  onHand : Cents := 0
  /-- "capital gains dividend account" (signed: losses can exceed gains). -/
  account : Int := 0
  additions : Cents := 0
  refunds : Cents := 0
  dividends : Cents := 0
  deriving Repr

structure Outcome where
  /-- 131(1)(a): the part of the elected dividends that is a capital gains dividend. -/
  capitalGainsDividend : Cents
  refund : Cents
  deriving Repr, DecidableEq

/-- One year: the elected dividends are capital gains dividends to the extent of the account; the refund is computed
on the account at the end of the year; the dividend account then takes the year's gains and losses, the dividends and
100/14 of the refund. -/
def step (s : State) (y : Year) : State × Outcome :=
  let cgd := min y.electedDividends s.account.toNat
  let pool := s.onHand + y.addition
  let r := y.refund cgd pool
  ({ onHand := pool - r, additions := s.additions + y.addition, refunds := s.refunds + r,
     dividends := s.dividends + cgd,
     account := s.account + (y.capitalGains + y.trustGains : Nat) - (y.capitalLosses + cgd + r * 100 / 14 : Nat) },
   ⟨cgd, r⟩)

def run (s : State) : List Year → State × List Outcome
  | [] => (s, [])
  | y :: ys => let (s', o) := step s y; let (s'', os) := run s' ys; (s'', o :: os)

/-! ## TCP gains distributions: (5.1), (5.2), (6) -/

/-- 131(5.2): (5.1) applies only where more than 5% of the dividend goes to non-residents. -/
def tcpApplies (dividend toNonResidents : Cents) : Bool := decide (5 * dividend < 100 * toNonResidents)

/-- "TCP gains balance". -/
def tcpBalance (gains distributionsReceived losses distributed : Cents) : Cents :=
  (gains + distributionsReceived) - (losses + distributed)

/-- "pro rata portion": the balance times the shareholder's share of the dividend. -/
def proRata (balance received total : Cents) : Cents := if total = 0 then 0 else balance * received / total

/-! ## Results -/

theorem refund_le (y : Year) (d onHand : Cents) : y.refund d onHand ≤ onHand := Nat.min_le_right _ _

theorem addition_le (y : Year) : y.addition ≤ 28 * y.taxableIncome / 100 :=
  Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_left _ _)

theorem dividend_le (s : State) (y : Year) : (step s y).2.capitalGainsDividend ≤ s.account.toNat := Nat.min_le_right _ _

private theorem keep (a r t c c' : Nat) (h : r ≤ a + c) (inv : t + a = c') : (t + r) + (a + c - r) = c' + c := by omega

/-- Conservation: the refunds paid plus the account still on hand equal the additions to it. -/
theorem conserved (s : State) (h : s.refunds + s.onHand = s.additions) (ys : List Year) :
    (run s ys).1.refunds + (run s ys).1.onHand = (run s ys).1.additions := by
  induction ys generalizing s with
  | nil => exact h
  | cons y ys ih =>
    apply ih
    exact keep s.onHand _ s.refunds y.addition _ (refund_le _ _ _) h

/-- So nothing is refunded that was not first added. -/
theorem refunds_le (ys : List Year) : (run {} ys).1.refunds ≤ (run {} ys).1.additions := by
  rw [← conserved {} rfl ys]
  exact Nat.le_add_right _ _

theorem penalty_le (d m : Nat) : latePenalty d m ≤ 50000 * m / 12 := Nat.min_le_right _ _

/-- 131(8.3): a start-up's founder never disqualifies it. -/
theorem start_up (c : Corporation) (h : c.startUp = true) : c.concentrated = false := by
  simp [Corporation.concentrated, h]

theorem proRata_le (b r t : Cents) (h : r ≤ t) : proRata b r t ≤ b := by
  unfold proRata
  split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm t]; exact Nat.mul_le_mul_left _ h)

def explain (c : Corporation) : Finding :=
  ⟨c.mutualFund, [⟨if c.mutualFund then "A mutual fund corporation: capital gains dividends and the capital gains refund are available."
    else "Not a mutual fund corporation.", "ITA 131(8)"⟩], []⟩

end Canteen.ITA.MutualFundCorporations
