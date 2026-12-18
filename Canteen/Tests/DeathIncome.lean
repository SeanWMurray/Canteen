import Canteen.ITA.S70.DeathIncome

/-!
# Tests: income in the year of death (70(1) to (4), (7), (8))

Constructed examples.
-/

namespace Canteen.Tests.DeathIncome

open Canteen Canteen.ITA Canteen.ITA.DeathIncome

-- Ruth dies 73 days into a 365-day period for which $5,000 of bond interest is payable: $1,000 accrued is income of the
-- year of death.
example : accrued 500000 365 73 = 100000 := by decide
-- Rent for a 30-day month, dead on day 15: half.
example : accrued 200000 30 15 = 100000 := by decide

-- At death she has a declared but unpaid dividend of $4,000, unpaid vacation pay of $2,500, a cottage (capital property)
-- and building lots she held as inventory.
def rights : List Right :=
  [{ value := 400000 }, { value := 250000 }, { value := 30000000, kind := .capitalProperty },
    { value := 9000000, kind := .inventoryLand }]
-- Electing, $6,500 goes on a separate return; the cottage and lots are taxed otherwise.
example : separateIncome rights true = 650000 := by decide
example : separateIncome rights false = 0 := by decide
example : placement { value := 9000000, kind := .inventoryLand } true = .elsewhere := by decide
-- If the executor transfers the dividend to her son before the deadline, he is taxed on it when paid.
example : placement { value := 400000, distributed := true } true = .beneficiary := by decide

-- She died on day 100; assessed on day 500: the election may be made until day 590. Assessed on day 200: until day 465.
example : electionDeadline 100 (some 500) = 590 := by decide
example : electionDeadline 100 (some 200) = 465 := by decide

-- Her will leaves everything to a spouse trust but $50,000 of debts must be paid from it. Listing a $60,000 portfolio
-- covers the debts with a $10,000 listed value excess. Designating shares worth $40,000 with a $16,000 gain: the gain
-- is $16,000 × $30,000 / $40,000 = $12,000, and the trust's cost is the $24,000 ACB plus $12,000.
example : validListing 6000000 5000000 = true := by decide
example : validListing 4000000 5000000 = false := by decide
example : designatedAmount 1600000 4000000 1000000 = 1200000 := by decide
example : trustCost 2400000 true 1600000 4000000 1000000 = 3600000 := by decide
-- With a $4,000 loss on the same shares, $3,000 of it, and the cost is the ACB less $3,000.
example : trustCost 4400000 false 400000 4000000 1000000 = 4100000 := by decide

#guard (explain rights true).conclusion
#guard !(explain rights false).conclusion

end Canteen.Tests.DeathIncome
