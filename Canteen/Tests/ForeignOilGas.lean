import Canteen.ITA.S126.ForeignOilGas

/-!
# Tests: foreign oil and gas production taxes, 12(1)(o.1), 126(5) and 126(7)

Constructed examples.
-/

namespace Canteen.Tests.ForeignOilGas

open Canteen Canteen.ITA Canteen.ITA.ForeignOilGas

-- A Canadian corporation produces oil under a production sharing contract in a country with a general corporate income
-- tax. After its cost-recovery allowance, the state oil company takes $36,000,000 of profit oil, not called a royalty;
-- the corporation's own income from the field is $20,000,000, on which it pays $2,000,000 of income tax there.
def profitOil : Levy := { amount := 36000000_00 }
def field : Business := { incomeBefore := 20000000_00, incomeTaxes := 2000000_00, levies := [profitOil] }
-- 12(1)(o.1) includes the $36,000,000, making its income $56,000,000; 25% of that is $14,000,000, so 126(5) deems
-- $12,000,000 more income tax paid, for business-income tax of $14,000,000.
example : field.inclusion = 36000000_00 ∧ field.income = 56000000_00 ∧ field.notionalTax = 14000000_00 ∧
    field.deemedTax = 12000000_00 ∧ field.businessIncomeTax = 14000000_00 := by decide
-- With a government take of $3,000,000, the deemed tax is the production tax amount (25% of $23,000,000 less $2,000,000
-- is $3,750,000); at $5,000,000, the notional tax caps it at $4,250,000.
example : ({ field with levies := [{ amount := 3000000_00 }] } : Business).deemedTax = 3000000_00 ∧
    ({ field with levies := [{ amount := 5000000_00 }] } : Business).deemedTax = 4250000_00 := by decide
-- A levy identified as a royalty, or one on gross production with no cost allowance, is not a production tax amount.
example : ({ field with levies := [{ profitOil with royalty := true }] } : Business).inclusion = 0 ∧
    ({ field with levies := [{ profitOil with onProductionOverCosts := false }] } : Business).inclusion = 0 := by decide
-- In a country with no general income tax there is no taxing country, so no foreign oil and gas business.
example : ({ field with taxingCountry := false } : Business).deemedTax = 0 := by decide
-- Not resident throughout the year: the amount is still included, but nothing is deemed paid.
example : ({ field with residentThroughout := false } : Business).inclusion = 36000000_00 ∧
    ({ field with residentThroughout := false } : Business).deemedTax = 0 := by decide

-- A year from July 2011 to June 2012 (184 days in 2011 of 366): $10,000,000 at the prorated 25.754...% is
-- $2,575,409.83.
def straddle : Business := { incomeBefore := 10000000_00, levies := [], daysIn2011 := 184, daysAfter2011 := 182 }
example : straddle.notionalTax = 2575409_83 := by decide

-- The deemed tax joins the business-income tax for 126(2).
def facts : ForeignTaxCredit.Facts := { businessTax := 2000000_00, businessIncome := 56000000_00,
                                        denominator := 100000000_00, taxA := 0, taxB := 0, taxC := 0 }
example : (field.withDeemed facts).businessTax = 14000000_00 := by decide

example : (explain field).conclusion = true := by decide

end Canteen.Tests.ForeignOilGas
