import Canteen.ITA.S139_1.Demutualization

/-!
# Tests: demutualization of insurance corporations, 139.1

Constructed examples.
-/

namespace Canteen.Tests.Demutualization

open Canteen Canteen.ITA Canteen.ITA.Demutualization

-- "taxable conversion benefit" and "specified insurance benefit".
example : Kind.insurerShare.taxable = false ∧ Kind.holdingShare.taxable = false ∧ Kind.cash.taxable = true ∧
    Kind.premiumReduction.specified = true ∧ Kind.cash.specified = false := by decide

-- A policyholder receives $5,000 of cash: a $5,000 dividend from the insurer, costing $5,000.
def cash : Benefit := { kind := .cash, value := 500000 }
example : cash.dividend = 500000 ∧ cash.cost = 500000 := by decide
-- Shares of the insurer worth $10,000: no income now, nil cost.
def shares : Benefit := { kind := .insurerShare, value := 1000000 }
example : shares.dividend = 0 ∧ shares.cost = 0 := by decide
-- (14): cash on a policy held by an RRSP trust: no dividend to the annuitant.
example : ({ cash with planHeld := true } : Benefit).dividend = 0 := by decide

-- (16): an employer holding a group policy receives $10,000 of cash and passes $8,000 to the employees covered: the
-- employees receive $8,000 of dividends, the employer only $2,000.
def group : Benefit := { kind := .cash, value := 1000000, passedOn := 800000 }
example : group.dividend = 200000 ∧ group.individualDividends = 800000 := by decide
-- (16)(l): $300 passed on in respect of tax-free shares still held: added to their cost.
example : sharePayment 30000 true false = (30000, 0, 0) ∧ sharePayment 30000 false true = (0, 30000, 0) := by decide

-- (3)(b): premiums reduced by $1,000 a year for three years, discounted at 5%.
example : presentValue 500 [100000, 100000, 100000] = 285940 := by decide
-- (9): the insurer is deemed to receive, and the policyholder to pay, a premium of that value.
def reduction : Benefit := { kind := .premiumReduction, value := 285940 }
example : reduction.insurerPremium = 285940 ∧ reduction.cost = 285940 ∧ reduction.dividend = 285940 := by decide

-- (6): a $20,000 increase in paid-up capital on the demutualization is ground out.
example : paidUpCapital 7000000 2000000 0 = 5000000 := by decide

-- (18): a widely held holding corporation whose assets are 96% shares of the insurer and cash: no acquisition of
-- control; at 94%, or if controlled, there is.
example : ({ controlled := false, assets := 1000, liquidAndInsurer := 960 } : Holding).noAcquisition = true ∧
    ({ controlled := false, assets := 1000, liquidAndInsurer := 940 } : Holding).noAcquisition = false ∧
    ({ controlled := true, assets := 1000, liquidAndInsurer := 1000 } : Holding).noAcquisition = false := by decide

example : (explain cash).conclusion = true := by decide

end Canteen.Tests.Demutualization
