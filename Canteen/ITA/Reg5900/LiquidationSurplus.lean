import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# A foreign affiliate's liquidation, stock dividends and grandfathered development incentives in surplus: Regulation
# 5907(7), (9) and (10)

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-5907-7-9-10.txt`):

**5907(7)** For Part LIX, a stock dividend paid by a foreign affiliate is nil.

**5907(9)** When a foreign affiliate is liquidated and dissolved (other than by a 87(8.1) foreign merger), for computing
the 5907 amounts (a) once property worth at least 90% of the fair market value of all its property immediately before
the liquidation began has been disposed of in it, its taxation year that would have included that time is deemed to end
immediately before; and (b) each property disposed of in the liquidation is deemed (i) disposed of at the earlier of
the actual disposition and the time just before that, for proceeds equal to (A) the 88(3)(a) or (b) amount (ignoring
88(3.3)) where 88(3) applies, (B) the 95(2)(e)(i) or (ii) amount where 95(2)(e) applies, or (C) otherwise its fair market
value when actually disposed of, and (ii) acquired by the recipient when actually acquired, at a cost equal to those
proceeds.

**5907(10)** Active business net earnings or loss that would be taxable earnings or loss, taxed at a reduced rate under
a development incentive (not an export incentive) for an investment made, or a project under a written agreement made,
before 1976, are exempt earnings or loss instead.

The distributions, in order, their values and the amounts under 88(3) and 95(2)(e) are given.
-/

namespace Canteen.ITA.LiquidationSurplus

open Canteen

/-- The rule that sets a distributed property's proceeds. -/
inductive Regime where
  | section88_3 (amount : Cents)
  | para95_2e (amount : Cents)
  | other
  deriving Repr, DecidableEq, Inhabited

structure Distribution where
  /-- Fair market value when actually disposed of. -/
  value : Cents
  regime : Regime := .other
  deriving Repr, DecidableEq, Inhabited

/-- 5907(9)(b)(i): the deemed proceeds. -/
def Distribution.proceeds (d : Distribution) : Cents := match d.regime with
  | .section88_3 a => a
  | .para95_2e a => a
  | .other => d.value

/-- 5907(9)(b)(ii): the recipient's cost. -/
def Distribution.cost (d : Distribution) : Cents := d.proceeds

/-- The number of distributions after which 90% of the value before the liquidation has gone: the year ends
immediately before the distribution that reaches it (counting from one). -/
def stubEnd (before : Cents) : Nat → Cents → List Distribution → Option Nat
  | _, _, [] => none
  | i, sofar, d :: ds =>
    if 9 * before ≤ 10 * (sofar + d.value) then some (i + 1) else stubEnd before (i + 1) (sofar + d.value) ds

/-- The distribution at which the affiliate's year is deemed to end immediately before. -/
def yearEndsBefore (before : Cents) (ds : List Distribution) : Option Nat := stubEnd before 0 0 ds

/-- 5907(7): a stock dividend's amount. -/
def dividendAmount (amount : Cents) (stockDividend : Bool) : Cents := if stockDividend then 0 else amount

/-- 5907(10): which surplus earnings go to. -/
def exempt (otherwiseExempt reducedRateIncentive exportIncentive pre1976 : Bool) : Bool :=
  otherwiseExempt || (reducedRateIncentive && !exportIncentive && pre1976)

def explain (before : Cents) (ds : List Distribution) : Finding :=
  let when := match yearEndsBefore before ds with
    | some n => s!"immediately before distribution {n}"
    | none => "not early"
  ⟨(yearEndsBefore before ds).isSome, [⟨s!"The affiliate's taxation year ends {when}.", "ITR 5907(9)(a)"⟩], []⟩

/-! ## Truths -/

/-- The recipient's cost is always the affiliate's deemed proceeds. -/
theorem cost_is_proceeds (d : Distribution) : d.cost = d.proceeds := rfl

/-- Without an 88(3) or 95(2)(e) amount, the proceeds are fair market value. -/
theorem other_at_value (v : Cents) : ({ value := v } : Distribution).proceeds = v := rfl

/-- A stock dividend is nil. -/
theorem stock_dividend_nil (a : Cents) : dividendAmount a true = 0 := rfl

/-- An export incentive never moves earnings into exempt surplus. -/
theorem export_not_exempt (r p : Bool) : exempt false r true p = false := by cases r <;> rfl

/-- The year never ends early when nothing is distributed. -/
theorem nothing_distributed (b : Cents) : yearEndsBefore b [] = none := rfl

/-- `explain` concludes whether the year ends early. -/
theorem explain_sound (b : Cents) (ds : List Distribution) : (explain b ds).conclusion = (yearEndsBefore b ds).isSome := rfl

end Canteen.ITA.LiquidationSurplus
