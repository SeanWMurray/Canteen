import Canteen.ITA.S66.FlowThroughRules

/-!
# Tests: flow-through shares, the rest

Constructed examples.
-/

namespace Canteen.Tests.FlowThroughRules

open Canteen Canteen.ITA Canteen.ITA.FlowThroughRules

-- (12.6001): an agreement in June 2019: 36 months; in June 2022: 24.
example : windowMonths (12 * 2019 + 5) = 36 ∧ windowMonths (12 * 2022 + 5) = 24 := by decide

-- (12.6011)-(12.6013): $9,000,000 of its own, an associated corporation with $4,000,000 plus a $500,000 allowance
-- add-back, and an amalgamated associate with predecessors of $1,000,000 and $2,000,000: $16,500,000.
def own : Capital := { tcec := some 9000000_00 }
def assoc : Capital := { tcec := some 4000000_00, allowanceAddBack := 500000_00 }
def amalco : Capital := { tcec := none, predecessors := [1000000_00, 2000000_00] }
example : taxableCapitalAmount own [assoc, amalco] = 16500000_00 := by decide

-- (12.601), (12.602): $10,000,000 of taxable capital, $1,500,000 of qualifying development expenses, $100,000 of
-- assistance, a $2,000,000 subscription, $3,000,000 of cumulative development expense: capped at $1,000,000.
def small : CdeRenunciation :=
  { taxableCapital := 10000000_00, specified := 1500000_00, reductions := 100000_00, consideration := 2000000_00,
    ccde := 3000000_00, purported := 1500000_00 }
example : small.effective = 1000000_00 := by decide
-- An associated corporation already used $700,000 of the year's $1,000,000: $300,000.
example : { small with groupYear := 700000_00 }.effective = 300000_00 := by decide
-- Over $15,000,000 of taxable capital: nothing.
example : { small with taxableCapital := 16500000_00 }.effective = 0 := by decide

-- (12.67), (12.671): a (12.601) renunciation to a parent corporation related immediately before the agreement: does not
-- stand; to an arm's length individual: stands; to a related corporation that renounces it on under (12.6): stands.
example : standing true .own (.corporation true) = false ∧ standing true .own .individual = true ∧
    standing true .own (.corporation true) true = true := by decide
-- (12.67)(a): expenses renounced to it by an unrelated corporation, renounced on: does not stand.
example : standing false .fromUnrelated .individual = false := by decide
-- (12.67)(c): development expenses received under (12.62), renounced under (12.601): does not stand.
example : standing true .viaCde .individual = false := by decide
-- (12.67)(d): exploration expenses from a (12.601) renunciation, renounced under (12.6) to a trust the issuer is
-- interested in: does not stand, unless they end up with an individual.
example : standing false (.via601 false) (.trust true) = false ∧ standing false (.via601 true) (.trust true) = true := by
  decide

-- (12.68), (12.69), (12.7), (12.701): due months.
example : (Document.sellingInstrument 100).dueMonth = 101 ∧ (Document.partnershipForm 100).dueMonth = 103 := by decide

-- (12.75): $2,000,000 renounced in a late renunciation form: ¼% is $5,000; $10,000 of assistance: $100; $10,000,000: capped.
example : penalty 2000000_00 = 5000_00 ∧ penalty 10000_00 = 100_00 ∧ penalty 10000000_00 = 15000_00 := by decide

-- (12.74): filed 60 days late with the penalty paid: deemed on time; 120 days late without the Minister: not.
example : lateOk 60 false true = true ∧ lateOk 120 false true = false ∧ lateOk 120 true true = true := by decide

-- (12.6901), (12.7001): a $500,000 expense whose form was never filed: nil.
example : afterFiling 500000_00 false = 0 ∧ afterFiling 500000_00 true = 500000_00 := by decide

-- (12.731): a 2020 agreement: the look-back test at the end of 2021.
example : lookbackTestYear 2020 = 2021 ∧ lookbackTestYear 2022 = 2022 := by decide

example : (explain small).conclusion = true := by decide

end Canteen.Tests.FlowThroughRules
