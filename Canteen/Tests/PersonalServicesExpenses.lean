import Canteen.ITA.S18.PersonalServicesExpenses

/-!
# Tests: the expenses of a personal services business (18(1)(p))

A one-person IT consulting corporation, found to carry on a personal services business. Constructed examples.
-/

namespace Canteen.Tests.PersonalServicesExpenses

open Canteen Canteen.ITA Canteen.ITA.PersonalServicesExpenses

def costs : Expenses := { remuneration := 12000000, benefits := 800000, sellingCosts := 300000, collection := 100000, other := 2500000 }

-- Salary $120,000, benefits $8,000, selling costs $3,000 and collection fees $1,000 are deductible; the $25,000 of rent,
-- car and office costs is not.
example : deduction true costs = 13200000 ∧ denied true costs = 2500000 := by decide
-- Had it been an ordinary business: all $157,000.
example : deduction false costs = 15700000 ∧ denied false costs = 0 := by decide

end Canteen.Tests.PersonalServicesExpenses
