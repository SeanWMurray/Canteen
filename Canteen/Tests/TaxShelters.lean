import Canteen.ITA.S237_1.TaxShelters

/-!
# Tests: 237.1

Constructed examples.
-/

namespace Canteen.Tests.TaxShelters

open Canteen Canteen.ITA Canteen.ITA.TaxShelters

-- 237.1(1): a film partnership unit costing $100,000, marketed as producing $40,000, $35,000 and $30,000 of losses in
-- its first three years: $105,000 by year 3 equals or exceeds its cost: a tax shelter.
def film : List YearRep := [⟨40000_00, 0, 100000_00⟩, ⟨35000_00, 0, 100000_00⟩, ⟨30000_00, 0, 100000_00⟩]
example : taxShelter (.property false) film 0 = true := by decide
-- Only $90,000 represented: not; unless $15,000 of prescribed benefits (a guaranteed buy-back) are expected.
def film2 : List YearRep := [⟨40000_00, 0, 100000_00⟩, ⟨30000_00, 0, 100000_00⟩, ⟨20000_00, 0, 100000_00⟩]
example : taxShelter (.property false) film2 0 = false ∧ taxShelter (.property false) film2 15000_00 = true := by decide
-- A represented investment tax credit counts as another amount.
example : taxShelter (.property false) [⟨60000_00, 45000_00, 100000_00⟩] 0 = true := by decide
-- Flow-through shares: never; a leveraged donation (limited-recourse debt): always.
example : taxShelter (.property true) film 0 = false ∧ taxShelter .limitedRecourseGift [] 0 = true := by decide
-- A buy-low donate-high art program: art bought for $1,000, represented as giving a $3,000 donation credit and
-- deduction: a tax shelter.
example : taxShelter .giftOfProperty [⟨0, 3000_00, 1000_00⟩] 0 = true := by decide

-- Promoters: a broker selling units in the course of business.
example : promoter true true false false = true ∧ promoter false true false false = false := by decide

-- (4): number issued for 2026, sold in 2026: permitted; in 2027: not.
example : salePermitted true 2026 2026 = true ∧ salePermitted true 2026 2027 = false := by decide
-- (5): a Spanish-language statement carries both legends.
example : legends false false = [.english, .french] ∧ legends true false = [.english] := by decide

-- (6), (6.1): an investor's $40,000 loss without the form, or while the promoter's penalty is unpaid: nothing.
example : claimable true false 40000_00 = 40000_00 ∧ claimable false false 40000_00 = 0 ∧ claimable true true 40000_00 = 0 := by decide

-- (7.1), (7.2): the 2025 return is due day 59 of 2026 (day 424), or 30 days after discontinuing on day 380 (day 410).
example : returnDue 424 none = 424 ∧ returnDue 424 (some 380) = 410 := by decide

-- (7.4): $2,000,000 raised before the number: $500,000; $1,000 raised: $500.
example : earlySalePenalty 2000000_00 0 = 500000_00 ∧ earlySalePenalty 1000_00 0 = 500_00 := by decide
-- A gifting arrangement representing $6,000,000 of donations for $2,000,000: $1,500,000.
example : earlySalePenalty 2000000_00 6000000_00 = 1500000_00 := by decide
-- (7.5): $400,000 unreported: $100,000.
example : unreportedPenalty 400000_00 0 = 100000_00 := by decide

example : (explain (.property false) film 0).conclusion = true := by decide

end Canteen.Tests.TaxShelters
