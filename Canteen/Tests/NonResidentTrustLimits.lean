import Canteen.ITA.S94.NonResidentTrustLimits

/-!
# Tests: 94(4), (5.2), (14), (15)

Constructed examples.
-/

namespace Canteen.Tests.NonResidentTrustLimits

open Canteen Canteen.ITA Canteen.ITA.NonResidentTrustLimits

-- 94(4): a deemed-resident trust is resident for taxing its income, not for 75(2) or 128.1.
example : residentFor .taxingIncome = true ∧ residentFor .reversionaryTrust75_2 = false ∧
    residentFor .migration128_1 = false := by decide

-- 94(5.2): the return filed 60 days after the next year ends is on time; 120 days is not. $40,000 payable in the next
-- year joins the $10,000 payable in the year of ceasing.
example : returnOnTime 60 = true ∧ returnOnTime 120 = false := by decide
example : payableInCeasingYear 10000_00 40000_00 = 50000_00 := by decide

-- 94(14)(b): TSX-listed shares with 5,000 holders, the contributor's group holding 3%: not restricted. 40%: restricted.
def tsx : Listed := { holdersOf500 := 5000, groupValue := 3_00, totalValue := 100_00 }
example : tsx.notRestricted = true := by decide
example : ({ tsx with groupValue := 40_00 } : Listed).notRestricted = false := by decide
-- 120 holders, or 150 recruited mainly to meet the test ((15)(a)(iii)): restricted.
example : ({ tsx with holdersOf500 := 120 } : Listed).notRestricted = false := by decide
example : ({ tsx with holdersManufactured := true } : Listed).notRestricted = false := by decide
-- (14)(a): identified in time and accepted by the Minister.
example : ministerExcepted true true true = true ∧ ministerExcepted true false true = false := by decide

-- 94(15)(b): $30,000 of dividends and $20,000 of taxable gains on restricted property: $50,000 to the contributor.
example : contributorInclusion 30000_00 20000_00 = 50000_00 := by decide
-- (15)(c): net assets $9,000,000 now, $5,000,000 when it first had a resident beneficiary, $1,000,000 contributed
-- since: $3,000,000 included; over 4 years, a notional excess of $321,900 a year.
example : lostFixedInterestInclusion 9000000_00 5000000_00 1000000_00 = 3000000_00 := by decide
example : notionalExcess 3000000_00 4 = 321900_00 := by decide

example : (explain tsx).conclusion = true := by decide

end Canteen.Tests.NonResidentTrustLimits
