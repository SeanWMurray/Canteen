import Canteen.ITA.S85.CostContinuity

/-!
# Tests: 85(5), (5.1), 87(2.12), 186(5)

Constructed examples.
-/

namespace Canteen.Tests.CostContinuity

open Canteen Canteen.ITA Canteen.ITA.CostContinuity

-- 85(5): equipment that cost the owner $100,000 is rolled into a corporation at its $60,000 undepreciated capital
-- cost: the corporation's capital cost is $100,000 with $40,000 deemed claimed, so recapture is measured from $100,000.
def equipment : Transfer := { transferorCost := 100000_00, proceeds := 60000_00 }
example : equipment.capitalCost = 100000_00 ∧ equipment.deemedAllowance = 40000_00 := by decide
example : equipment.undepreciated = 60000_00 := by decide
-- Elected at or above cost: no excess, the cost is the elected amount.
example : ({ transferorCost := 50000_00, proceeds := 50000_00 } : Transfer).deemedAllowance = 0 := by decide
-- 85(5.1): an employee's $8,000 tools (original cost ignoring 8(7)) rolled in at $3,000.
example : ({ transferorCost := 8000_00, proceeds := 3000_00 } : Transfer).deemedAllowance = 5000_00 := by decide

-- 87(2.12): Amalco deducts $500,000 of a predecessor's $1,000,000 loss, $300,000 of which was interest: $150,000 is
-- added back. Not traceable, and with no loss year of its own, nothing.
def predYear : LossYear := { nonCapitalLoss := 1000000_00, interestComponent := 300000_00 }
example : amalgamatedAddBack 500000_00 predYear none true = 150000_00 := by decide
example : amalgamatedAddBack 500000_00 predYear none false = 0 := by decide
-- The interest component is capped at the loss.
example : addBack 500000_00 { nonCapitalLoss := 1000000_00, interestComponent := 2000000_00 } = 500000_00 := by decide

-- 186(5): a public corporation controlled by an individual is private for 129 and 87(2)(aa); its dividend tax account
-- leaves out the $30,000 Part I refundable portion and keeps $50,000 of Part IV tax.
example : deemedPrivate .dividendRefund129 = true ∧ deemedPrivate .other = false := by decide
example : subjectNerdtoh 30000_00 50000_00 0 10000_00 true = 40000_00 := by decide
example : subjectNerdtoh 30000_00 50000_00 0 10000_00 false = 70000_00 := by decide

example : (explain equipment).conclusion = true := by decide

end Canteen.Tests.CostContinuity
