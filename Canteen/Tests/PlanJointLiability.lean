import Canteen.ITA.S160_2.PlanJointLiability

/-!
# Tests: joint liability for tax on registered plan amounts

Constructed examples.
-/

namespace Canteen.Tests.PlanJointLiability

open Canteen Canteen.ITA Canteen.ITA.PlanJointLiability

-- Omar dies with a $300,000 RRSP left to two adult children equally; the 146(8.8) inclusion raises the final tax
-- from $20,000 to $150,000. Each child is jointly liable for half the $130,000, $65,000.
example : extraTax 15000000 2000000 = 13000000 := by decide
example : recipientShare 15000000 2000000 15000000 30000000 = 6500000 := by decide

-- If the estate pays $70,000 of its $150,000 bill, $80,000 remains, more than $65,000: each child still owes $65,000.
example : otherRemaining 15000000 6500000 7000000 0 = 6500000 := by decide
-- If the estate pays $100,000, only $50,000 remains: a child's exposure falls to $50,000.
example : otherRemaining 15000000 6500000 10000000 0 = 5000000 := by decide
-- A child who pays $20,000 discharges that much of their own liability.
example : otherRemaining 15000000 6500000 0 2000000 = 4500000 := by decide

-- An RRSP with no deemed inclusion: no share.
example : recipientShare 15000000 2000000 1000000 0 = 0 := by decide

-- A deemed RDSP payment raises the beneficiary's tax from $3,000 to $7,500: the holders are liable for $4,500.
example : wholeShare 750000 300000 = 450000 := by decide

example : (explain 15000000 2000000 15000000 30000000).conclusion = true := by decide
