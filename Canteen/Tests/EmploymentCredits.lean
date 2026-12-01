import Canteen.ITA.S127_5.MinimumTax

/-!
# Tests: the Canada employment credit, and the CPP and EI credits and deduction

2025 amounts. Constructed examples.
-/

namespace Canteen.Tests.EmploymentCredits

open Canteen Canteen.ITA Canteen.ITA.EmploymentCredits

-- 14% of the lesser of $1,471 and employment income.
example : employmentCredit { employmentIncome := 5000000 } = 20594 ∧ employmentCredit { employmentIncome := 100000 } = 14000 := by decide
-- 14% of EI premiums and base CPP, each capped.
example : contributionCredit { eiPremiums := 107748, cppBase := 335610 } = 62070 := by decide
example : contributionCredit { eiPremiums := 200000, cppBase := 500000 } = 62070 := by decide
-- The enhanced contributions are deducted, up to $1,074.
example : enhancedDeduction { cppEnhanced := 107400 } = 107400 ∧ enhancedDeduction { cppEnhanced := 200000 } = 107400 := by decide

def employee : IndividualYear.Facts :=
  { taxationYear := 2025, employmentAndBusiness := 6000000, claimsPersonal := true,
    employment := some { employmentIncome := 6000000, eiPremiums := 98400, cppBase := 279675, cppEnhanced := 56500 } }

-- In the year: the enhanced contributions come off income, and the credits off tax.
example : IndividualYear.income employee = 2 * (6000000 - 56500) := by decide
example : IndividualYear.employmentCredits employee = 20594 + 52930 := by decide
-- Half of them count toward the basic minimum tax credit.
example : MinimumTax.basicCredit employee - MinimumTax.basicCredit { employee with employment := none } = 36762 := by decide

/-! ## 60(e), 118.7(c): self-employed earnings -/

-- A self-employed consultant at the maximums: $6,712.20 base and $2,148 enhanced. Deducted: half the base and all the
-- enhanced, $5,504.10; credited: the other half of the base, 14% of $3,356.10, $469.85.
def consultant : Facts := { selfBase := 671220, selfEnhanced := 214800 }
example : selfDeduction consultant = 550410 ∧ selfCreditBase consultant = 335610 ∧ contributionCredit consultant = 46985 := by decide
-- Contributions beyond the maximums count for nothing more.
example : selfDeduction { consultant with selfBase := 800000, selfEnhanced := 300000 } = 550410 := by decide
-- In the year: the 60(e) deduction comes off income.
example : IndividualYear.income { employee with employment := some consultant } = 2 * (6000000 - 550410) := by decide

end Canteen.Tests.EmploymentCredits
