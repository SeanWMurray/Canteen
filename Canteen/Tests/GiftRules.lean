import Canteen.ITA.S118_1.GiftRules

/-!
# Tests: partnership gifts, commuters, certified values, ecological servitudes, ordering (118.1(8) to (12), (17))

Constructed examples.
-/

namespace Canteen.Tests.GiftRules

open Canteen Canteen.ITA Canteen.ITA.GiftRules

-- (8): a partnership gives $90,000; a one-third partner is deemed to give $30,000.
example : partnerShare 9000000 1 3 = 3000000 := by decide
-- (9): a Windsor resident working in Detroit gives to a Detroit charity: it counts; living in Toronto: no.
example : ({ livedNearBorder := true, commutedToUS := true, chiefSourceUS := true, irsDeductible := true } : Commuter).qualifies = true := by decide
example : ({ livedNearBorder := false, commutedToUS := true, chiefSourceUS := true, irsDeductible := true } : Commuter).qualifies = false := by decide
-- (10.1): the Review Board certifies a manuscript at $80,000 (the donor thought $100,000): $80,000.
example : certifiedValue 10000000 (some 8000000) = 8000000 := by decide
-- (12)(b): a conservation easement appraised at $150,000 that cuts the land's value by $200,000: $200,000.
example : (Ecological.servitude 15000000 20000000).value = 20000000 := by decide
-- (17): a $20,000 loanback all applied against an earlier gift leaves nothing for the next; a $30,000 one with $20,000
-- applied leaves $10,000.
example : remainingLoanback 2000000 2000000 = 0 ∧ remainingLoanback 3000000 2000000 = 1000000 := by decide

end Canteen.Tests.GiftRules
