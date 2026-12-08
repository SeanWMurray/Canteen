import Canteen.ITA.S125.BusinessLimitAllocation

/-!
# Tests: 125(4), (5)(a)

Constructed examples.
-/

namespace Canteen.Tests.BusinessLimitAllocation

open Canteen Canteen.ITA Canteen.ITA.BusinessLimitAllocation

-- Three associated CCPCs file no agreement 45 days after notice; their stand-alone limits are $500,000, $500,000 and
-- $350,000 (one ground down by taxable capital): the Minister allocates $350,000.
example : ministerAllocates false 45 = true ∧ ministerAllocates false 20 = false ∧ ministerAllocates true 45 = false :=
  by decide
example : allocationTotal [500000_00, 500000_00, 350000_00] = 350000_00 := by decide
example : validAllocation [500000_00, 500000_00, 350000_00] [350000_00, 0, 0] = true := by decide
example : validAllocation [500000_00, 500000_00, 350000_00] [500000_00, 0, 0] = false := by decide

-- 125(5)(a): a CCPC with years ending March 31 and December 31 of the same year, associated in both: $200,000 was
-- allocated to it for the first year, $500,000 for the second; the second is limited to $200,000.
example : laterYearLimit 200000_00 500000_00 true = 200000_00 := by decide
example : laterYearLimit 200000_00 500000_00 false = 500000_00 := by decide

example : (explain [500000_00, 350000_00]).conclusion = true := by decide

end Canteen.Tests.BusinessLimitAllocation
