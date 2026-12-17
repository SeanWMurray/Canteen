import Canteen.ITA.ITAR26.ValuationDay

/-!
# Tests: capital property owned before 1972 (Income Tax Application Rules 24, 26)

Constructed examples.
-/

namespace Canteen.Tests.ValuationDay

open Canteen Canteen.ITA.ValuationDay

example : valuationDay true = 19711222 ∧ valuationDay false = 19711231 := by decide

-- Shares of a family company bought in 1960 for $10,000, worth $50,000 on December 31, 1971.
def shares : Holding := { cost := 1000000, vDayValue := 5000000 }
-- Sold for $400,000: cost is the median of $10,000, $50,000 and $400,000, so $50,000 and the gain $350,000.
example : shares.gain 40000000 = (35000000, 0) := by decide
-- Sold for $30,000: inside the tax-free zone, no gain and no loss.
example : shares.gain 3000000 = (0, 0) := by decide
-- Sold for $5,000: cost $10,000, a $5,000 loss (the decline before 1972 is not a loss beyond actual cost).
example : shares.gain 500000 = (0, 500000) := by decide
-- A land holding bought for $80,000, worth $50,000 on valuation day, sold for $400,000: cost $80,000 (the median),
-- gain $320,000; with the individual's 26(7) election, cost is $50,000 and gain $350,000.
def land : Holding := { cost := 8000000, vDayValue := 5000000 }
example : land.gain 40000000 = (32000000, 0) ∧ land.gain 40000000 true = (35000000, 0) := by decide
-- Bought for $12,000 of which $2,000 was deducted before 1972 (26(13)): actual cost $10,000.
example : ({ shares with deductedBefore1972 := 200000, cost := 1200000 } : Holding).actualCost = 1000000 := by decide
-- A public share with a prescribed valuation day price of $60 against $55 otherwise: $60.
example : ({ cost := 4000, vDayValue := 5500, prescribedValue := some 6000 } : Holding).vDay = 6000 := by decide
-- $20,000 of 53(2) return of capital since 1971 and proceeds of $40,000: adjusted proceeds $60,000, deemed cost
-- $50,000, adjusted cost base $30,000, gain $10,000.
example : ({ shares with deductions := 2000000 } : Holding).gain 4000000 = (1000000, 0) := by decide

-- The 1971 shares moved to a holding company under section 85 in 1990 (26(5.2)): the holding company keeps the 1971
-- actual cost and valuation day value, plus the $40,000 gain the father realized on the transfer: on a later sale for
-- $400,000 its cost is $90,000.
example : nonArmsLength false false (some 19900601) = true := by decide
example : ({ original := shares, carriedUp := 4000000 } : Successor).deemedCost 40000000 = 9000000 := by decide
-- Sold to a stranger: not under (5).
example : nonArmsLength false false none = false := by decide

-- A 2010 section 86 freeze of shares held since 1971, preferred shares as the sole consideration and no 86(2) benefit:
-- the new shares keep the pre-1972 status. With a benefit conferred under 86(2): not. A 1973 reorganization: not.
example : continues .reorganization 20100601 true true false = true := by decide
example : continues .reorganization 20100601 true true true = false := by decide
example : continues .reorganization 19730601 true true false = false := by decide
-- A 1973 51(1) conversion continues the status (no date condition); an amalgamation with cash as well does not.
example : continues .conversion 19730601 true false false = true := by decide
example : continues .amalgamation 20100601 true false false = false := by decide

-- A building bought in 1965 for $100,000, worth $150,000 on valuation day, sold for $400,000: the proceeds for
-- recapture and capital gain are $350,000, leaving out the $50,000 accrued before 1972. Sold for $120,000: $100,000.
-- Worth only $90,000 on valuation day: no adjustment.
example : depreciableProceeds 10000000 15000000 40000000 = 35000000 := by decide
example : depreciableProceeds 10000000 15000000 12000000 = 10000000 := by decide
example : depreciableProceeds 10000000 9000000 40000000 = 40000000 := by decide

#guard (explain shares 40000000).steps.head!.claim ==
  "Of actual cost $10,000.00, valuation day value $50,000.00 and adjusted proceeds $400,000.00, the deemed cost is $50,000.00."

end Canteen.Tests.ValuationDay
