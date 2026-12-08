import Canteen.ITA.S127.RefundAssociation

/-!
# Tests: 127.1(2.1) to (2.3)

Constructed examples.
-/

namespace Canteen.Tests.RefundAssociation

open Canteen Canteen.ITA Canteen.ITA.RefundAssociation

-- A research CCPC associated with a sister company only because an investor holds an option on its shares, with an
-- outside angel investor in one of them, the Minister satisfied: not associated for the refund, so only its own
-- $5,000,000 of taxable capital counts toward the expenditure limit, not the sister's $20,000,000.
def labs : Pair :=
  { associatedOnlyBy256_1_2a := true, differingShareholder := true, ministerNotOtherwise := true,
    ministerNotForPurpose := true }
example : labs.dissociated = true ∧ labs.countedCapital 5000000_00 20000000_00 = 5000000_00 := by decide
-- The angel was brought in to meet the rule: associated, $25,000,000 counts.
example : ({ labs with ministerNotForPurpose := false } : Pair).countedCapital 5000000_00 20000000_00 =
    25000000_00 := by decide
-- Identical shareholders: associated.
example : ({ labs with differingShareholder := false } : Pair).associatedForRefund = true := by decide
-- Associated by common control too: associated.
example : ({ labs with associatedOnlyBy256_1_2a := false } : Pair).associatedForRefund = true := by decide

example : (explain labs).conclusion = true := by decide

end Canteen.Tests.RefundAssociation
