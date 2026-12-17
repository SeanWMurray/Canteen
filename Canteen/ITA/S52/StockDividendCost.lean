import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 51.1, subsection 52(3) and 248(1) "amount" and "stock dividend": the amount and cost of a stock dividend, and
# a converted obligation

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-51.1-52-3-248-stock-dividend.txt`):

**"stock dividend"** includes any dividend paid by a corporation to the extent it is paid by issuing shares of any class
of its capital stock. **"amount"** of a stock dividend: (a) where 112(2.1), (2.2) or (2.4), 187.2, 187.3, 258(3) or (5)
applies to it, the greater of the increase in the payer's paid-up capital because of the dividend and the fair market
value of the shares at the time of payment; (b) where 191.1 applies, the same greater amount for Part VI.1 (and the
paid-up capital increase for any other purpose); (c) in any other case, the increase in paid-up capital.

**52(3)** A shareholder that receives a stock dividend on a share of the payer acquires the shares received at a cost
equal to the total of (a) where the stock dividend is a dividend, (i) for an individual, the amount of the stock
dividend, and (ii) for any other shareholder, (A) the excess of the lesser of the amount and its fair market value over
the part of the dividend deductible under 112(1), except the part that, paid as a separate dividend, would be within
safe income and so outside 55(2), plus (B) A + B, where A is the gain deemed by 55(2)(c) and B is the excess of the
55(2.3)(b) reduction (for a stock dividend to which 55(2)(a) would otherwise apply) over clause (A); (a.1) where it is
not a dividend, nil; and (b) the amount included in the shareholder's income under 15(1.1).

**51.1** A taxpayer that exchanges a convertible bond, debenture or note held as capital property for another of the same
debtor, under a right in its terms, with the same principal amount, is deemed to dispose of the old obligation for, and
acquire the new one at, the old one's adjusted cost base just before the exchange.

The paid-up capital increase, the value, the 112(1) deduction, the safe-income part, the 55(2) amounts and the 15(1.1)
inclusion are given.
-/

namespace Canteen.ITA.StockDividendCost

open Canteen

/-! ## The amount of a stock dividend, 248(1) "amount" -/

/-- Which rules apply to the stock dividend. -/
inductive Context where
  /-- (a): 112(2.1), (2.2), (2.4), 187.2, 187.3, 258(3) or (5) applies. -/
  | specialRule
  /-- (b): section 191.1 applies; `forPartVI1` is whether the amount is for Part VI.1. -/
  | partVI1 (forPartVI1 : Bool)
  /-- (c): any other case. -/
  | ordinary
  deriving Repr, DecidableEq, Inhabited

structure StockDividend where
  /-- The increase in the payer's paid-up capital because of the dividend. -/
  pucIncrease : Cents
  /-- The fair market value of the shares paid, at the time of payment. -/
  value : Cents
  context : Context := .ordinary
  /-- Whether it is a dividend (52(3)(a)) or not (52(3)(a.1)). -/
  isDividend : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- 248(1) "amount" of the stock dividend. -/
def StockDividend.amount (d : StockDividend) : Cents :=
  match d.context with
  | .specialRule => max d.pucIncrease d.value
  | .partVI1 true => max d.pucIncrease d.value
  | _ => d.pucIncrease

/-! ## The shareholder's cost, 52(3) -/

structure Shareholder where
  individual : Bool
  /-- (A)(II): the part of the dividend deductible under 112(1). -/
  deductible : Cents := 0
  /-- (A)(II): the part that, paid as a separate dividend, would be within safe income and so outside 55(2). -/
  safePart : Cents := 0
  /-- (B) A: the gain deemed by 55(2)(c) for this stock dividend. -/
  gain55c : Cents := 0
  /-- (B) B: the 55(2.3)(b) reduction for it, where 55(2)(a) would otherwise apply. -/
  reduction55 : Cents := 0
  /-- (b): the amount included in its income under 15(1.1). -/
  included151 : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (A): the lesser of the amount and value, less the deductible part outside safe income. -/
def clauseA (d : StockDividend) (s : Shareholder) : Cents :=
  min d.amount d.value - (s.deductible - s.safePart)

/-- (B): A + B. -/
def clauseB (d : StockDividend) (s : Shareholder) : Cents :=
  s.gain55c + (s.reduction55 - clauseA d s)

/-- (a) and (a.1): the part of the cost for the dividend. -/
def paraA (d : StockDividend) (s : Shareholder) : Cents :=
  if !d.isDividend then 0 else if s.individual then d.amount else clauseA d s + clauseB d s

/-- 52(3): the cost of the shares received. -/
def cost (d : StockDividend) (s : Shareholder) : Cents := paraA d s + s.included151

/-- The argument; the conclusion is whether the shares cost anything. -/
def explain (d : StockDividend) (s : Shareholder) : Finding :=
  let m := formatCents
  ⟨cost d s != 0, [
    ⟨s!"The amount of the stock dividend is {m d.amount} (paid-up capital increase {m d.pucIncrease}, value {m d.value}).", "ITA 248(1) \"amount\""⟩,
    if !d.isDividend then ⟨"The stock dividend is not a dividend: nil.", "ITA 52(3)(a.1)"⟩
    else if s.individual then ⟨s!"An individual: the amount of the stock dividend, {m d.amount}.", "ITA 52(3)(a)(i)"⟩
    else ⟨s!"Another shareholder: (A) {m (clauseA d s)} plus (B) {m (clauseB d s)}.", "ITA 52(3)(a)(ii)"⟩,
    ⟨s!"Plus {m s.included151} included under 15(1.1): the shares cost {m (cost d s)}.", "ITA 52(3)(b)"⟩], []⟩

/-! ## A converted obligation, 51.1 -/

structure Conversion where
  /-- (a): the old obligation is capital property and the new one is of the same debtor. -/
  sameDebtorCapital : Bool
  /-- (b): its terms gave the holder the right to exchange. -/
  underItsTerms : Bool
  /-- (c): the principal amounts are equal. -/
  oldPrincipal : Cents
  newPrincipal : Cents
  /-- The old obligation's adjusted cost base just before. -/
  acb : Cents
  /-- Proceeds and cost otherwise (the value received). -/
  valueOtherwise : Cents
  deriving Repr, DecidableEq, Inhabited

def Conversion.applies (c : Conversion) : Bool :=
  c.sameDebtorCapital && c.underItsTerms && c.oldPrincipal == c.newPrincipal

/-- 51.1: the proceeds of the old obligation, and the cost of the new one. -/
def Conversion.amount (c : Conversion) : Cents := if c.applies then c.acb else c.valueOtherwise

/-- The gain on the old obligation. -/
def Conversion.gain (c : Conversion) : Cents := c.amount - c.acb

/-! ## Truths -/

/-- Without a special rule, the amount is the paid-up capital increase. -/
theorem ordinary_puc (d : StockDividend) (h : d.context = .ordinary) : d.amount = d.pucIncrease := by
  simp [StockDividend.amount, h]

/-- The amount is never less than the paid-up capital increase. -/
theorem puc_le (d : StockDividend) : d.pucIncrease ≤ d.amount := by
  unfold StockDividend.amount; split
  · exact Nat.le_max_left _ _
  · exact Nat.le_max_left _ _
  · exact Nat.le_refl _

/-- Not a dividend: the cost is only the 15(1.1) inclusion. -/
theorem not_dividend (d : StockDividend) (s : Shareholder) (h : d.isDividend = false) : cost d s = s.included151 := by
  simp [cost, paraA, h]

/-- An individual's cost is the amount, plus any 15(1.1) inclusion. -/
theorem individual_amount (d : StockDividend) (s : Shareholder) (hd : d.isDividend = true) (hi : s.individual = true) :
    cost d s = d.amount + s.included151 := by
  simp [cost, paraA, hd, hi]

/-- A corporation whose deductible dividend is all within safe income, with no 55(2) amounts: the lesser of amount and
value. -/
theorem corporate_safe (d : StockDividend) (s : Shareholder) (hd : d.isDividend = true) (hi : s.individual = false)
    (hs : s.deductible ≤ s.safePart) (hg : s.gain55c = 0) (hr : s.reduction55 = 0) (h15 : s.included151 = 0) :
    cost d s = min d.amount d.value := by
  simp [cost, paraA, clauseB, clauseA, hd, hi, hg, hr, h15, Nat.sub_eq_zero_of_le hs]

/-- Clause (A) never exceeds the lesser of the amount and value. -/
theorem clauseA_le (d : StockDividend) (s : Shareholder) : clauseA d s ≤ min d.amount d.value := Nat.sub_le _ _

/-- 51.1: a conversion under the obligation's terms gives no gain. -/
theorem conversion_no_gain (c : Conversion) (h : c.applies = true) : c.gain = 0 := by
  simp [Conversion.gain, Conversion.amount, h]

/-- `explain` concludes whether the shares cost anything. -/
theorem explain_sound (d : StockDividend) (s : Shareholder) : (explain d s).conclusion = (cost d s != 0) := rfl

end Canteen.ITA.StockDividendCost
