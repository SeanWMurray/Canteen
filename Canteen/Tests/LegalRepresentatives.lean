import Canteen.ITA.S159.LegalRepresentatives

/-!
# Tests: a legal representative's liability, and the clearance certificate (159(1) to (3.1))

Constructed examples.
-/

namespace Canteen.Tests.LegalRepresentatives

open Canteen Canteen.ITA Canteen.ITA.LegalRepresentatives

-- A liquidator holds $500,000 of a wound-up corporation's property; the corporation owes $120,000 of tax. The liquidator
-- is jointly liable for $120,000.
def liq : Facts := { taxpayerOwes := 12000000, holds := 50000000 }
example : jointLiability liq = 12000000 ∧ personalLiability liq = 0 := by decide
-- It pays $500,000 to the shareholders without a clearance certificate: personally liable for the $120,000.
def paidOut : Facts := { liq with distributed := 50000000 }
example : personalLiability paidOut = 12000000 := by decide
example : (explain paidOut).conclusion = true := by decide
-- It distributed only $80,000 before stopping: liable for $80,000.
example : personalLiability { liq with distributed := 8000000 } = 8000000 := by decide
-- With a certificate: nothing.
example : personalLiability { paidOut with certificate := true } = 0 := by decide
-- (2)(b): the liquidator's own liability in that capacity (say $5,000 for unremitted source deductions) counts too.
example : personalLiability { paidOut with representativeOwes := 500000 } = 12500000 := by decide
-- (3.1): the liquidator appropriates $30,000 to itself: a distribution.
example : personalLiability { liq with distributed := 3000000 } = 3000000 := by decide
-- A trustee in bankruptcy needs no certificate.
example : personalLiability { paidOut with trusteeInBankruptcy := true } = 0 := by decide
-- Holding only $50,000: the joint liability is $50,000.
example : jointLiability { liq with holds := 5000000 } = 5000000 := by decide

end Canteen.Tests.LegalRepresentatives
