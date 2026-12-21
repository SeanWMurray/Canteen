import Canteen.ITA.S108.TrustInterpretation

/-!
# Tests: trusts, contributions to testamentary trusts, spousal trust income and uses

Constructed examples.
-/

namespace Canteen.Tests.TrustInterpretation

open Canteen Canteen.ITA Canteen.ITA.TrustInterpretation

-- A beneficiary pays for a ramp at the trust's house (a home accessibility expenditure): not a contribution.
example : isContribution .qualifyingExpenditure = false := by decide
-- A spousal trust pays $12,000 of the deceased's final-year tax to the estate; the election added $15,000 of tax.
example : isContribution (.electionTax true true 1200000 1500000) = false := by decide
-- Paying $20,000 against $15,000 of extra tax is a contribution.
example : isContribution (.electionTax true true 2000000 1500000) = true := by decide

-- Accounting income of $50,000, including $8,000 of capital dividends and $2,000 of mutual fund capital gains
-- dividends.
example : spousalTestIncome 5000000 800000 200000 = 4000000 := by decide

-- The trust pays income tax; the surviving spouse's child lives in the trust's cottage designated as its principal residence.
example : countsAsUse .incomeTax = false := by decide
example : countsAsUse (.occupiesHome .child true) = false := by decide
-- A nephew living there would count.
example : countsAsUse (.occupiesHome .other true) = true := by decide
example : (explain (.occupiesHome .child true)).conclusion = false := by decide

example : sections63And64Apply 20061215 = false := by decide
