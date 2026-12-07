import Canteen.ITA.S125_4.FilmCreditRules

/-!
# Tests: 125.4(1.1), (2), (4), (6), (7), 125.5(2), (4) to (6)

Constructed examples.
-/

namespace Canteen.Tests.FilmCreditRules

open Canteen Canteen.ITA Canteen.ITA.FilmCreditRules

-- 125.4(2): a $400,000 crew payroll counts; a director's $100,000 share of box office does not; a US actor's $200,000
-- (non-resident, not a citizen) does not; a Canadian citizen living abroad: counts; a colourist in post-production:
-- counts; a post-production accountant: not; $50,000 paid to the co-producer: not.
def payments : List Payment :=
  [{ amount := 400000_00 }, { amount := 100000_00, profitBased := true },
    { amount := 200000_00, nonResident := true }, { amount := 80000_00, nonResident := true, citizen := true },
    { amount := 30000_00, stage := .postProduction, duty := .colourist },
    { amount := 20000_00, stage := .postProduction }, { amount := 50000_00, toCoProducer := true }]
example : labourCanadian payments = 510000_00 := by decide
-- 125.5(2): the production services credit counts the US actor (no residence test) but not $60,000 of marketing.
example : labourServices (payments ++ [{ amount := 60000_00, nonProductionCost := true }]) = 760000_00 := by decide
-- (2)(d): the co-producer's $2,000,000 cost less $50,000 paid to the other corporation.
example : coProducerCost 2000000_00 50000_00 = 1950000_00 := by decide

-- (1.1): a production with 2021 labour: three years to begin principal photography.
example : commencementYears true = 3 ∧ commencementYears false = 2 := by decide
-- (4): a production financed as a tax shelter: no credit.
def prod : FilmCredits.Production := { labour := 510000_00, cost := 2000000_00 }
example : credit prod true false true = 0 := by decide
example : credit prod true false false = prod.credit := by decide
-- (6): a certificate revoked for a misstatement: deemed never issued.
example : credit prod true true false = 0 ∧ certified true true = false := by decide
-- (6)(b): a 10-episode series at $100,000 an episode with two revoked: $800,000.
example : seriesCost ((List.range 10).map fun i => (100000_00, decide (i < 2))) = 800000_00 := by decide
-- 125.5(4): a production claiming the Canadian production credit: no services credit.
example : servicesCreditAllowed true = false := by decide

example : (explain payments).conclusion = true := by decide

end Canteen.Tests.FilmCreditRules
