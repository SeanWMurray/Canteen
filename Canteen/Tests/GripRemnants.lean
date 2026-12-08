import Canteen.ITA.S89.GripRemnants

/-!
# Tests: 89(1) "general rate income pool" E (b), B

Constructed examples.
-/

namespace Canteen.Tests.GripRemnants

open Canteen Canteen.ITA Canteen.ITA.GripRemnants

-- A CCPC receives a $100,000 exempt surplus dividend from a US affiliate, with $5,000 of US withholding: $95,000 added.
def exempt : AffiliateDividend := { exemptSurplusDeduction := 100000_00, nonBusinessIncomeTax := 5000_00 }
example : exempt.addition false = 95000_00 := by decide
-- With a 93.4(3) election, $60,000 of 113(1)(b) and (c) deductions on the high relevant tax factor amount, less the
-- $10,000 113(1)(c)(i)(A) amount, adds $50,000 more.
def taxable : AffiliateDividend :=
  { exemptSurplusDeduction := 0, highRtfDeductions := 60000_00,
    highRtfReduction := 10000_00 }
example : foreignAddition [exempt, taxable] true = 145000_00 := by decide
example : foreignAddition [exempt, taxable] false = 95000_00 := by decide

-- B: a $200,000 loss carried back cuts the three prior years' full rate taxable income from $900,000 to $700,000: the
-- pool is ground by 72% of $200,000, $144,000.
example : carrybackGrind 900000_00 700000_00 = 144000_00 := by decide
example : grip 100000_00 144000_00 = -44000_00 := by decide

example : (explain 900000_00 700000_00).conclusion = true := by decide

end Canteen.Tests.GripRemnants
