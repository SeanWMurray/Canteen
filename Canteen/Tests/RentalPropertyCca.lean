import Canteen.ITA.S13.RentalPropertyCca

/-!
# Tests: capital cost allowance on rental property, ITR 1100(11) to (14.2), 1101(1ac)

A landlord with $30,000 of rental income from one building and a $5,000 rental loss on another, and $40,000 of capital
cost allowance available. Constructed examples.
-/

namespace Canteen.Tests.RentalPropertyCca

open Canteen Canteen.ITA Canteen.ITA.RentalPropertyCca

def landlord : Facts := { ccaOtherwise := 4000000, rentalIncomes := 3000000, rentalLosses := 500000 }

-- 1100(11): only $25,000, bringing the net rental income to nil, not a loss.
example : allowed landlord = 2500000 ∧ netRental landlord = 0 := by decide
-- (12): a real estate corporation claims all $40,000 …
example : allowed { landlord with realEstateCorporation := true } = 4000000 := by decide
-- … but (13) not on a leasehold building leased to the landowner.
example : allowed { landlord with realEstateCorporation := true, leaseholdToLandowner := true } = 2500000 := by decide
-- (14), (14.2): an apartment building is rental property; a hotel a corporation actively runs is not.
example : rentalProperty true true false = true ∧ rentalProperty true true true = false := by decide
-- 1101(1ac): a $600,000 rental building is its own class; a $40,000 one is not.
example : separateClass true 60000000 = true ∧ separateClass true 4000000 = false := by decide

end Canteen.Tests.RentalPropertyCca
