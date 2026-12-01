import Canteen.ITA.S110_6.DeductionDenials

/-!
# Tests: when the capital gains deduction is denied (110.6(6) to (9), (11))

A $500,000 deduction would otherwise be allowed. Constructed examples.
-/

namespace Canteen.Tests.DeductionDenials

open Canteen Canteen.ITA Canteen.ITA.DeductionDenials

example : allowed {} 50000000 = 50000000 := by decide
-- (7)(b): before the sale, a family member's shares were frozen into Opco for a fraction of their value (judged).
example : allowed { undervalueTransfer := .judged "J-110.6-7b" true } 50000000 = 0 ∧
    denial { undervalueTransfer := .judged "J-110.6-7b" true } = some "ITA 110.6(7)(b)" := by decide
-- (7)(a): a butterfly reorganization in the series.
example : denial { butterflyDividend := true } = some "ITA 110.6(7)(a)" := by decide
-- (8), (9): preferred shares paying 3% against an expected 5%: below 90%; the gain reflects the unpaid dividends (judged).
example : belowNinety 300 500 = true ∧ belowNinety 460 500 = false := by decide
example : allowed { dividendsWithheld := .judged "J-110.6-8" true } 50000000 = 0 := by decide
-- (6): an unreported gain, the Minister establishing gross negligence.
example : allowed { unreported := .judged "J-110.6-6" true } 50000000 = 0 := by decide
-- (11): a partnership interest structured for a larger share of gains than of income.
example : allowed { disproportionate := .judged "J-110.6-11" true } 50000000 = 0 := by decide

end Canteen.Tests.DeductionDenials
