import Canteen.ITA.S212.DeemedResidence

/-!
# Tests: partnerships, non-residents and foreign banks under Part XIII, 212(13.1) to (13.3)

Constructed examples.
-/

namespace Canteen.Tests.DeemedResidence

open Canteen Canteen.ITA Canteen.ITA.Withholding Canteen.ITA.DeemedResidence

def interest : Payment := { description := "interest to a related lender", kind := .interest, amount := 10000000,
                            nonArmsLength := true }

-- 212(13.1)(a): a partnership pays $100,000 of interest to a related non-resident lender; $60,000 is deductible in
-- computing its income from Canada: Part XIII on that portion, $15,000 (or $6,000 at a 10% treaty rate).
example : partXIII (.partnership 6000000) .nonResident interest = 1500000 := by decide
example : partXIII (.partnership 6000000) .nonResident { interest with treatyRate := some 10 } = 600000 := by decide

-- 212(13.1)(b): a Canadian corporation's $10,000 dividend to a foreign partnership bears $2,500; to a Canadian
-- partnership, nothing.
def dividend : Payment := { description := "dividend", kind := .dividend, amount := 1000000 }
example : partXIII .resident .otherPartnership dividend = 250000 ∧ partXIII .resident .canadianPartnership dividend = 0 :=
  by decide

-- 212(13.2): a non-resident with a Canadian branch pays $100,000 of related-party interest, all deductible against its
-- branch income: $25,000. If the branch is a treaty-protected business, nothing.
example : partXIII (.nonResident 10000000) .nonResident interest = 2500000 := by decide
example : partXIII (.nonResident 0) .nonResident interest = 0 := by decide
-- Paid to a resident, nothing.
example : partXIII (.nonResident 10000000) .resident interest = 0 := by decide

-- 212(13.3): an authorized foreign bank's related-party interest from its Canadian banking business bears Part XIII;
-- from its business elsewhere, not; interest paid to it for its Canadian banking business is not taxed.
example : partXIII (.foreignBank true) .nonResident interest = 2500000 ∧ partXIII (.foreignBank false) .nonResident interest = 0 :=
  by decide
example : partXIII .resident (.foreignBank true) interest = 0 ∧ partXIII .resident (.foreignBank false) interest = 2500000 :=
  by decide

end Canteen.Tests.DeemedResidence
