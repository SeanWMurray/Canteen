import Canteen.ITA.S248.GeneralRules

/-!
# Tests: 248(19) to (21), (24), (26) to (28), (34), (42), (43)

Constructed examples.
-/

namespace Canteen.Tests.GeneralRules

open Canteen Canteen.ITA Canteen.ITA.GeneralRules

-- 248(21): two equal co-owners of a $2,000,000 warehouse site partition it into two lots worth $1,000,000 each: a
-- continuation.
example : continuation [{ before := 1000000_00, after := 1000000_00, cost := 400000_00 },
    { before := 1000000_00, after := 1000000_00, cost := 400000_00 }] = true := by decide
-- (20): unequal lots ($800,000 and $1,200,000): the first co-owner keeps 80% and disposes of 20% of its interest
-- ($80,000 of cost, $200,000 of proceeds); the second acquires $200,000 of new interest.
def a : CoOwner := { before := 1000000_00, after := 800000_00, cost := 400000_00 }
def b : CoOwner := { before := 1000000_00, after := 1200000_00, cost := 400000_00 }
example : continuation [a, b] = false := by decide
example : a.keptBp = 8000 ∧ a.costDisposed = 80000_00 ∧ a.proceedsDisposed = 200000_00 := by decide
example : b.keptBp = 10000 ∧ b.acquired = 200000_00 := by decide

-- (24): equity-method income from a subsidiary: not used unless required.
example : methodAllowed true false = false ∧ methodAllowed false false = true := by decide
-- (26): an unpaid $50,000 supplier invoice is an obligation of $50,000; accrued interest is not.
example : obligationPrincipal true false 50000_00 = some 50000_00 ∧ obligationPrincipal true true 5000_00 = none := by decide
-- (27): a quarter of a $1,000,000 note issued at $980,000: $250,000 principal issued at $245,000.
example : partOf 1000000_00 980000_00 2500 = (250000_00, 245000_00) := by decide
-- (28): a $10,000 amount already deducted under another provision: nothing more.
example : notTwice 10000_00 10000_00 = 0 ∧ notTwice 10000_00 4000_00 = 6000_00 := by decide

-- (34): a $100,000 gift reduced to $20,000 by an $80,000 limited-recourse loan; $30,000 repaid: a further $30,000 gift.
example : deemedGift 50000_00 20000_00 0 = 30000_00 := by decide

-- (42): a total return swap on common and preferred shares: two arrangements.
example : arrangements 2 = 2 := by decide
-- (43): a CCPC continuing under a foreign parent's nominal control to avoid the 123.3 tax: a substantive CCPC until it
-- has a loss restriction event.
example : deemedSubstantive true false false true .none = true := by decide
example : deemedSubstantive true false false true .lossRestrictionEvent = false := by decide

example : (explain [a, b]).conclusion = false := by decide

end Canteen.Tests.GeneralRules
