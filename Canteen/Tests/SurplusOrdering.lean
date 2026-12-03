import Canteen.ITA.Reg5900.SurplusOrdering

/-!
# Tests: the surplus a foreign affiliate's dividend is paid from, ITR 5900(1), 5901

Constructed examples, in thousands of dollars (× 100,000 cents).
-/

namespace Canteen.Tests.SurplusOrdering

open Canteen Canteen.ITA Canteen.ITA.SurplusOrdering

-- 5901(1): $100k exempt and $50k taxable surplus; a $120k dividend: $100k exempt, $20k taxable.
example : parts { exempt := 10000000, taxable := 5000000 } 12000000 = ⟨10000000, 0, 2000000, 0⟩ := by decide
-- A $200k dividend: the last $50k is pre-acquisition surplus.
example : parts { exempt := 10000000, taxable := 5000000 } 20000000 = ⟨10000000, 0, 5000000, 5000000⟩ := by decide
-- (a): a $30k taxable deficit reduces the exempt surplus available to $70k; (a.1)(C): exempt surplus absorbs that
-- deficit, so the $40k hybrid surplus is all available.
example : parts { exempt := 10000000, hybrid := 4000000, taxable := -3000000 } 20000000 = ⟨7000000, 4000000, 0, 9000000⟩ := by decide
-- (b)(B): a $50k exempt deficit, $30k hybrid surplus and $80k taxable surplus: nothing exempt; the hybrid surplus is
-- swallowed by the deficit; taxable surplus is available net of the $20k of deficit left: $60k; $40k pre-acquisition.
example : parts { exempt := -5000000, hybrid := 3000000, taxable := 8000000 } 10000000 = ⟨0, 0, 6000000, 4000000⟩ := by decide
-- 5901(1.1): $50k each of hybrid and taxable surplus, a $60k dividend: hybrid first by default; taxable first if elected.
example : parts { hybrid := 5000000, taxable := 5000000 } 6000000 = ⟨0, 5000000, 1000000, 0⟩ := by decide
example : parts { hybrid := 5000000, taxable := 5000000 } 6000000 true = ⟨0, 1000000, 5000000, 0⟩ := by decide
-- 5901(2)(a): a $100k dividend 200 days into a year that started with no surplus but earned $70k of exempt earnings:
-- $70k exempt, $30k pre-acquisition; paid within 90 days, all pre-acquisition.
example : latePaid {} { exempt := 7000000 } 10000000 200 = ⟨7000000, 0, 0, 3000000⟩ := by decide
example : latePaid {} { exempt := 7000000 } 10000000 60 = ⟨0, 0, 0, 10000000⟩ := by decide
-- 5901(2)(b): elected out of pre-acquisition surplus.
example : electPreAcquisition 10000000 = ⟨0, 0, 0, 10000000⟩ := by decide
-- 5900(1): a 25% shareholder's share of a $100k dividend split $60k/$30k/$10k (rounded down).
example : share ⟨6000000, 0, 3000000, 1000000⟩ 2500000 10000000 = ⟨1500000, 0, 750000, 250000⟩ := by decide

end Canteen.Tests.SurplusOrdering
