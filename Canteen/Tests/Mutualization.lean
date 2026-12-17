import Canteen.ITA.S139.Mutualization

/-!
# Tests: insurers buying their shares on mutualization (section 139)

Constructed examples.
-/

namespace Canteen.Tests.Mutualization

open Canteen Canteen.ITA Canteen.ITA.Mutualization

-- A federal mutual conversion: the insurer pays $50,000,000 for all 1,000,000 shares (paid-up capital $5,000,000);
-- Ms. A holds 10,000 shares with an adjusted cost base of $60,000.
def shares : Redemption.Facts := { description := "Insurer common shares", amountPaid := 5000000000,
                                   paidUpCapital := 500000000, sharesRedeemed := 1000000, sharesHeld := 10000,
                                   adjustedCostBase := 6000000 }
def conversion : Purchase := { shares }
-- No dividend: her whole $500,000 is proceeds, a $440,000 capital gain.
example : conversion.dividend = 0 := by decide
example : conversion.proceeds = 50000000 := by decide
example : conversion.disposition.gain = 44000000 := by decide
-- An ordinary buyback of the same shares: a $450,000 deemed dividend and $50,000 of proceeds.
def buyback : Purchase := { shares, mutualization := false }
example : buyback.dividend = 45000000 := by decide
example : buyback.proceeds = 5000000 := by decide
-- No section 15 benefit, and nothing deemed paid to shareholders for 138(7), on the mutualization.
example : conversion.benefit 100000 = 0 ∧ conversion.paidToShareholders 100000 = 0 := by decide
example : buyback.benefit 100000 = 100000 := by decide

#guard (explain conversion).conclusion
#guard !(explain buyback).conclusion
