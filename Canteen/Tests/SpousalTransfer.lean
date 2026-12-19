import Canteen.ITA.S118_8.SpousalTransfer

/-!
# Tests: transfer of unused credits from a spouse or common-law partner (118.8)

Constructed examples, in credit dollars (after the 15% rate).
-/

namespace Canteen.Tests.SpousalTransfer

open Canteen Canteen.ITA Canteen.ITA.SpousalTransfer

-- George, 70, has $1,300 of age and pension credits and $1,400 of disability credit; his only income leaves $900 of tax
-- after his basic and disability credits. He needs $900, so $1,800 passes to his wife.
def george : Spouse := { transferable := 270000, taxBefore := 90000 }
example : spouseUse george = 90000 := by decide
example : transfer false george = 180000 := by decide

-- A student spouse with no tax transfers her $750 tuition transfer and nothing else is needed.
def student : Spouse := { tuitionTransferred := 75000, transferable := 0, taxBefore := 0 }
example : transfer false student = 75000 := by decide

-- If George's own tuition credit of $300 absorbs some of his tax, that part comes off what he needs first.
def georgeStudying : Spouse := { george with ownTuition := 30000, taxAfter := 30000 }
example : transfer false georgeStudying = 210000 := by decide

-- Separated since June because the marriage broke down: nothing.
example : transfer true george = 0 := by decide

example : (explain false george).conclusion = true := by decide
