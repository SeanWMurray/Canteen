import Canteen.ITA.S40.ObligationExchange

/-!
# Tests: a commercial obligation settled with new obligations of the debtor (40(2)(e.2), (e.3), 53(1)(f.11), (f.12))

Constructed examples.
-/

namespace Canteen.Tests.ObligationExchange

open Canteen Canteen.ITA Canteen.ITA.ObligationExchange

-- Bank holds Opco's $1,000,000 note (cost $1,000,000). Opco settles it with $200,000 cash and two new notes worth
-- $300,000 in total (principals $400,000 and $100,000). The loss otherwise is $500,000; consideration $500,000, of which
-- $300,000 is new notes: the loss is $500,000 × $200,000 / $500,000 = $200,000, and $300,000 is added to the new notes'
-- cost, $240,000 and $60,000 by principal.
def s : Settlement :=
  { lossOtherwise := 50000000, consideration := 50000000, newObligations := 30000000, principals := [40000000, 10000000] }
example : s.loss = 20000000 ∧ s.reduction = 30000000 := by decide
example : s.addition 40000000 = 24000000 ∧ s.addition 10000000 = 6000000 := by decide
example : (explain s).conclusion = true := by decide
-- Settled entirely with new notes: no loss now; all $500,000 goes into the new notes' cost.
example : ({ s with newObligations := 50000000 } : Settlement).loss = 0 := by decide
-- Settled in cash only: (e.2) does not apply.
example : ({ s with newObligations := 0, principals := [] } : Settlement).loss = 50000000 := by decide
-- For a foreign affiliate's surplus accounts, on its excluded property: (e.3), the loss is unchanged.
example : ({ s with affiliateExcluded := true } : Settlement).loss = 50000000 := by decide

-- Holdco sells a $100,000 receivable from Sister to Opco (all related) for $60,000: 40(2)(e.1) makes Holdco's $40,000
-- loss nil. Neither 53(1)(f.1) nor (f.2) applies: Opco's cost of the receivable rises by $40,000 under (f.11).
def t : Transfer :=
  { transferorExcluded := false, f1Applies := false, f2Applies := false, e1Nil := true, lossOtherwise := 4000000 }
example : t.addition = 4000000 := by decide
-- Holdco is a non-resident: nothing.
example : ({ t with transferorExcluded := true } : Transfer).addition = 0 := by decide

end Canteen.Tests.ObligationExchange
