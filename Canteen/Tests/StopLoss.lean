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
-- reduced to $30,000.
example : reduction { individual := true, partnershipMember := true, held365 := true, dividends := [capitalDiv] } sale.loss = 3000000 := by decide
-- 112(3.11): the partnership, the partner and those not at arm's length with it held no more than 5%, and the partnership
-- held the share 365 days: the dividends are left out, and the loss stands at $60,000.
example : reduction { individual := true, partnershipMember := true, held365 := true, dividends := [{ capitalDiv with smallHolding := true }] } sale.loss = 0 := by decide
-- Held for less than the 365 days: reduced again.
example : reduction { individual := true, partnershipMember := true, dividends := [{ capitalDiv with smallHolding := true }] } sale.loss = 3000000 := by decide
-- A trust partner's designated dividend on a small holding held 365 days: left out of (3.1)(c) as well.
example : reduction { individual := false, partnershipMember := true, trust := true, held365 := true, dividends := [{ amount := 5000000, kind := .taxable, designatedToNonIndividual := true, smallHolding := true }] } sale.loss = 0 := by decide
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

/-! ## 112(4.01) to (4.22), (5.5), (5.6) -/

def inventory : Facts := { individual := true, capitalProperty := false, dividends := [{ amount := 4000000, kind := .taxable, smallHolding := true }] }
-- (4.01): a small holding owned 365 days: the dividends do not reduce the inventory loss.
example : reduction { inventory with held365 := true } sale.loss = 0 ∧ reduction inventory sale.loss = 4000000 := by decide
-- (5.6): the 365-day condition read out (a 142.5(2) disposition, say).
example : reduction { inventory with noHoldingPeriod := true } sale.loss = 0 := by decide
-- (4.1): a corporation's inventory share worth $40,000, with a $50,000 dividend, $20,000 deducted under 112: valued at $60,000.
def corpInventory : Facts := { individual := false, capitalProperty := false, dividends := [{ amount := 5000000, kind := .taxable 2000000 }] }
example : inventoryValue corpInventory 4000000 false = 6000000 := by decide
-- (4.11): an individual's small holding held 365 days before the valuation: the dividends are left out.
example : inventoryValue inventory 4000000 true = 4000000 ∧ inventoryValue inventory 4000000 false = 8000000 := by decide
-- (4.2): a trust's inventory share: $10,000 kept, $5,000 designated under 104(19) (counted under (a) and (b)), and $8,000
-- of capital dividends designated under 104(20) (counted under (b) only): $28,000.
def trustInv : Facts :=
  { individual := false, trustHolder := true, capitalProperty := false,
    dividends := [{ amount := 1000000, kind := .taxable }, { amount := 500000, kind := .taxable, designatedUnder := some .s104_19 },
      { amount := 800000, kind := .capital, designatedUnder := some .s104_20 }] }
example : reduction trustInv sale.loss = 2800000 := by decide
-- (4.21), (4.22): small holdings owned 365 days, by the trust and with the beneficiary: none of it counts.
example : reduction { trustInv with held365 := true, dividends := trustInv.dividends.map fun d => { d with smallHolding := true, beneficiarySmallHolding := true } } sale.loss = 0 := by
  decide
-- (5.5): a bank's mark-to-market shares: no stop-loss at all.
example : reduction { corporation with stopLossOff := true } sale.loss = 0 ∧ reduction { trustInv with stopLossOff := true } sale.loss = 0 := by
  decide

-- 112(6.1)(b)(iii): a trust's small holding, owned a year, redeemed: the 84(3) dividend designated under 104(19) to a
-- public corporation is not qualified, so it reduces the loss; designated to a private corporation (from a private
-- corporation) or kept by the trust, it is qualified and left out.
def trustRedemption : Dividend := { amount := 5000000, kind := .taxable, onRedemption := true, smallHolding := true,
                                    designatedToNonIndividual := true, designatedUnder := some .s104_19 }
def trustRedeems : Facts :=
  { individual := false, trustHolder := true, held365 := true, dividends := [trustRedemption] }
def toPrivate : Dividend := { trustRedemption with recipientQualifies := true }
def kept : Dividend := { trustRedemption with designatedUnder := none, designatedToNonIndividual := false }
example : reduction trustRedeems sale.loss = 5000000 := by decide
example : reduction { trustRedeems with dividends := [toPrivate] } sale.loss = 0 := by decide
example : trustQualified kept = true := by decide
-- (iv): a partnership's redemption dividend, the corporate member public: not qualified.
def member : Facts := { individual := false, partnershipMember := true, dividends := [] }
example : qualified member publicRedemption = false := by decide
example : qualified member { publicRedemption with recipientQualifies := true } = true := by decide

end Canteen.Tests.StopLoss
