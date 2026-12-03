import Canteen.ITA.S125_7.RentSubsidy

/-!
# Tests: the Canada emergency rent subsidy, 125.7(2.1)

Constructed examples.
-/

namespace Canteen.Tests.RentSubsidy

open Canteen Canteen.ITA Canteen.ITA.WageSubsidy Canteen.ITA.RentSubsidy

-- October 2020 (the eighth period), revenue down 40%: 0.8 × 40% = 32% of $10,000 of rent.
def p8 : Period := { number := 8, revenue := ⟨6000000, 10000000⟩, claimed := 100000000 }
def shop : Property := { rentPaid := 1000000 }
def claim : Claim := { period := p8, properties := [shop], claimed := 100000000 }
example : rentPct p8 = 3200 ∧ subsidy claim = 320000 := by decide
-- Down 60%: 40% + 10% × 1.25 = 52.5%; closed by a public health order for 14 of the 28 days: a 12.5% top-up.
def p8' : Period := { p8 with revenue := ⟨4000000, 10000000⟩ }
example : rentPct p8' = 5250 ∧ shop.topUpPct p8' = 0 := by decide
example : subsidy { claim with period := p8', properties := [{ shop with restrictedDays := 14 }] } = 650000 := by decide
-- Down 80%: 65%.
example : rentPct { p8 with revenue := ⟨2000000, 10000000⟩ } = 6500 := by decide
-- "qualifying rent expense": $100,000 of rent is capped at $75,000, less $5,000 of arm's length sublease income.
example : ({ rentPaid := 10000000, subletReceived := 500000 } : Property).expense = 7000000 := by decide
-- E × E.1: an affiliated claimant assigned 20% by the filed agreement is limited to $60,000 of rent across four
-- properties; without an agreement, nil.
def chain : Claim := { claim with properties := List.replicate 4 { rentPaid := 7500000 }, share := 2000 }
example : chain.d = 6000000 ∧ subsidy chain = 1920000 := by decide
example : subsidy { chain with share := 0 } = 0 := by decide
-- The 22nd period: the wage subsidy's base and top-up percentages; a tourism business down 60% gets 60%.
example : rentPct { p8 with number := 22, revenue := ⟨4000000, 10000000⟩, special := true } = 6000 := by decide
-- The seventh period, before the program: nothing.
example : subsidy { claim with period := { p8 with number := 7 } } = 0 := by decide
-- (5)(a): capped at the $2,000 claimed.
example : subsidy { claim with claimed := 200000 } = 200000 := by decide

example : (explain claim).conclusion = true := by decide

end Canteen.Tests.RentSubsidy
