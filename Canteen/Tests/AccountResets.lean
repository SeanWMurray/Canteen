import Canteen.ITA.S89.AccountResets

/-!
# Tests: the rest of section 89

Constructed examples.
-/

namespace Canteen.Tests.AccountResets

open Canteen Canteen.ITA Canteen.ITA.AccountResets

-- (1.1): a US-controlled private corporation with a $200,000 capital dividend account is bought by Canadians: the
-- account is reset; a $10,000 gain at the time survives.
example : afterReset (.becomesCcpc false) 200000_00 10000_00 = 10000_00 := by decide
-- It became a CCPC only because its shareholders moved to Canada: no reset.
example : afterReset (.becomesCcpc true) 200000_00 10000_00 = 210000_00 := by decide
-- (1.2): ceasing to be exempt: nil.
example : afterReset .ceasesExempt 200000_00 10000_00 = 0 := by decide

-- (2)(a): a 1982 policy with a prescribed premium paid in 1990 loses its status.
example : grandfathered true true = false ∧ grandfathered true false = true := by decide
-- (2)(b): an amalgamated corporation inherits its predecessor's start.
example : beneficiarySince 9000 (some 1000) = 1000 ∧ beneficiarySince 9000 none = 9000 := by decide

-- (3): common and preferred dividends payable the same day; the corporation designates preferred first, on time.
example : payableOrder (some ["preferred", "common"]) 100 180 ["common", "preferred"] = ["preferred", "common"] := by
  decide
-- Designated late: the Minister's order.
example : payableOrder (some ["preferred", "common"]) 200 180 ["common", "preferred"] = ["common", "preferred"] := by
  decide

-- (7): $400,000 and $300,000 of full rate taxable income, $50,000 of connected dividends deducted, $200,000 of taxable
-- dividends paid: 252,000 + 189,000 + 50,000 − 200,000 = $291,000.
def ccpc : Opening2006 :=
  { ccpcThroughout := true, fullRate01to03 := 400000_00, fullRate04to05 := 300000_00, connected := 50000_00,
    dividendsPaid := 200000_00 }
example : ccpc.pool = some 291000_00 := by decide
-- Dividends exceeding A: nil.
example : { ccpc with dividendsPaid := 600000_00 }.pool = some 0 := by decide
-- Not a CCPC throughout 2006: (7) does not apply.
example : { ccpc with ccpcThroughout := false }.pool = none := by decide

-- (12), (13): an election, a timely revocation, then a new election without the Minister's consent (invalid), then one
-- with consent and conditions met (valid).
def elect : Change := { revocation := false, filedOn := 100, dueDate := 180 }
def revoke : Change := { revocation := true, filedOn := 500, dueDate := 545 }
def again : Change := { revocation := false, filedOn := 900, dueDate := 910 }
def consented : Change := { again with ministerConsents := true, conditionsMet := true }
example : validity false [elect, revoke, again, consented] = [true, true, false, true] := by decide
-- A revocation filed after the filing-due date: invalid.
example : validity false [elect, { revoke with filedOn := 600 }] = [true, false] := by decide

-- (14.1): two years late, the Minister considers it just and equitable: deemed on time; four years: not.
example : lateDesignationOk 730 true false = true ∧ lateDesignationOk 1460 true false = false := by decide
-- (14.2): four years late, arising from the ERDTOH (a)(iii) addition: allowed.
example : lateDesignationOk 1460 true true = true := by decide

example : (explain ccpc).conclusion = true := by decide

end Canteen.Tests.AccountResets
