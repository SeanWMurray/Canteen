import Canteen.ITA.S12.AccrualRules

/-!
# Tests: the rest of section 12

Constructed examples.
-/

namespace Canteen.Tests.AccrualRules

open Canteen Canteen.ITA Canteen.ITA.AccrualRules

-- (3): a corporation's compound-interest GIC: $4,000 accrued to year end, nothing paid, $1,500 included last year.
def gic : Obligation := { holder := .annual, accruedToYearEnd := 4000_00, receivedOrReceivable := 0, includedBefore := 1500_00 }
example : gic.inclusion = 2500_00 := by decide
-- Interest received in advance ($5,000) beyond the accrual: the received amount governs.
example : { gic with receivedOrReceivable := 5000_00 }.inclusion = 3500_00 := by decide
-- An income bond: excluded.
example : { gic with kind := .incomeBond }.inclusion = 0 := by decide
-- (4.1): impaired throughout the year with a 20(1)(l)(ii) deduction: nothing.
example : { gic with impairedThroughout := true }.inclusion = 0 := by decide

-- (4): an individual's five-year compound GIC: $1,200 accrued to the anniversary day in the year, nothing before.
def personal : Obligation :=
  { holder := .other, accruedToYearEnd := 1500_00, receivedOrReceivable := 0, accruedToAnniversary := 1200_00,
    anniversaryInYear := true, includedBefore := 0 }
example : personal.inclusion = 1200_00 := by decide
-- An individual who has reported the accrued interest every year: not an investment contract, nothing more here.
example : { personal with includedAnnually := true }.inclusion = 0 := by decide

-- (11): issued on day 100; the year runs from day 365 to 729: anniversary day 464; disposed of on day 600: also 600.
example : anniversaries 100 365 729 none = [464] ∧ anniversaries 100 365 729 (some 600) = [464, 600] := by decide

-- (9.1): $9,000 of proceeds of a coupon strip, $8,200 of it a recovery of cost: $800 income.
example : stripIncome 9000_00 8200_00 = 800_00 := by decide

-- (2.1): a provincial grant paid to a partner for the partnership's plant: received by the partnership.
example : inducementRecipient "Partner" "LP" true = "LP" := by decide

-- (10.4): an acquisition of control with $30,000 in NISA Fund No. 2: deemed paid out.
example : nisaPaidOut 30000_00 true = 30000_00 ∧ nisaPaidOut 30000_00 false = 0 := by decide

-- (12)-(14): a condo bought and resold in 200 days for a $60,000 gain: business income; at a $20,000 loss: nil loss.
def condo : Flip := { housingInCanada := true, daysHeld := 200 }
example : condo.businessResult 560000_00 500000_00 = some (60000_00, 0) := by decide
example : condo.businessResult 480000_00 500000_00 = some (0, 0) := by decide
-- Sold because of a job loss: excused.
example : { condo with event := some .termination }.flipped = false := by decide
-- Marriage breakdown after only 60 days apart: still a flip; after 120: excused.
example : { condo with event := some .breakdown, daysApart := 60 }.flipped = true ∧
    { condo with event := some .breakdown, daysApart := 120 }.flipped = false := by decide
-- Held 400 days: not a flipped property.
example : { condo with daysHeld := 400 }.businessResult 560000_00 500000_00 = none := by decide

example : (explain condo 560000_00 500000_00).conclusion = true := by decide

end Canteen.Tests.AccrualRules
