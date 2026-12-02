import Canteen.ITA.S247.TransferPricing

/-!
# Tests: transfer pricing, 247

A Canadian subsidiary with $50 million of gross revenue pays its foreign parent management fees $8 million above an arm's
length price. Constructed examples.
-/

namespace Canteen.Tests.TransferPricing

open Canteen Canteen.ITA Canteen.ITA.TransferPricing

def fees : Transaction := { counterparty := "Parent", kind := .income, increase := 800000000 }
def canco : Facts := { transactions := [fees], grossRevenue := 5000000000, withholdingBp := 500 }

-- (3): $8 million over the $5 million threshold (10% of revenue): a $800,000 penalty.
example : threshold canco = 500000000 ∧ netAdjustment canco = 800000000 ∧ penalty canco = 80000000 := by decide
-- (4): documented reasonable efforts (judged) protect it; undocumented, they do not.
def documented : Facts := { canco with transactions := [{ fees with reasonableEfforts := .judged "J-TP-1" true, documented := true }] }
example : penalty documented = 0 ∧ (explain documented).reliesOn = ["J-TP-1"] := by decide
example : penalty { canco with transactions := [{ fees with reasonableEfforts := .judged "J-TP-1" true }] } = 80000000 := by decide
-- A $4 million reduction of a share's cost counts at half.
example : adjustments { canco with transactions := [{ fees with kind := .capitalProperty, increase := 400000000 }] } = 200000000 := by decide
-- A $3 million downward adjustment on a documented transaction offsets: $5 million, not over the threshold …
def offset : Facts := { canco with transactions := [fees, { counterparty := "Parent", kind := .income, decrease := 300000000, reasonableEfforts := .fact true, documented := true }] }
example : netAdjustment offset = 500000000 ∧ penalty offset = 0 := by decide
-- … unless the Minister does not allow it (10).
example : penalty { offset with downwardAllowed := false } = 80000000 := by decide
-- (3)(b)(ii): a $500 million company's threshold is $10 million.
example : threshold { canco with grossRevenue := 50000000000 } = 1000000000 := by decide

-- (12): an $8 million dividend deemed paid to the parent; (13) $2 million repaid; Part XIII at 5%.
example : deemedDividend canco "Parent" = 800000000 := by decide
example : deemedDividend { canco with repatriated := [("Parent", 200000000)] } "Parent" = 600000000 := by decide
example : withholding { canco with repatriated := [("Parent", 200000000)] } "Parent" = 30000000 := by decide
-- Not for a controlled foreign affiliate.
example : deemedDividend { canco with transactions := [{ fees with controlledForeignAffiliate := true }] } "Parent" = 0 := by decide

end Canteen.Tests.TransferPricing
