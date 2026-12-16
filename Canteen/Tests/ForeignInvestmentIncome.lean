import Canteen.ITA.S129.ForeignInvestmentIncome

/-!
# Tests: aggregate and foreign investment income and the foreign tax credits in non-eligible RDTOH, 129(4)

Constructed examples.
-/

namespace Canteen.Tests.ForeignInvestmentIncome

open Canteen Canteen.ITA Canteen.ITA.ForeignInvestmentIncome

-- A CCPC with $60,000 of Canadian interest, $40,000 of US dividends (portfolio), and a $30,000 taxable gain on shares
-- of which $10,000 accrued while a public company owned them: aggregate investment income is $120,000, foreign
-- investment income $40,000.
def items : List Item :=
  [{ kind := .propertyIncome, amount := 60000_00 },
   { kind := .propertyIncome, amount := 40000_00, canadian := false },
   { kind := .taxableGain, amount := 30000_00, excluded := 10000_00 }]
example : aggregateInvestmentIncome items 0 = 120000_00 ∧ foreignInvestmentIncome items = 40000_00 := by decide
-- A $25,000 net capital loss deduction cuts the gain to nothing, but not the income: $100,000.
example : aggregateInvestmentIncome items 25000_00 = 100000_00 := by decide

-- It paid $6,000 of US withholding, all credited under 126(1). A: 30⅔% of $120,000 = $36,800; B: $6,000 − 8% of
-- $40,000 = $2,800; (i) = $34,000. Taxable income $120,000, no small business amount: (ii) 30⅔% of (120,000 − 6,000 ×
-- 300/116) = $32,041.37. Part I tax $40,000.
def corp : Facts := { items, taxableIncome := 120000_00, partITax := 40000_00, nonBusinessCredit := 6000_00 }
example : corp.i = 34000_00 ∧ corp.ii = 32041_37 ∧ corp.paragraphA = 32041_37 := by decide
-- Without the credit, 30⅔% of $120,000.
example : ({ corp with nonBusinessCredit := 0 } : Facts).paragraphA = 36800_00 := by decide
-- A $4,000 credit is wholly absorbed by 8% of foreign investment income: A − B is A.
example : ({ corp with nonBusinessCredit := 3200_00 } : Facts).i = 36800_00 := by decide

-- 126(2): a $5,000 business credit times the relevant factor 1 / (38% − 13%) = 4 takes $20,000 off taxable income.
example : relevantFactorTimes 5000_00 true 1300 = 20000_00 ∧ relevantFactorTimes 5000_00 false 1300 = 15000_00 := by
  decide
example : ({ corp with nonBusinessCredit := 0, businessCredit := 5000_00 } : Facts).ii = 30666_66 := by decide

-- A specified investment business in Canada is in aggregate but not foreign investment income, as are its foreign
-- rents.
def rents : Item := { kind := .propertyIncome, amount := 50000_00, canadian := false, sib := true }
example : aggregateInvestmentIncome [rents] 0 = 50000_00 ∧ foreignInvestmentIncome [rents] = 0 := by decide
-- A public corporation that is not a substantive CCPC: nothing.
example : ({ corp with ccpcThroughout := false } : Facts).paragraphA = 0 := by decide
example : ({ corp with ccpcThroughout := false, substantiveCcpc := true } : Facts).paragraphA = 32041_37 := by decide

example : (explain corp).conclusion = true := by decide

end Canteen.Tests.ForeignInvestmentIncome
