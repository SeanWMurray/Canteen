import Canteen.ITA.S212_3.DumpingRules

/-!
# Tests: section 212.3, the rest

Constructed examples.
-/

namespace Canteen.Tests.DumpingRules

open Canteen Canteen.ITA Canteen.ITA.DumpingRules

-- (10): a share subscription and a capital contribution are investments; a trade receivable repaid in 60 days is not; a
-- loan that is a pertinent loan is not; an extension of a non-pertinent loan is.
example : Transaction.sharesAcquired.isInvestment = true ∧ (Transaction.owing true false false).isInvestment = false ∧
    (Transaction.owing false true false).isInvestment = false ∧ (Transaction.extension false).isInvestment = true := by decide
-- (10)(f): buying a Canadian holding company whose foreign affiliate shares are $80 of its $100: an investment; $70 of
-- $100: not, unless (14) other property is sold in the series.
example : (Transaction.indirect 80 100 false).isInvestment = true ∧ (Transaction.indirect 70 100 false).isInvestment = false ∧
    (Transaction.indirect 70 100 true).isInvestment = true := by decide

-- (11)-(13): a 2024 loan with a joint election five months late and the $500 penalty paid: pertinent.
def loan : Pertinent := { afterMarch2012 := true, electionMonthsLate := some 5, penaltyPaid := true }
example : loan.holds = true ∧ electionPenalty 5 = 500_00 := by decide
-- Four years late: not.
example : { loan with electionMonthsLate := some 48 }.holds = false := by decide
-- Never elected: not.
example : { loan with electionMonthsLate := none }.holds = false := by decide

-- (5): extending a $2,000,000 loan: $2,000,000 deemed transferred.
example : extensionAmount 2000000_00 = 2000000_00 := by decide
-- (5.1): a $10,000,000 second investment, after a $6,000,000 first investment by a corporation the parent came to
-- control because of the second: $4,000,000.
example : secondInvestmentA 10000000_00 6000000_00 true true true = 4000000_00 := by decide

-- (4): the parent took control 200 days after the investment: the dividend time is day 200 + origin; never later than
-- one year.
example : dividendTime 1000 false (some 1200) = 1200 ∧ dividendTime 1000 false (some 1500) = 1365 ∧
    dividendTime 1000 true none = 1000 := by decide
-- A class held by the parent with 20% held by a Canadian sister: cross-border; 40%: not; stuffed under (6): not.
def common : ShareClass := { parentSideOwns := true, canadianNonArmsBp := 2000 }
example : common.crossBorder = true ∧ { common with canadianNonArmsBp := 4000 }.crossBorder = false ∧
    { common with stuffed := true }.crossBorder = false := by decide
example : qualifyingSubstitute true 6000 true = true ∧ qualifyingSubstitute true 0 true = false := by decide

-- (7.1): a 2012 investment by a wholly-owned CRIC that elected in 2015.
example : sevenOff true true true = true := by decide

-- (8): $3,000,000 of grinds, $500,000 reinstated under (9), a redemption producing $1,000,000 of extra deemed
-- dividends: $1,000,000 added.
example : reinstate8 1000000_00 3000000_00 500000_00 = 1000000_00 := by decide
-- (9): the subject's shares later sold for $5,000,000, all relating to this class's grind of $3,000,000 (of $3,000,000):
-- $3,000,000 reinstated.
example : reinstate9 3000000_00 0 (shareOfReturn 5000000_00 3000000_00 3000000_00) = 3000000_00 := by decide
-- Distributed to a qualifying substitute corporation's shareholders, $1,200,000 at a 60% equity percentage: $2,000,000.
example : distributionShare 1200000_00 6000 = 2000000_00 := by decide

-- (18.1): an (18) reorganization that settles a pertinent loan: no longer protected.
example : ({ reorganization := true, pertinentRepayment := true } : Exceptions).eighteen = false := by decide
-- (19): preferred shares that do not participate fully: (16) lost.
example : dumpedAmount { closelyConnected := true, notFullyParticipating := true } 5000000_00 0 = 5000000_00 := by decide
-- (23): a closely connected investment, $1,000,000 of which the subject passed up to buy a sister affiliate: $1,000,000.
example : dumpedAmount { closelyConnected := true } 5000000_00 1000000_00 = 1000000_00 := by decide
-- (24): funding a controlled foreign affiliate's active business, used in 10 days: nothing (unless used in dumping).
example : dumpedAmount { cfaFunding := true } 5000000_00 0 = 0 := by decide
-- (21): control engineered to fit (18): the whole investment.
example : dumpedAmount { reorganization := true, engineered := true } 5000000_00 0 = 5000000_00 := by decide

-- (20): a redemption in kind with $300,000 of debt assumed, shares worth $1,000,000: $300,000.
example : assumedDebtAmount 300000_00 1000000_00 = 300000_00 := by decide

-- (25): a member with $40 of a partnership's $100 of interests: 40% of a $1,000,000 transaction.
example : memberShare 1000000_00 40 100 = 400000_00 := by decide
-- (26): a fixed beneficiary with a quarter of the value: 25 of 100 shares; a discretionary beneficiary of a foreign trust: 100.
example : trustShares 25 100 false false = 25 ∧ trustShares 25 100 true false = 100 ∧ trustShares 25 100 true true = 25 := by
  decide

example : (explain .sharesAcquired {} 5000000_00 0).conclusion = true := by decide

end Canteen.Tests.DumpingRules
