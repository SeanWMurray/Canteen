import Canteen.ITA.S212.NonResidentSurplusStripping

/-!
# Tests: shares sold by a non-resident to a non-arm's length Canadian corporation (212.1)

USco, a non-resident corporation, owns all of Canco: shares worth $1,000,000 with $100 of paid-up capital. It
sells them to Holdco, a Canadian corporation it owns, for a $1,000,000 note. Constructed examples.
-/

namespace Canteen.Tests.NonResidentSurplusStripping

open Canteen Canteen.ITA Canteen.ITA.NonResidentSurplusStripping

def sale : Facts := { notArmsLength := .fact true, vendorCorporation := true, pucSubject := 10000, value := 100000000, nonShare := some 100000000, rate := 5 }

-- (1.1)(a)(ii): $999,900 is a dividend from Holdco to USco; at a 5% treaty rate, $49,995 of Part XIII tax.
example : dividend sale = 99990000 ∧ payer sale = .purchaser ∧ partXIII sale = 4999500 := by decide
-- For Holdco shares instead, adding $1,000,000 of paid-up capital: no dividend, and (1.1)(b) grinds it to $100.
def forShares : Facts := { sale with nonShare := some 0, classes := [⟨"common", 100000000⟩] }
example : dividend forShares = 0 ∧ pucReduction forShares ⟨"common", 100000000⟩ = 99990000 := by decide
-- (1.2): no consideration at all, and Holdco's shares rise in value by only $300,000: $700,000 is deemed received.
example : dividend { sale with nonShare := none, purchaserValueIncrease := 30000000 } = 69990000 := by decide
-- A $400,000 note and shares with $600,000 of paid-up capital: a $399,900 dividend, and the shares' paid-up capital
-- ground down to nil.
def mixed : Facts := { sale with nonShare := some 40000000, classes := [⟨"common", 60000000⟩] }
example : dividend mixed = 39990000 ∧ pucReduction mixed ⟨"common", 60000000⟩ = 60000000 := by decide
-- (1.1)(a)(i): Holdco controlled USco immediately before: the dividend is Canco's.
example : payer { sale with purchaserControlsVendor := true, nonResidentShareholder := true } = .subject := by decide
-- (4): Holdco controls USco, and no non-resident not at arm's length holds Holdco's shares: no dividend.
example : dividend { sale with purchaserControlsVendor := true } = 0 := by decide
-- (3)(a): an arm's length vendor in a group of fewer than six controlling both: caught.
example : dividend { sale with notArmsLength := .fact false, smallGroup := true } = 99990000 := by decide
-- Truly at arm's length: none.
example : dividend { sale with notArmsLength := .fact false } = 0 := by decide

end Canteen.Tests.NonResidentSurplusStripping
