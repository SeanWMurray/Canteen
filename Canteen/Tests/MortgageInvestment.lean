import Canteen.ITA.S130_1.MortgageInvestment

/-!
# Tests: section 130.1

Constructed examples.
-/

namespace Canteen.Tests.MortgageInvestment

open Canteen Canteen.ITA Canteen.ITA.MortgageInvestment

-- A MIC with 25 shareholders of 4% each, $10,000,000 of property, $7,000,000 in residential mortgages and cash, $1,000,000
-- of real property, $6,000,000 of liabilities (equity $4,000,000; 5 times allowed as (f) property is over two thirds).
def mic : Corp := { shareholders := List.replicate 25 ⟨400, false⟩, totalCost := 10000000_00, housingAndCash := 7000000_00, realProperty := 1000000_00, liabilities := 6000000_00 }
example : mic.qualifies = true := by decide
-- With only $6,000,000 in mortgages and cash, the limit is 3 times equity: $6,000,000 of liabilities is within $12,000,000.
example : { mic with housingAndCash := 6000000_00 }.leverageOk = true := by decide
-- $8,000,000 of liabilities on $2,000,000 equity: over 3 times when (f) is under two thirds.
example : { mic with housingAndCash := 6000000_00, liabilities := 8000000_00 }.leverageOk = false := by decide
-- (d): one holder with 30% of a class: not.
example : { mic with shareholders := ⟨3000, false⟩ :: List.replicate 24 ⟨400, false⟩ }.qualifies = false := by decide
-- (7): 4 pension trusts and 4 individuals count 20.
example : { mic with shareholders := List.replicate 4 (⟨400, true⟩ : Shareholder) ++ List.replicate 4 (⟨400, false⟩ : Shareholder) }.count = 20 := by decide
-- (g): 30% real property: not.
example : { mic with realProperty := 3000000_00 }.qualifies = false := by decide

-- (1), (4): $800,000 of interest income paid as ordinary dividends and $100,000 of taxed capital gains paid out as
-- $200,000 of capital gains dividends: deduction $900,000; room for capital gains dividends $200,000.
example : deduction 800000_00 0 200000_00 = 900000_00 ∧ capitalGainsRoom 100000_00 0 = 200000_00 := by decide
-- (2): shareholders get interest; capital gains dividends are capital gains.
example : character false = .interest ∧ character true = .capitalGain := by decide

example : (explain mic).conclusion = true := by decide

end Canteen.Tests.MortgageInvestment
