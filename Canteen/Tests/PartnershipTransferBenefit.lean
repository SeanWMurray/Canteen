import Canteen.ITA.S97.PartnershipTransferBenefit

/-!
# Tests: 97(2) with 85(1)(e.2), and eligible derivatives

Constructed examples.
-/

namespace Canteen.Tests.PartnershipTransferBenefit

open Canteen Canteen.ITA Canteen.ITA.PartnershipTransferBenefit

-- A father transfers land worth $1,000,000 (cost $200,000) to a partnership with his daughter, electing at $200,000,
-- for an interest worth $400,000: $600,000 of value shifts to her. (e.2) raises his proceeds to $800,000, a $600,000
-- gain, and 97(2)(b) adds the $800,000 to the cost of his interest.
def land : TransferToPartnership.Facts := { description := "land", fairMarketValue := 1000000_00,
                                            costAmount := 200000_00, agreed := 200000_00 }
def gift : Facts := { transfer := land, considerationValue := 400000_00, benefit := true }
example : before gift = 200000_00 ∧ excess gift = 600000_00 ∧ proceeds gift = 800000_00 := by decide
example : interestCostChange gift = 800000_00 := by decide
-- Only $100,000 of the excess is a benefit he meant to confer (the rest a bad bargain): proceeds $300,000.
example : proceeds { gift with benefitPart := some 100000_00 } = 300000_00 := by decide
-- No benefit: the election stands.
example : proceeds { gift with benefit := false } = 200000_00 := by decide
-- Fair consideration: no excess.
example : proceeds { gift with considerationValue := 1000000_00 } = 200000_00 := by decide

-- A dealer that marks its derivatives to market cannot roll a swap into the partnership: it goes at value.
def swap : Facts := { transfer := { description := "swap", fairMarketValue := 50000_00, costAmount := 0, agreed := 0 },
                      markedDerivative := true, considerationValue := 50000_00 }
example : proceeds swap = 50000_00 ∧ interestCostChange swap = 0 := by decide

example : (explain gift).conclusion = true := by decide

end Canteen.Tests.PartnershipTransferBenefit
