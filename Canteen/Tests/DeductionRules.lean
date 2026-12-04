import Canteen.ITA.S20.DeductionRules

/-!
# Tests: the rest of section 20

Constructed examples.
-/

namespace Canteen.Tests.DeductionRules

open Canteen Canteen.ITA Canteen.ITA.DeductionRules

-- (4.1): $80,000 owing for a timber limit, gone bad.
example : timberBadDebt 80000_00 true = 80000_00 := by decide

-- (4.11): an electric car costing $100,000, capital cost capped at $61,000 (C = $100,000), sold at arm's length for
-- $50,000 of which $20,000 was never paid: (a) 20,000 × 61/100 = $12,200; (b) 61,000 − 30,000 × 61/100 = $42,700.
example : zevBadDebt 20000_00 30000_00 61000_00 100000_00 true = 12200_00 := by decide

-- (5): a building with a capital cost of $500,000 sold for $600,000 including a $300,000 mortgage on the land, later
-- sold for $220,000: (a) $80,000; (b) 80,000 − 100,000 = nil: nothing.
def vtb : Mortgage :=
  { principalOutstanding := 300000_00, consideration := 220000_00, proceeds := 600000_00, capitalCost := 500000_00 }
example : vtb.deduction = 0 := by decide
-- Sold for $450,000 (below cost): (b) is $80,000: deduct $80,000.
example : { vtb with proceeds := 450000_00 }.deduction = 80000_00 := by decide
-- (5.1): timber: (a) alone, $80,000.
example : { vtb with timber := true }.deduction = 80000_00 := by decide

-- (9): $50,000 of 20(1)(cc) costs spread: $5,000 a year for ten years.
example : spread 50000_00 0 = 5000_00 ∧ spread 50000_00 9 = 5000_00 ∧ spread 50000_00 10 = 0 := by decide

-- (10): three qualifying conventions at $3,000, $5,000 and $4,000, and a cruise "convention" at $9,000: $9,000.
def c1 : Convention := { cost := 3000_00, qualifies := true }
def c2 : Convention := { cost := 5000_00, qualifies := true }
def c3 : Convention := { cost := 4000_00, qualifies := true }
def cruise : Convention := { cost := 9000_00, qualifies := false }
example : conventions [c1, c2, c3, cruise] = 9000_00 := by decide

-- (12): $3,000 of foreign withholding on rents; $1,000 claimed.
example : foreignTax12 1000_00 3000_00 0 = 1000_00 ∧ foreignTax12 5000_00 3000_00 0 = 3000_00 := by decide
-- (12.1): $40,000 of 126(4.1) foreign tax, $25,000 of business income attributable: $25,000.
example : foreignTax12_1 100000_00 40000_00 25000_00 = 25000_00 := by decide

-- (14.2): a bond issued at $9,800 with nothing repaid, transferred for $10,150: $350 of accrued interest.
example : accruedOnTransfer 10150_00 9800_00 0 = 350_00 := by decide

-- (16.1): a $70,000 car: no terminal loss; Class 14.1 while the business continues: none; after it ceases: allowed.
example : ({ passengerVehicleOverLimit := true } : TerminalFacts).allowed = false := by decide
example : ({ class14_1 := true } : TerminalFacts).allowed = false ∧
    ({ class14_1 := true, businessCeased := true } : TerminalFacts).allowed = true := by decide
-- (16.2), (16.3): an individual with a June fiscal period: the fiscal period, unless the business has ceased.
example : fiscalPeriodBasis true true false = true ∧ fiscalPeriodBasis true true true = false := by decide

-- (20): $12,000 included under 12.2 over the years, an adjusted cost basis of $60,000 and proceeds of $52,000: $8,000.
example : lifePolicyLoss 12000_00 60000_00 52000_00 = 8000_00 := by decide

-- (24), (25): a $40,000 payment to assume warranty obligations, elected by day 150 against due dates 180 and 200.
def warranty : Assumption := { payment := 40000_00, reasonable := true, electedOn := 150, payerDue := 180, payeeDue := 200 }
example : warranty.deduction = 40000_00 ∧ warranty.reserveAllowed = false := by decide
-- Elected after the earlier due date: no deduction, reserves continue.
example : { warranty with electedOn := 190 }.deduction = 0 := by decide

-- (28): $30,000 of CCA without 13(26), $18,000 of rent, nil CCA with it: $18,000.
example : buildingCca 30000_00 18000_00 0 = 18000_00 := by decide

example : (explain { vtb with proceeds := 450000_00 }).conclusion = true := by decide

end Canteen.Tests.DeductionRules
