import Canteen.ITA.S31.RestrictedFarmLoss

/-!
# Tests: restricted farm losses (31, 111(1)(c))

A lawyer whose chief source of income is the practice runs a horse farm on the side. Constructed examples.
-/

namespace Canteen.Tests.RestrictedFarmLoss

open Canteen Canteen.ITA Canteen.ITA.RestrictedFarmLoss

def lawyer : Facts := { chiefSource := .judged "J-31-chief" false, netLoss := 4000000 }

-- A $40,000 farming loss: $2,500 plus $15,000 allowed, $17,500; $22,500 restricted.
example : allowed lawyer = 1750000 ∧ restricted lawyer = 2250000 ∧ (explain lawyer).reliesOn = ["J-31-chief"] := by decide
-- A $10,000 loss: $2,500 and half of $7,500: $6,250 allowed, $3,750 restricted.
example : allowed { lawyer with netLoss := 1000000 } = 625000 ∧ restricted { lawyer with netLoss := 1000000 } = 375000 := by decide
-- A $2,000 loss: all of it.
example : allowed { lawyer with netLoss := 200000 } = 200000 ∧ restricted { lawyer with netLoss := 200000 } = 0 := by decide
-- (b): $5,000 more of loss from section 37 research deductions is allowed in full.
example : allowed { lawyer with section37 := 500000 } = 2250000 := by decide
-- Farming combined with a subordinate source as the chief source (judged): the whole loss.
example : allowed { lawyer with chiefSource := .judged "J-31-chief" true } = 4000000 := by decide
-- 31(2): farming with processing all of the output (say a winery): the whole loss.
example : allowed { lawyer with farmProcessing := true } = 4000000 := by decide
-- 31(1.1): $5,000 of the restricted loss reduced under section 80.
example : restricted { lawyer with section80 := 500000 } = 1750000 := by decide

-- 111(1)(c): the next year the farm earns $8,000: $8,000 of the restricted loss deducted.
example : carryDeduction 2250000 800000 = 800000 := by decide
-- The window: 20 years back, 3 forward.
example : inWindow 2005 2025 = true ∧ inWindow 2004 2025 = false ∧ inWindow 2028 2025 = true ∧ inWindow 2029 2025 = false := by decide

end Canteen.Tests.RestrictedFarmLoss
