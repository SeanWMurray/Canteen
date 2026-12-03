import Canteen.ITA.S127.ResearchCreditRecapture

/-!
# Tests: recapture of SR&ED investment tax credits, 127(27) to (35)

Constructed examples.
-/

namespace Canteen.Tests.ResearchCreditRecapture

open Canteen Canteen.ITA Canteen.ITA.ResearchCreditRecapture

-- A CCPC bought $100,000 of lab equipment and earned a 35% credit ($35,000). Three years later it sells it at arm's
-- length for $60,000: $21,000 recaptured.
example : ({ credit := 3500000, rateBp := 3500, yearsSince := 3, armsLengthSale := true, proceeds := 6000000 } : Event).recapture = 2100000 := by decide
-- Converted to commercial production, worth $120,000: the whole $35,000.
example : ({ credit := 3500000, rateBp := 3500, yearsSince := 3, armsLengthSale := false, fairMarketValue := 12000000 } : Event).recapture = 3500000 := by
  decide
-- First term shared-use equipment sold for $60,000: 35% of 25% of it, $5,250.
example : ({ credit := 3500000, rateBp := 3500, yearsSince := 3, armsLengthSale := true, proceeds := 6000000, sharedUse := .firstTerm } : Event).recapture = 525000 := by
  decide
-- Built into a prototype sold for $200,000: the whole credit.
example : ({ credit := 3500000, rateBp := 3500, yearsSince := 3, armsLengthSale := true, proceeds := 20000000, incorporated := true } : Event).recapture = 3500000 := by
  decide
-- Eleven years on: nothing. Sold to a related corporation for its own SR&ED (33): nothing.
example : ({ credit := 3500000, rateBp := 3500, yearsSince := 11, armsLengthSale := true, proceeds := 6000000 } : Event).recapture = 0 := by decide
example : ({ credit := 3500000, rateBp := 3500, yearsSince := 3, armsLengthSale := false, fairMarketValue := 6000000, toRelatedResearcher := true } : Event).recapture = 0 := by
  decide

-- (29): a $15,000 credit (15%) transferred to the parent under 127(13); sold for $60,000: $9,000.
example : transferorRecapture 1500000 1500 6000000 0 = 900000 := by decide
-- (34): the related researcher later sells it at arm's length for $60,000, within the original user's 10 years: $21,000.
example : purchaserRecapture 3500000 3500 6000000 true = 2100000 ∧ purchaserRecapture 3500000 3500 6000000 false = 0 := by decide
-- (28), (30): a partnership with a $10,000 credit and $3,000 recaptured: $7,000 left; with $1,000 and $3,000, a member
-- with half adds $1,000 to its tax.
example : partnership 1000000 300000 5000 = (700000, 0) ∧ partnership 100000 300000 5000 = (0, 100000) := by decide

end Canteen.Tests.ResearchCreditRecapture
