import Canteen.ITA.S39.CapitalLossRules

/-!
# Tests: 39(3), (4.1), (9), (11) to (13)

Constructed examples.
-/

namespace Canteen.Tests.CapitalLossRules

open Canteen Canteen.ITA Canteen.ITA.CapitalLossRules

-- 39(3): debentures issued at $1,000,000 bought back for $920,000: an $80,000 capital gain; bought for $1,030,000 when
-- the principal is $1,000,000: a $30,000 capital loss.
example : buyBack 1000000_00 1000000_00 920000_00 0 = (80000_00, 0) := by decide
example : buyBack 1000000_00 1000000_00 1030000_00 0 = (0, 30000_00) := by decide

-- 39(4.1): a partner's election covers the partnership's listed shares.
example : partnershipCovered true true = true ∧ partnershipCovered false true = false := by decide

-- 39(9): a $200,000 business investment loss on shares of a failed small business, after $40,000 of capital gains
-- deduction claimed in 2010 (twice: $80,000) and $15,000 in 1995 (4/3: $20,000): $100,000 becomes an ordinary capital
-- loss, leaving $100,000.
def claims : List (Era × Cents) := [(.twice, 40000_00), (.fourThirds, 15000_00)]
example : available claims 0 = 100000_00 ∧ bilAfter 200000_00 claims 0 = 100000_00 := by decide
-- After $70,000 of earlier reductions: $30,000 more.
example : reduction 200000_00 claims 70000_00 = 30000_00 := by decide
-- A 2000 year with a 2/3 inclusion rate: 3/2.
example : (Era.transitional 2 3).grossUp 10000_00 = 15000_00 := by decide

-- 39(11): $40,000 recovered on a 20(4.2) debt, $12,000 included under 12(1)(i.1): an $8,000 taxable capital gain.
example : recoveredGain 40000_00 12000_00 = 8000_00 := by decide

-- 39(12): a shareholder pays the bank $150,000 under a guarantee of a small business corporation's loan: a small business
-- corporation debt (so a business investment loss if it goes bad).
example : guaranteeDebtSbc true true true = true ∧ guaranteeDebtSbc false true true = false := by decide

-- 39(13): $25,000 of a grant repaid after selling the land: a $25,000 capital loss.
example : repaymentLoss [25000_00] true true = 25000_00 ∧ repaymentLoss [25000_00] false true = 0 := by decide

example : (explain 200000_00 claims 0).conclusion = true := by decide

end Canteen.Tests.CapitalLossRules
