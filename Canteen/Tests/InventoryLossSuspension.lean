import Canteen.ITA.S18.InventoryLossSuspension

/-!
# Tests: suspended losses on money lenders' and adventurers' property, 18(13) to (16)

A finance company sells a loan portfolio at a $200,000 loss and its affiliate buys it back within 30 days. Constructed
examples.
-/

namespace Canteen.Tests.InventoryLossSuspension

open Canteen Canteen.ITA Canteen.ITA.InventoryLossSuspension

def loans : Facts := { kind := .moneyLender, loss := 20000000, substituted := true }

-- 18(15)(a): the loss is nil now and suspended.
example : lossNow loans = 0 ∧ suspended loans = 20000000 ∧ lossReleased loans = 0 := by decide
-- (15)(b)(i): once 30 days pass without the loans in the group, it is recognized.
example : lossReleased { loans with released := some .thirtyDaysClear } = 20000000 := by decide
-- (15)(b)(iii): or just before an acquisition of control.
example : lossReleased { loans with released := some .lossRestriction } = 20000000 := by decide
-- No reacquisition: allowed at once. An adventure in trade (land flipped and bought back by an affiliate): suspended.
example : lossNow { loans with substituted := false } = 20000000 := by decide
example : suspended { loans with kind := .adventure } = 20000000 := by decide

end Canteen.Tests.InventoryLossSuspension
