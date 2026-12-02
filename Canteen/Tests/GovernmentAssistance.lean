import Canteen.ITA.S13.GovernmentAssistance

/-!
# Tests: assistance and investment tax credits on depreciable property, 13(7.1), (7.2), 12(1)(t)

A manufacturer buys a $1,000,000 machine with a $200,000 government grant and claims a $100,000 investment tax credit on
it in the year of purchase. Constructed examples.
-/

namespace Canteen.Tests.GovernmentAssistance

open Canteen Canteen.ITA Canteen.ITA.GovernmentAssistance

def machine : Property := { capitalCost := 100000000, assistance := 20000000, creditsDeducted := 10000000, acquiredInEarlierYear := false }

-- In the year of purchase, the grant reduces the cost, not yet the credit: $800,000.
example : machine.cost = 80000000 := by decide
-- From the next year, the credit too: $700,000.
example : ({ machine with acquiredInEarlierYear := true }).cost = 70000000 := by decide
-- Half the grant repaid: $800,000.
example : ({ machine with acquiredInEarlierYear := true, repaid := 10000000 }).cost = 80000000 := by decide
-- 13(7.2): a 30% partner's share of a $200,000 grant to the partnership.
example : partnershipShare 20000000 30 100 = 6000000 := by decide
-- 12(1)(t): the machine sold before the credit could reduce its cost: the $100,000 credit is income instead.
example : creditInclusion 10000000 0 0 = 10000000 ∧ creditInclusion 10000000 10000000 0 = 0 := by decide

end Canteen.Tests.GovernmentAssistance
