import Canteen.ITA.S253_1.LimitedPartnerRules

/-!
# Tests: 253.1(1), (2), 100(1.2), 85(1.3)

Constructed examples.
-/

namespace Canteen.Tests.LimitedPartnerRules

open Canteen Canteen.ITA Canteen.ITA.LimitedPartnerRules

-- 253.1(1): a mutual fund trust as a limited partner in a real estate partnership: not carrying on its business.
example : notCarryingOn true = true ∧ notCarryingOn false = false := by decide
-- (2): a charity with a 15% limited partnership interest, at arm's length with the general partner: not carrying on
-- business; 25%: it is.
example : charityNotCarryingOn true true 1500 = true ∧ charityNotCarryingOn true true 2500 = false := by decide

-- 100(1.2): a partner selling its interest to a partnership 8% of which is held by a pension fund: 100(1) does not
-- apply; 30%: it does; to a discretionary trust: it does.
example : section100Applies 800 false = false ∧ section100Applies 3000 false = true ∧ section100Applies 800 true = true :=
  by decide

-- 85(1.3): a subsidiary owned by the taxpayer and its wholly owned holding company, with a director's qualifying share:
-- wholly owned; one share held by an outsider: not.
example : whollyOwned [.taxpayer, .whollyOwned, .directorQualifying] = true := by decide
example : whollyOwned [.taxpayer, .other] = false ∧ whollyOwned [.directorQualifying] = false := by decide

example : (explain 3000 false).conclusion = true := by decide

end Canteen.Tests.LimitedPartnerRules
