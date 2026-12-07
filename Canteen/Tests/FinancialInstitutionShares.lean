import Canteen.ITA.S112.FinancialInstitutionShares

/-!
# Tests: 112(2.01) to (2.03), (3.12), (5) to (5.4), (7) to (13)

Constructed examples.
-/

namespace Canteen.Tests.FinancialInstitutionShares

open Canteen Canteen.ITA Canteen.ITA.FinancialInstitutionShares

-- 112(2.01), (2.02): a bank's trading-book common shares of a public company: no dividend deduction; a taxable
-- preferred share it holds: deductible unless it is tracking property; a tracking share of a non-financial company:
-- mark-to-market even if not otherwise.
def common : Share := { markToMarketOtherwise := true }
example : deductionDenied true common false = true ∧ deductionDenied false common false = false := by decide
example : deductionDenied true { common with taxablePreferred := true } false = false := by decide
example : deductionDenied true { taxablePreferred := true, tracking := true } false = true := by decide
example : (({ tracking := true } : Share)).markToMarket = true := by decide
-- A tracking share of another bank is mark-to-market only if it otherwise is.
example : (({ tracking := true, ofFinancialInstitution := true } : Share)).markToMarket = false := by decide
-- (2.03): a life insurer's identified dividend on shares backing policies: deductible.
example : deductionDenied true common (insurerException true true false true) = false := by decide
example : insurerException true true false false = false := by decide

-- 112(8), (9): held a year, but a 45-day total return swap in the window: not held; owned a year before the swap: held.
example : held365 true 45 false = false ∧ held365 true 45 true = true ∧ held365 true 20 false = true := by decide

-- 112(5), (5.2): a bank's 6% stake (cost $1,000,000) sold for $700,000 after $250,000 of deductible dividends: the
-- proceeds become $950,000, cutting the loss to $50,000.
def stake : Disposition :=
  { heldActually := true, dividends := [{ amount := 250000_00, groupOver5 := true }],
    proceeds := 700000_00, costUnbumped := 1000000_00 }
example : stake.under5 = true ∧ stake.adjustedProceeds = 950000_00 := by decide
-- (5.21): portfolio dividends on a share held over a year do not count, and (5) is not met.
def portfolio : Disposition :=
  { heldActually := true, dividends := [{ amount := 250000_00 }], proceeds := 700000_00, costUnbumped := 1000000_00 }
example : portfolio.applies = false ∧ portfolio.adjustedProceeds = 700000_00 := by decide
-- (5.1): held 200 days: (5.2) applies and the dividends count.
example : ({ portfolio with heldActually := false } : Disposition).adjustedProceeds = 950000_00 := by decide
-- (9.1): a dividend received during a synthetic period, the share held a year in fact: not counted under (5.21)(b),
-- though (5.1) applies because of the 60-day swap.
def swapped : Disposition :=
  { portfolio with syntheticDays := 60, dividends := [{ amount := 250000_00, inSyntheticPeriod := true }] }
example : swapped.applies = true ∧ swapped.dividendTotal = 0 ∧ swapped.adjustedProceeds = 700000_00 := by decide
-- B is capped at the loss: $400,000 of dividends, a $300,000 loss: proceeds $1,000,000.
example : ({ stake with dividends := [{ amount := 400000_00, groupOver5 := true }] } : Disposition).adjustedProceeds
    = 1000000_00 := by decide
-- An 84(3) redemption dividend counts in full: $400,000.
example : ({ stake with dividends := [{ amount := 400000_00, redemption := true }] } : Disposition).adjustedProceeds
    = 1100000_00 := by decide
-- C and D: $100,000 of earlier increases and $30,000 of earlier decreases: $880,000.
example : ({ stake with c := 100000_00, d := 30000_00 } : Disposition).adjustedProceeds = 880000_00 := by decide
-- (5.3): a deemed reacquisition at $700,000.
example : stake.reacquisitionCost = 700000_00 := by decide

-- 112(3.12): a trust designation to a partnership whose dividend reached an individual: left out.
example : designationCounted 5000_00 true true = 0 ∧ designationCounted 5000_00 true false = 5000_00 := by decide

-- 112(7): an old share (cost $90,000, $30,000 of dividends) exchanged on an 86 reorganization for two new classes with
-- cost bases of $60,000 and $30,000: two-thirds of the dividends follow the first, and its loss reduction is capped at
-- $60,000.
example : dividendFollowing 30000_00 60000_00 90000_00 = 20000_00 := by decide
example : exchangedReduction 70000_00 90000_00 60000_00 90000_00 = 60000_00 := by decide

-- 112(10): a swap on 150 of 300 identical shares bought in lots of 100, 100 and 100: the first lot and half the second.
example : coveredLots [100, 100, 100] 150 = [100, 50, 0] := by decide

-- 112(11), (12): a dealer's 25% interest (cost $1,000,000) in a partnership whose shares (cost $800,000) are worth
-- $400,000 on the sale: a $100,000 share of the loss reduces its cost to $900,000.
example : deemedLossShare [(800000_00, 400000_00)] 2500 = 100000_00 := by decide
example : interestCost 1000000_00 100000_00 0 = 900000_00 ∧ interestCost 1000000_00 100000_00 100000_00 = 1000000_00 := by
  decide
-- (13): a purchaser paying $900,000 adds the transferor's $100,000 of deductions: $1,000,000.
example : transfereeCost 900000_00 100000_00 0 = 1000000_00 := by decide

example : (explain stake).conclusion = true := by decide

end Canteen.Tests.FinancialInstitutionShares
