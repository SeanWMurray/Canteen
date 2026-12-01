import Canteen.ITA.S118_1.NonQualifyingSecurities

/-!
# Tests: gifts of non-qualifying securities, and loanbacks (118.1(13) to (16))

A founder gives $100,000 of shares of her own private company to a private foundation. Constructed examples.
-/

namespace Canteen.Tests.NonQualifyingSecurities

open Canteen Canteen.ITA Canteen.ITA.NonQualifyingSecurities

def shares : Gift := { value := 10000000 }

-- (13)(a): until something happens, no gift.
example : shares.amount = 0 ∧ shares.deemedGift = none := by decide
-- (13)(c): the company redeems the shares from the foundation 30 months later for $90,000: a $90,000 gift then.
example : ({ shares with disposed := some (30, 9000000) } : Gift).deemedGift = some (30, 9000000) := by decide
-- (13)(b): the founder sells control at 20 months, making them arm's length shares then worth $120,000: a gift then,
-- capped at the $100,000 value when given.
example : ({ shares with ceases := some (20, 12000000) } : Gift).deemedGift = some (20, 10000000) := by decide
-- Redeemed only after 60 months: never a gift.
example : ({ shares with disposed := some (70, 9000000) } : Gift).amount = 0 := by decide
-- An excepted gift (to an arm's length public charity): a gift now.
example : ({ shares with excepted := true } : Gift).deemedGift = some (0, 10000000) := by decide
-- (15): the founder dies at 12 months, the shares cease to be non-qualifying at 20: the gift is in the year of death.
example : ({ shares with ceases := some (20, 12000000), deathMonth := some 12 } : Gift).effectiveMonth = some 12 := by decide

-- (16): a $50,000 gift, after which the foundation lends $20,000 to the donor's company: a $30,000 gift.
example : ({ value := 5000000, securitiesPaid := 2000000 } : Loanback).giftValue = 3000000 := by decide

end Canteen.Tests.NonQualifyingSecurities
