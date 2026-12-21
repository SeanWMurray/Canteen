import Canteen.ITA.S217.NonResidentBenefits

/-!
# Tests: the section 217 election for non-residents

Constructed examples.
-/

namespace Canteen.Tests.NonResidentBenefits

open Canteen Canteen.ITA Canteen.ITA.NonResidentBenefits

-- Marguerite retired to Portugal with $18,000 of CPP, OAS and RRIF income from Canada and no other income. Part XIII
-- withholding at 25% would be $4,500. Electing, Marguerite's taxable income earned in Canada is $18,000 and all of it
-- is Canadian, so the full $2,400 of credits applies.
def marguerite : Facts :=
  { canadianBenefits := 1800000, canadianAmount := 1800000, worldAmount := 1800000, filedWithinMonths := 5,
    elected := true, residentCredits := 240000 }
example : validElection marguerite = true := by decide
example : partXIII marguerite = 0 := by decide
example : credits marguerite = 240000 := by decide
-- No foreign income: no proration; a Part I tax of $300 stands.
example : electedTax marguerite 30000 = 30000 := by decide

-- Filed eight months after the year end: no valid election, $4,500 of Part XIII tax.
def lateFiler : Facts := { marguerite with filedWithinMonths := 8 }
example : partXIII lateFiler = 450000 := by decide

-- With $12,000 of Portuguese pension too, world income is $30,000: taxable income earned in Canada is $30,000, only 60%
-- is Canadian, so credits are limited to 15% of $18,000, $2,700, or the $2,400 credits if lower.
def mixed : Facts := { marguerite with worldAmount := 3000000 }
example : taxableIncomeEarnedInCanada mixed = 3000000 := by decide
example : substantiallyAll mixed = false := by decide
example : credits mixed = 240000 := by decide
-- On Part I tax of $2,100, the proration deduction is $2,100 × $12,000 / $30,000 = $840, leaving $1,260.
example : proration mixed 210000 = 84000 := by decide
example : electedTax mixed 210000 = 126000 := by decide

example : (explain marguerite 30000).conclusion = true := by decide
