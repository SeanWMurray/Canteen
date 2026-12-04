import Canteen.ITA.S160.TransfereeLiability

/-!
# Tests: transferee liability, 160 and 160.01

Constructed examples.
-/

namespace Canteen.Tests.TransfereeLiability

open Canteen Canteen.ITA Canteen.ITA.TransfereeLiability

-- A corporation owing $80,000 of tax moves $200,000 of cash to its shareholder's holding company for a $50,000 note.
def strip : Transfer :=
  { related := true, propertyValue := 20000000, considerationValue := 5000000, transferorDebts := 8000000 }
example : strip.excess = 15000000 ∧ strip.liability = 8000000 := by decide
-- Owing $200,000: liable for the $150,000 shortfall in value.
example : ({ strip with transferorDebts := 20000000 } : Transfer).liability = 15000000 := by decide
-- A sale at arm's length: none; (5)(a): an arm's length buyer made non-arm's length in the series to avoid liability.
example : ({ strip with related := false } : Transfer).liability = 0 ∧
    ({ strip with related := false, avoidance := true } : Transfer).liability = 8000000 := by decide
-- Fair value received: none.
example : ({ strip with considerationValue := 20000000 } : Transfer).liability = 0 := by decide
-- (5)(c): $200,000 of preferred shares given for the cash, cancelled later in the series with no substitute: the whole
-- $200,000 is the excess.
def cancelled : Transfer :=
  { strip with considerationValue := 20000000, lowestConsideration := some 0, transferorDebts := 30000000 }
example : cancelled.liability = 20000000 := by decide
-- (5)(b): $50,000 of tax on a sale planned after the transfer, avoided by it, is counted.
def planned : Transfer := { strip with futureDebts := 5000000, futureAvoidance := true }
example : planned.liability = 13000000 := by decide
-- (4): to a separated spouse under a written agreement: none.
example : ({ strip with separation := true } : Transfer).liability = 0 := by decide
-- (1)(d): attributed tax.
example : ({ strip with attributedTax := 300000 } : Transfer).attributed = 300000 := by decide

-- (3): the corporation pays $30,000 of its $80,000: the holding company still owes $50,000.
example : remaining strip 0 3000000 = 5000000 := by decide
-- Owing $200,000, with $150,000 joint: the corporation's $30,000 payment does not help the transferee; the transferee's
-- own $20,000 does.
def big : Transfer := { strip with transferorDebts := 20000000 }
example : remaining big 0 3000000 = 15000000 ∧ remaining big 2000000 0 = 13000000 := by decide

-- 160.01: a planner knowingly designed a $300,000 avoidance and was paid $20,000: the lesser of $150,000 and $120,000.
example : penalty 30000000 2000000 true false = 12000000 := by decide
-- Clerical services only, or not knowing: none.
example : penalty 30000000 2000000 true true = 0 ∧ penalty 30000000 2000000 false false = 0 := by decide

example : (explain strip).conclusion = true := by decide

end Canteen.Tests.TransfereeLiability
