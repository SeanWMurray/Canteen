import Canteen.ITA.S118_1.OptionsToDonees

/-!
# Tests: excepted gifts, and options granted to a qualified donee (118.1(19), (21) to (24))

An individual grants a charity an option to buy land. Constructed examples.
-/

namespace Canteen.Tests.OptionsToDonees

open Canteen Canteen.ITA Canteen.ITA.OptionsToDonees

-- (22), (23): the charity exercises it when the land is worth $500,000, paying $300,000 (and $10,000 for the option):
-- proceeds of $500,000, and a $190,000 gift.
def land : Exercised := { value := 50000000, paidForProperty := 30000000, paidForOption := 1000000 }
example : land.applies = true ∧ land.proceeds = 50000000 ∧ land.gift = 19000000 := by decide
-- Paying $450,000 (over 80%): no gift, unless an intention to give is shown.
example : ({ land with paidForProperty := 44000000 } : Exercised).gift = 0 := by decide
example : ({ land with paidForProperty := 44000000, intention := .judged "J-GIFT" true } : Exercised).gift = 5000000 := by decide
-- (24): the charity sells the option for $80,000 instead, the land being worth $500,000: the individual has $70,000
-- of proceeds over the $10,000 the charity paid, a $70,000 gain and a $70,000 gift.
def sold : Sold := { value := 50000000, paidForOption := 1000000, received := 8000000 }
example : sold.proceeds = 8000000 ∧ sold.gift = 7000000 := by decide

-- (19): shares given at arm's length to a public charity: excepted; to a private foundation: not.
def excepted : Excepted := { share := true, privateFoundation := false, armsLengthDonee := true }
example : excepted.holds = true ∧ ({ excepted with privateFoundation := true } : Excepted).holds = false := by decide

end Canteen.Tests.OptionsToDonees
