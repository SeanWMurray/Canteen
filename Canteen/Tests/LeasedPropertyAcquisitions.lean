import Canteen.ITA.S13.LeasedPropertyAcquisitions

/-!
# Tests: reclassification and leased property, 13(5) to (5.4)

Constructed examples.
-/

namespace Canteen.Tests.LeasedPropertyAcquisitions

open Canteen Canteen.ITA Canteen.ITA.LeasedPropertyAcquisitions

-- 13(5): $100,000 of property moves out of a class with $60,000 of undepreciated capital cost; alone it would have had
-- $30,000 of allowance: $40,000 of depreciation moves, leaving the old class at nil.
example : transferredDepreciation 10000000 6000000 3000000 = 4000000 ∧ oldUccAfter 10000000 6000000 3000000 = 0 := by decide
-- Had it had $50,000 alone, $50,000 moves, leaving $10,000.
example : transferredDepreciation 10000000 6000000 5000000 = 5000000 ∧ oldUccAfter 10000000 6000000 5000000 = 1000000 := by decide

-- 13(5.1): a tenant with an $80,000 leasehold interest, $30,000 claimed, buys the building: proceeds $50,000; the
-- building's cost rises $80,000, its class's depreciation $30,000.
example : (⟨8000000, 3000000⟩ : Leasehold).proceeds = 5000000 ∧ (⟨8000000, 3000000⟩ : Leasehold).addedCost = 8000000 := by decide

-- 13(5.2): a lessee that deducted $150,000 of rent buys for $200,000 equipment worth $500,000: cost $350,000, $150,000
-- of it already depreciated.
example : (⟨20000000, 50000000, 15000000⟩ : Purchase).deemedCost = 35000000 ∧ (⟨20000000, 50000000, 15000000⟩ : Purchase).addedDepreciation = 15000000 := by
  decide
-- With $400,000 of rent, the cost is capped at its $500,000 value.
example : (⟨20000000, 50000000, 40000000⟩ : Purchase).deemedCost = 50000000 := by decide
-- Bought at fair market value: unchanged.
example : (⟨50000000, 50000000, 40000000⟩ : Purchase).deemedCost = 50000000 ∧ (⟨50000000, 50000000, 40000000⟩ : Purchase).addedDepreciation = 0 := by
  decide

-- 13(5.3): a purchase option that cost $5,000 sold for $30,000: $25,000 of recapture.
example : optionRecapture 3000000 500000 = 2500000 := by decide
-- 13(5.4): the lessor's property, rented for $120,000 by a related lessee and worth $900,000 against an $800,000 capital
-- cost: $100,000 added to its capital cost and depreciation.
example : lessorAddition 12000000 90000000 80000000 = 10000000 := by decide

end Canteen.Tests.LeasedPropertyAcquisitions
