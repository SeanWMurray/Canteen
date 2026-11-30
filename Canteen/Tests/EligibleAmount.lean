import Canteen.ITA.S248.EligibleAmount

/-!
# Tests: the eligible amount of a gift, and split receipting (248(30) to (33))

Constructed examples.
-/

namespace Canteen.Tests.EligibleAmount

open Canteen Canteen.ITA Canteen.ITA.EligibleAmount

-- A $250 charity dinner ticket, the dinner worth $75: an eligible amount of $175.
def dinner : Gift := { value := 25000, benefits := [⟨"the dinner", 7500⟩] }
example : dinner.advantage = 7500 ∧ dinner.eligibleAmount = 17500 := by decide
-- (30)(a): a $1,000 donation with $850 of tickets back (85%): not a gift, unless the intention is established.
def tickets : Gift := { value := 100000, benefits := [⟨"tickets", 85000⟩] }
example : tickets.eligibleAmount = 0 := by decide
example : ({ tickets with intention := .judged "J-GIFT" true } : Gift).eligibleAmount = 15000 := by decide
-- Exactly 80%: still a gift.
example : ({ tickets with benefits := [⟨"tickets", 80000⟩] } : Gift).eligibleAmount = 20000 := by decide
-- (32)(b): a $10,000 gift financed by $6,000 of limited-recourse debt: $4,000.
example : ({ value := 1000000, limitedRecourseDebt := 600000 } : Gift).eligibleAmount = 400000 := by decide
-- (33): the dinner costs the donor $75.
example : (⟨"the dinner", 7500⟩ : Benefit).cost = 7500 := by decide

end Canteen.Tests.EligibleAmount
