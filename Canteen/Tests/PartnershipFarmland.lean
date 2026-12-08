import Canteen.ITA.S101.PartnershipFarmland

/-!
# Tests: section 101

Constructed examples.
-/

namespace Canteen.Tests.PartnershipFarmland

open Canteen Canteen.ITA Canteen.ITA.PartnershipFarmland

-- A dentist is a half partner in a hobby farm partnership. Year 1: $8,000 of the dentist's farming loss was restricted
-- by section 31; the partnership's property taxes and land interest of $20,000 were in its $24,000 loss, half of it the
-- dentist's ($12,000): (c) allows $10,000, so $8,000 counts.
def y1 : Year := { restricted := 8000_00, taxesAndInterest := 20000_00, memberLoss := 12000_00,
                   partnershipLoss := 24000_00 }
-- Year 2: $6,000 restricted, $2,000 of it since deducted against farm income under 111(1)(c): $4,000 counts.
def y2 : Year := { restricted := 6000_00, deducted := 2000_00, taxesAndInterest := 20000_00, memberLoss := 10000_00,
                   partnershipLoss := 20000_00 }
-- Year 3, when the land is sold: $5,000 restricted; (c) allows $8,000.
def y3 : Year := { restricted := 5000_00, taxesAndInterest := 16000_00, memberLoss := 9000_00,
                   partnershipLoss := 18000_00 }
example : y1.eligible = 8000_00 ∧ y2.eligible = 4000_00 ∧ y3.eligible = 5000_00 := by decide

-- A $20,000 taxable capital gain: all $17,000 counts and half, $8,500, is deducted.
example : deduction [y1, y2, y3] 20000_00 = 8500_00 := by decide
-- A $6,000 taxable capital gain: only $12,000 counts (earlier years first), and the deduction equals the gain.
example : capped 12000_00 [8000_00, 4000_00, 5000_00] = [8000_00, 4000_00, 0] := by decide
example : deduction [y1, y2, y3] 6000_00 = 6000_00 := by decide

-- (c): a restricted loss from operating costs rather than taxes and interest does not count.
example : ({ y1 with taxesAndInterest := 0 } : Year).eligible = 0 := by decide

example : (explain [y1, y2, y3] 20000_00).conclusion = true := by decide

end Canteen.Tests.PartnershipFarmland
