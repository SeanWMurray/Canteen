import Canteen.ITA.S214.InterestDividendDesignation

/-!
# Tests: designating which interest payments are thin capitalization dividends, 214(16)(b), (17)(b)

Constructed examples.
-/

namespace Canteen.Tests.InterestDividendDesignation

open Canteen Canteen.ITA Canteen.ITA.InterestDividendDesignation

-- A Canadian subsidiary pays its US parent $100,000 of interest: $60,000 on an ordinary loan (exempt under the treaty,
-- 0%) and $40,000 of participating interest (15%, as a dividend would be under the treaty) on notes the parent then
-- sold to a Canadian bank: the interest payable at the sale is deemed paid to the parent just before it (17)(b). Thin
-- capitalization deems $40,000 a dividend, at 5%.
def loan : Payment := { amount := 60000_00, interestRate := 0 }
def notes : Payment := { amount := 40000_00, interestRate := 15, status := .payableAtAssignment }
def base : Facts := { payments := [loan, notes], deemed := 40000_00, dividendRate := 5 }

-- No designation: spread $24,000 and $16,000. Tax: $1,200 on the loan, $800 + $3,600 on the notes: $5,600.
example : parts base = [24000_00, 16000_00] ∧ tax base = 5600_00 := by decide
-- Designating the whole $40,000 on the notes: $2,000, nothing on the loan.
example : tax { base with designation := some [0, 40000_00] } = 2000_00 := by decide
-- Designating it on the loan: $2,000, and $6,000 on the notes as interest: $8,000.
example : tax { base with designation := some [40000_00, 0] } = 8000_00 := by decide
-- An incomplete designation (it adds up to only $30,000) is not used.
example : tax { base with designation := some [0, 30000_00] } = 5600_00 := by decide

-- Interest on interest payable at the year's end is not deemed paid, so not a payment the dividend can go to.
def compound : Payment := { amount := 5000_00, interestRate := 0, status := .payableAtYearEnd, onInterest := true }
example : totalInterest { base with payments := [loan, notes, compound] } = 100000_00 := by decide

-- From the thin capitalization computation: $1,000,000 of debt against $200,000 of equity, $50,000 of interest.
def tc : ThinCapitalization.Facts := { interest := 50000_00, retainedEarnings := 200000_00,
                                       months := [{ maxDebt := 1000000_00 }] }
example : dividend (ofThinCap tc [{ amount := 50000_00, interestRate := 25 }]) = 35000_00 := by decide

example : (explain { base with designation := some [0, 40000_00] }).conclusion = true := by decide

end Canteen.Tests.InterestDividendDesignation
