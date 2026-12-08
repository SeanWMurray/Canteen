import Canteen.ITA.S110_6.FlowThroughGains2025

/-!
# Tests: 110.6(32), (33)

Constructed examples.
-/

namespace Canteen.Tests.FlowThroughGains2025

open Canteen Canteen.ITA Canteen.ITA.FlowThroughGains2025

-- A partner's $600,000 taxable capital gain from qualified small business corporation shares the partnership sold on
-- 2024-05-01, its fiscal period running to 2025-03-31: $77,855 is denied; of a $600,000 deduction, $522,145 allowed.
def partner : Facts := { flowThroughGains := 600000_00 }
example : partner.deniedExcess = 77855_00 ∧ partner.allowed 600000_00 = 522145_00 := by decide
-- With $100,000 deducted in earlier years: $422,145 allowed.
example : ({ partner with earlierDeductions := 100000_00 } : Facts).allowed 525000_00 = 422145_00 := by decide
-- A $300,000 gain: nothing denied.
example : ({ flowThroughGains := 300000_00 } : Facts).deniedExcess = 0 := by decide

example : (explain partner 600000_00).conclusion = true := by decide

end Canteen.Tests.FlowThroughGains2025
