import Canteen.ITA.S61.DebtForgivenessRelief

/-!
# Tests: relief from the debt forgiveness inclusion (61.2 to 61.4)

Constructed examples.
-/

namespace Canteen.Tests.DebtForgivenessRelief

open Canteen Canteen.ITA Canteen.ITA.DebtForgivenessRelief

-- 61.2: a sole proprietor with a $50,000 80(13) inclusion and $60,000 of other income may deduct all but 20% of the
-- $20,000 over $40,000: $46,000.
example : ({ inclusions := 5000000, otherIncome := 6000000 } : Individual).limit = 4600000 := by decide
-- Other income of $30,000: all of it.
example : ({ inclusions := 5000000, otherIncome := 3000000 } : Individual).limit = 5000000 := by decide
-- Other income of $300,000: nothing ($52,000 off a $50,000 inclusion).
example : ({ inclusions := 5000000, otherIncome := 30000000 } : Individual).limit = 0 := by decide
-- A trust may not.
example : ({ inclusions := 5000000, otherIncome := 3000000, eligible := false } : Individual).limit = 0 := by decide

-- 61.3: a $600,000 inclusion; assets of $500,000 against $800,000 of liabilities: insolvent, all $600,000 deducted.
def broke : Corporation := { inclusions := 60000000, assets := 50000000, liabilities := 80000000, income := 60000000 }
example : broke.deduction = 60000000 := by decide
-- Assets of $1,000,000: $200,000 net, twice that taxed: $200,000 deducted.
example : ({ broke with assets := 100000000 } : Corporation).deduction = 20000000 := by decide
-- With $100,000 of other income, half of it counts as worth: $300,000 deducted.
example : ({ broke with assets := 100000000, income := 70000000 } : Corporation).deduction = 30000000 := by decide
-- $100,000 paid out to the shareholder in the last 12 months counts back: $300,000 net, nothing deducted.
example : ({ broke with assets := 100000000, distributions := 10000000 } : Corporation).deduction = 0 := by decide
-- 61.3(3): debt incurred to increase the deduction (judged): nothing, and the explanation rests on the call.
def manufactured : Corporation := { broke with manufactured := .judged "J-61.3-3" true }
example : manufactured.deduction = 0 ∧ (explainCorporation manufactured).reliesOn = ["J-61.3-3"] := by decide

-- 61.4: a $100,000 net inclusion spread over five years: reserves of $80,000, $60,000, $40,000, $20,000, then none.
example : ({ thisYear := 10000000, cumulative := 10000000 } : Reserve).limit = 8000000 := by decide
example : ({ thisYear := 0, lastYear := 10000000, cumulative := 10000000, s56_3 := 8000000 } : Reserve).limit = 6000000 := by decide
example : ({ thisYear := 0, secondLast := 10000000, cumulative := 10000000, s56_3 := 6000000 } : Reserve).limit = 4000000 := by decide
example : ({ thisYear := 0, thirdLast := 10000000, cumulative := 10000000, s56_3 := 4000000 } : Reserve).limit = 2000000 := by decide
example : ({ thisYear := 0, cumulative := 10000000, s56_3 := 2000000 } : Reserve).limit = 0 := by decide
-- A corporation winding up (not under 88(1)): none.
example : ({ thisYear := 10000000, cumulative := 10000000, windingUp := true } : Reserve).limit = 0 := by decide

end Canteen.Tests.DebtForgivenessRelief
