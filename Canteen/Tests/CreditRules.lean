import Canteen.ITA.S127.CreditRules

/-!
# Tests: section 127, the rest for businesses

Constructed examples.
-/

namespace Canteen.Tests.CreditRules

open Canteen Canteen.ITA Canteen.ITA.CreditRules

-- 127(1): British Columbia logging tax of $30,000 on $600,000 of logging income: lesser of $20,000 and $40,000.
def bc : Logging := { province := "BC", loggingTax := 30000_00, loggingIncome := 600000_00 }
example : bc.credit = 20000_00 := by decide
-- Quebec logging tax of $90,000 on $600,000: lesser of $60,000 and $40,000.
def qc : Logging := { province := "QC", loggingTax := 90000_00, loggingIncome := 600000_00 }
example : qc.credit = 40000_00 := by decide
-- Both, with $900,000 of adjusted taxable income: capped at $60,000.
example : loggingCredit [bc, qc] 900000_00 = 60000_00 := by decide

-- 127(9.01): a corporation with 15 years ended after 1997: 14 years; with 30: 20; with 8: 10.
example : carryForward 15 = 14 ∧ carryForward 30 = 20 ∧ carryForward 8 = 10 := by decide

-- 127(10.22), (10.23): two CCPCs associated only through 256(1.2)(a), with a shareholder in common and one not; the
-- Minister satisfied: not associated for the limit.
def pair : Pair := { only256_1_2a := true, commonShareholders := true, differingShareholder := true, notOtherwise := true, genuine := true }
example : pair.unassociated = true := by decide
-- The differing shareholder holds one share to meet (10.22): associated.
example : { pair with genuine := false }.unassociated = false := by decide

-- 127(10.31): a standalone CCPC that files the form.
example : revenueElection true false true = true ∧ revenueElection true true true = false := by decide

-- 127(11): a warehouse for finished goods is not a qualifying purpose; a grain elevator is.
example : Activity.storingFinishedGoods.qualifies = false ∧ Activity.storingGrain.qualifies = true := by decide

-- 127(11.2): equipment delivered on day 300, available for use on day 420: acquired on day 420.
example : acquiredFor127 300 420 = 420 := by decide

-- 127(11.4): an apprentice working for two related companies; the group designates OpCo.
example : apprenticeWages "OpCo" 30000_00 ["HoldCo"] (some "OpCo") = 30000_00 := by decide
example : apprenticeWages "HoldCo" 10000_00 ["OpCo"] (some "OpCo") = 0 := by decide
-- No related employer: computed normally.
example : apprenticeWages "OpCo" 30000_00 [] none = 30000_00 := by decide

example : (explain [bc, qc] 900000_00).conclusion = true := by decide

end Canteen.Tests.CreditRules
