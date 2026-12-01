import Canteen.Core.Money
import Canteen.Core.Answer
import Canteen.Core.Finding

/-!
# The low rate income pool (89(1)) and a non-CCPC's excessive eligible dividends

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-89-1-lrip-8.txt`):

**89(1) "low rate income pool"** of a resident corporation that is neither a CCPC nor a deposit insurance corporation, at
a time in a year: (A + B + C + D + E + F) − (G + H): A the pool at the end of the preceding year; B 112 deductions for
non-eligible taxable dividends received in the year so far; C the 89(8) to (10) additions; D 80% of its aggregate
investment income for the preceding year, if it was then a substantive CCPC (or a CCPC but for 125(7) (d)); E 80% of
the income its 125(1) deduction for the preceding year was on, if it was not a CCPC then; F four times its 130(1)
deduction for the preceding year, if it was an investment corporation; G non-eligible taxable dividends it paid in the
year so far (and the preceding year's, to the extent of D not already set off); H its excessive eligible dividend
designations in the year so far.

**"excessive eligible dividend designation"** (b) for such a corporation, for each eligible dividend paid at a time, its
share of the lesser of the eligible dividends paid then and the pool then; (c) the whole dividend, if a main purpose was
to artificially maintain or decrease the pool (or maintain or increase a general rate income pool).

**89(8)** A corporation that ceases to be a CCPC adds A + B + C − D − E − F − G − H: the cost amounts of its property and
its money, the 111(1) losses it could have used but did not, less its debts, paid-up capital, reserves, its capital
dividend account (if no longer private), and H its general rate income pool less last year's eligible dividends beyond
the excessive designations. **(9), (10)** On an amalgamation or winding-up, predecessors' pools carry over (and a CCPC
predecessor's amount is computed like (8)).

Amounts are given; a formula that would be negative is nil (257). The CCPC rules are in `GeneralRateIncomePool`.
-/

namespace Canteen.ITA.LowRateIncomePool

structure Facts where
  /-- A: the pool at the end of the preceding year. -/
  opening : Cents := 0
  /-- B: 112 deductions for non-eligible dividends received in the year so far. -/
  nonEligibleReceived : Cents := 0
  /-- C: 89(8) to (10) additions. -/
  additions : Cents := 0
  /-- D: the preceding year's aggregate investment income, if it was a substantive CCPC then. -/
  substantiveCcpcInvestmentIncome : Cents := 0
  /-- E: the preceding year's 125(1) deduction and its rate (basis points), if it was not a CCPC then. -/
  sbdDeducted : Cents := 0
  sbdRateBp : Nat := 1900
  /-- F: the preceding year's 130(1) deduction, if it was an investment corporation. -/
  investmentCorpDeduction : Cents := 0
  /-- G: non-eligible taxable dividends paid in the year so far (and the preceding year's, as G (b) allows). -/
  nonEligiblePaid : Cents := 0
  /-- H: excessive eligible dividend designations in the year so far. -/
  excessiveSoFar : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- D: 80% of the aggregate investment income. -/
def Facts.d (f : Facts) : Cents := f.substantiveCcpcInvestmentIncome * 80 / 100

/-- E: 80% of the income the small business deduction was on (the deduction × 100 / its rate). -/
def Facts.e (f : Facts) : Cents := if f.sbdRateBp = 0 then 0 else f.sbdDeducted * 10000 * 80 / (f.sbdRateBp * 100)

/-- "low rate income pool". -/
def pool (f : Facts) : Cents :=
  (f.opening + f.nonEligibleReceived + f.additions + f.d + f.e + 4 * f.investmentCorpDeduction) - (f.nonEligiblePaid + f.excessiveSoFar)

/-- "excessive eligible dividend designation" (b), (c): for an eligible dividend `dividend` among `totalPaid` paid at the
same time. -/
def excessive (f : Facts) (totalPaid dividend : Cents) (artificial : Answer := .fact false) : Cents :=
  if artificial.value then dividend
  else if totalPaid = 0 then 0 else min totalPaid (pool f) * dividend / totalPaid

/-- 89(8): ceasing to be a CCPC. -/
structure Ceasing where
  costAmounts : Cents
  money : Cents := 0
  /-- C: 111(1) losses deductible with unlimited income, less those deducted. -/
  unusedLosses : Cents := 0
  debts : Cents := 0
  paidUpCapital : Cents := 0
  reserves : Cents := 0
  /-- G: the capital dividend account, if no longer a private corporation. -/
  capitalDividendAccount : Cents := 0
  stillPrivate : Bool := false
  /-- H: the general rate income pool at the end of the preceding year (positive or negative), and that year's eligible
  dividends beyond its excessive designations. -/
  grip : Int := 0
  eligibleBeyondExcessive : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 89(8): the addition, nil if negative. -/
def Ceasing.addition (c : Ceasing) : Cents :=
  let g : Int := if c.stillPrivate then 0 else c.capitalDividendAccount
  let h : Int := c.grip - c.eligibleBeyondExcessive
  ((c.costAmounts + c.money + c.unusedLosses : Nat) - (c.debts + c.paidUpCapital + c.reserves : Nat) - g - h).toNat

def explain (f : Facts) (totalPaid : Cents) : Finding :=
  let c := formatCents
  ⟨excessive f totalPaid totalPaid > 0, [⟨s!"The low rate income pool is {c (pool f)}; of {c totalPaid} of eligible dividends, " ++
      s!"{c (excessive f totalPaid totalPaid)} is an excessive designation.", "ITA 89(1)"⟩], []⟩

/-! ## Truths -/

/-- Never more excessive than the dividend. -/
theorem excessive_le (f : Facts) (t d : Cents) (a : Answer) : excessive f t d a ≤ d := by
  unfold excessive; split
  · exact Nat.le_refl _
  · split
    · exact Nat.zero_le _
    · exact Nat.div_le_of_le_mul (Nat.mul_le_mul_right _ (Nat.min_le_left _ _))

/-- An empty pool makes no eligible dividend excessive (absent an artificial purpose). -/
theorem empty_pool (f : Facts) (t d : Cents) (h : pool f = 0) : excessive f t d = 0 := by
  unfold excessive; simp [h]

/-- With the pool at least the eligible dividends, they are all excessive. -/
theorem full_pool (f : Facts) (t : Cents) (ht : 0 < t) (h : t ≤ pool f) : excessive f t t = t := by
  simp [excessive, Nat.pos_iff_ne_zero.mp ht, Nat.min_eq_left h, Nat.mul_div_cancel _ ht]

end Canteen.ITA.LowRateIncomePool
