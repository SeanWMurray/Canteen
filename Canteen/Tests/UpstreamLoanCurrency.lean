import Canteen.ITA.S39.UpstreamLoanCurrency

/-!
# Tests: currency gains and losses on repaying an upstream loan, 39(2.1) to (2.3)

Constructed examples.
-/

namespace Canteen.Tests.UpstreamLoanCurrency

open Canteen Canteen.ITA Canteen.ITA.UpstreamLoanCurrency

-- A Canadian parent repays a US dollar loan from its wholly-owned affiliate, at a $50,000 gain (the affiliate's mirror
-- loss): eliminated.
example : ({ amount := 5000000, mirror := 5000000, creditors := [{ entities := [{ relation := .borrower, participatingBp := 10000 }] }] } : Repayment).adjusted = 0 := by
  decide
-- The parent owns 60% of the affiliate; an unrelated Canadian corporation owns 40%: $30,000 of the gain is offset,
-- $20,000 remains.
example : ({ amount := 5000000, mirror := 5000000, creditors := [{ entities := [{ relation := .borrower, participatingBp := 6000 }, { relation := .other, participatingBp := 4000 }] }] } : Repayment).adjusted = 2000000 := by
  decide
-- A loss: the borrower is a wholly-owned subsidiary of the affiliate's Canadian parent (a qualifying entity under
-- (2.2)(a)(ii)): the $40,000 loss is eliminated.
example : ({ amount := 4000000, isLoss := true, mirror := 4000000, creditors := [{ entities := [{ relation := .whollyOwningParent, participatingBp := 10000 }] }] } : Repayment).adjusted = 0 := by
  decide
-- (ii): a creditor partnership, 70% held by a wholly-owned affiliate: $70,000 of the $100,000 gain offset.
example : ({ amount := 10000000, mirror := 10000000, creditors := [{ shareBp := 7000, entities := [{ relation := .borrower, participatingBp := 10000 }] }] } : Repayment).reduction = 7000000 := by
  decide
-- The creditor's mirror amount (in Canadian dollars) larger than the gain: the reduction stops at the gain.
example : ({ amount := 3000000, mirror := 5000000, creditors := [{ entities := [{ relation := .borrower, participatingBp := 10000 }] }] } : Repayment).reduction = 3000000 := by
  decide
-- (2.3): the pre-2019 election: no reduction.
example : ({ amount := 5000000, mirror := 5000000, creditors := [{ entities := [{ relation := .borrower, participatingBp := 10000 }] }], elected := true } : Repayment).adjusted = 5000000 := by
  decide

end Canteen.Tests.UpstreamLoanCurrency
