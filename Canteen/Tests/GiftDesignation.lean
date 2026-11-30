import Canteen.ITA.S118_1.GiftDesignation

/-!
# Tests: designating the proceeds of a gift of capital property, and gifts of art (118.1(5.4) to (7.1))

A donor gives land (cost $100,000, worth $300,000) to a charity. Constructed examples.
-/

namespace Canteen.Tests.GiftDesignation

open Canteen Canteen.ITA Canteen.ITA.GiftDesignation

def land : Gift := { value := 30000000, adjustedCostBase := 10000000, designated := 15000000 }

-- (6): designating $150,000: proceeds $150,000 (a $50,000 gain) and an eligible amount of $150,000.
example : land.applies = true ∧ land.proceeds = 15000000 ∧ land.eligibleAmount = 15000000 := by decide
-- Designating below the cost: brought up to $100,000; above the value: down to $300,000.
example : ({ land with designated := 5000000 } : Gift).proceeds = 10000000 ∧ ({ land with designated := 40000000 } : Gift).proceeds = 30000000 := by decide
-- (a): with a $120,000 advantage, no lower than $120,000.
example : ({ land with designated := 10000000, advantage := 12000000 } : Gift).proceeds = 12000000 := by decide
-- (5.4)(b)(i): a depreciable building (cost $200,000, undepreciated $80,000): the floor is $80,000.
example : ({ value := 30000000, adjustedCostBase := 20000000, ucc := some 8000000, designated := 0 } : Gift).proceeds = 8000000 := by decide
-- Worth no more than its cost: (6) does not apply; the proceeds are the value.
example : ({ land with value := 9000000 } : Gift).applies = false ∧ ({ land with value := 9000000 } : Gift).proceeds = 9000000 := by decide

-- (7.1)(a): a painter gives a painting from inventory (cost $1,000, worth $50,000) as a cultural gift: proceeds of $1,000,
-- no income, and a $50,000 gift.
def painting : Art := { kind := .cultural, value := 5000000, costAmount := 100000 }
example : painting.proceeds = 100000 ∧ painting.giftValue = 5000000 := by decide
-- (7.1)(b): as a charitable gift, designating $1,000: proceeds and the gift's value are $1,000; designating $20,000,
-- both $20,000.
example : ({ painting with kind := .charitable, designated := 100000 } : Art).giftValue = 100000 := by decide
example : ({ painting with kind := .charitable, designated := 2000000 } : Art).proceeds = 2000000 := by decide

end Canteen.Tests.GiftDesignation
