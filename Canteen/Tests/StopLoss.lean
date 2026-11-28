import Canteen.ITA.S112.StopLoss

/-!
# Tests: the stop-loss on shares (112(3) to (3.32), (4), (6.1))

Shares that cost $100,000, sold for $40,000: a $60,000 loss before 112(3). Constructed examples.
-/

namespace Canteen.Tests.StopLoss

open Canteen Canteen.ITA Canteen.ITA.StopLoss

def sale : CapitalGains.Disposition := { description := "shares of Opco", proceeds := 4000000, adjustedCostBase := 10000000 }

def capitalDiv : Dividend := { amount := 3000000, kind := .capital }

-- An individual who received $30,000 of capital dividends: the loss falls to $30,000.
def individual : Facts := { individual := true, dividends := [capitalDiv] }
example : reduction individual sale.loss = 3000000 ∧ (apply individual sale).loss = 3000000 := by decide
-- With $40,000 of taxable dividends too: only down to the loss less them, $20,000.
example : reduction { individual with dividends := [capitalDiv, { amount := 4000000, kind := .taxable }] } sale.loss = 2000000 := by decide
-- Taxable dividends alone do not reduce an individual's loss.
example : reduction { individual with dividends := [{ amount := 4000000, kind := .taxable }] } sale.loss = 0 := by decide
-- A small holding owned for 365 days: the capital dividends are excluded (112(3.01)).
example : reduction { individual := true, dividends := [{ capitalDiv with smallHolding := true }], held365 := true } sale.loss = 0 := by decide
-- Not owned for 365 days: they count.
example : reduction { individual := true, dividends := [{ capitalDiv with smallHolding := true }] } sale.loss = 3000000 := by decide

-- A corporation: $50,000 of taxable dividends deducted under 112, and $10,000 of capital dividends: the whole loss.
def corporation : Facts := { individual := false, dividends := [{ amount := 5000000, kind := .taxable 5000000 }, { amount := 1000000, kind := .capital }] }
example : reduction corporation sale.loss = 6000000 ∧ (apply corporation sale).loss = 0 := by decide
-- Only the deducted part of a taxable dividend counts.
example : reduction { corporation with dividends := [{ amount := 5000000, kind := .taxable 2000000 }] } sale.loss = 2000000 := by decide
-- A redemption dividend from a public company is not qualified (112(6.1)): it counts even for a small holding held 365 days.
def publicRedemption : Dividend := { amount := 5000000, kind := .taxable 5000000, onRedemption := true, smallHolding := true }
example : reduction { individual := false, held365 := true, dividends := [publicRedemption] } sale.loss = 5000000 := by decide
-- Between private corporations, it is qualified, and excluded.
example : reduction { individual := false, held365 := true, dividends := [{ publicRedemption with privateToPrivate := true }] } sale.loss = 0 := by
  decide
-- A gain is untouched.
example : (apply corporation { sale with proceeds := 12000000 }).gain = 2000000 := by decide

-- 112(3.1): a partner's share of the partnership's $60,000 loss, with $30,000 of capital dividends allocated to it:
-- reduced to $30,000; 112(3.01) does not exclude them.
example : reduction { individual := true, partnershipMember := true, held365 := true, dividends := [{ capitalDiv with smallHolding := true }] } sale.loss = 3000000 := by decide
-- (3.1)(c): a trust partner: its $50,000 taxable dividend designated to a corporate beneficiary counts; kept by
-- the trust or designated to an individual, it does not.
example : reduction { individual := false, partnershipMember := true, trust := true, dividends := [{ amount := 5000000, kind := .taxable, designatedToNonIndividual := true }] } sale.loss = 5000000 := by decide
example : reduction { individual := false, partnershipMember := true, trust := true, dividends := [{ amount := 5000000, kind := .taxable }] } sale.loss = 0 := by decide
-- 112(4)(a): inventory shares of an individual: all $40,000 of taxable dividends reduce the loss, to $20,000.
example : reduction { individual := true, capitalProperty := false, dividends := [{ amount := 4000000, kind := .taxable }] } sale.loss = 4000000 := by decide
-- From a non-resident corporation: no reduction.
example : reduction { individual := true, capitalProperty := false, payerResident := false, dividends := [{ amount := 4000000, kind := .taxable }] } sale.loss = 0 := by decide
-- 112(4)(b): a partnership: all its dividends.
example : reduction { individual := false, partnership := true, capitalProperty := false, dividends := [{ amount := 4000000, kind := .taxable }] } sale.loss = 4000000 := by decide
-- 112(4)(c): a corporation: $20,000 deducted under 112 and $10,000 under 113 of a $50,000 dividend: $30,000.
example : reduction { individual := false, capitalProperty := false, dividends := [{ amount := 5000000, kind := .taxable 2000000, deducted113 := 1000000 }] } sale.loss = 3000000 := by decide

-- 112(3.2): a trust with $30,000 of capital dividends and $10,000 of taxable dividends on the share: the lesser of
-- $30,000 and $60,000 - $10,000: $30,000.
def trust : Facts := { individual := false, trustHolder := true, dividends := [capitalDiv, { amount := 1000000, kind := .taxable }] }
example : reduction trust sale.loss = 3000000 := by decide
-- (3.2)(a)(iii): a graduated rate estate, the deceased's gain $20,000: $10,000 less, $20,000.
example : reduction { trust with relief := some 2000000 } sale.loss = 2000000 := by decide
-- (3.2)(b): a $15,000 taxable dividend designated to a corporate beneficiary counts too: $45,000.
def designated : Facts := { trust with dividends := trust.dividends ++ [{ amount := 1500000, kind := .taxable, designatedToNonIndividual := true }] }
example : reduction designated sale.loss = 4500000 := by decide
-- (3.31): the capital dividends on a small holding owned 365 days are left out: only the designated $15,000.
example : reduction { designated with held365 := true, dividends := [{ capitalDiv with smallHolding := true }, { amount := 1500000, kind := .taxable, designatedToNonIndividual := true }] } sale.loss = 1500000 := by decide
-- (3.3)(b): after 104(4), a designated life insurance capital dividend does not count; before, it does.
example : reduction { trust with dividends := [{ amount := 1500000, kind := .lifeInsuranceCapital, designatedToNonIndividual := true }], after104_4 := true } sale.loss = 0 := by decide
example : reduction { trust with dividends := [{ amount := 1500000, kind := .lifeInsuranceCapital, designatedToNonIndividual := true }] } sale.loss = 1500000 := by decide

end Canteen.Tests.StopLoss
