import Canteen.ITA.S87.ContinuationPurposes

/-!
# Tests: the purposes for which an amalgamated corporation continues its predecessors (87(2))

Constructed examples.
-/

namespace Canteen.Tests.ContinuationPurposes

open Canteen Canteen.ITA Canteen.ITA.ContinuationPurposes

-- Opco and Holdco amalgamate. For 84(1), the predecessors' contributed surplus stays with Amalco: (y).
example : paragraphsFor "84(1)" = ["(y)"] ∧ continues "84(1)" = true := by decide
-- For the 13(21) "undepreciated capital cost" D amount, and for 84.1(2.31), (j.6).
example : paragraphsFor "13(21) undepreciated capital cost D" = ["(j.6)"] ∧ paragraphsFor "84.1(2.31)" = ["(j.6)"] := by
  decide
-- For the debt forgiveness rules' "forgiven amount", (h.1); for "unrecognized loss", (l.21).
example : paragraphsFor "80(1) forgiven amount" = ["(h.1)"] ∧ paragraphsFor "80(1) unrecognized loss" = ["(l.21)"] := by
  decide
-- For 40(2)(h), (kk)(ii); for the 20(1)(n) reserve, (ll).
example : paragraphsFor "40(2)(h)" = ["(kk)(ii)"] ∧ paragraphsFor "20(1)(n)" = ["(ll)"] := by decide
-- No paragraph names 55(2): the new corporation is not deemed a continuation for it by these paragraphs.
example : continues "55(2)" = false ∧ (explain "55(2)").conclusion = false := by decide
-- The 125.7 subsidy, where a main purpose of the amalgamation was to increase it: not continued.
example : (explain "125.7" true).conclusion = false ∧ (explain "125.7").conclusion = true := by decide

-- A triangular amalgamation: for the term preferred share rules, a parent share issued for a predecessor share is a new
-- corporation share ((a.1)); 87(10) reads with the parent ((a.5)).
example : triangularFor "87(4.1)" = ["87(9)(a.1)"] ∧ triangularFor "87(10)" = ["87(9)(a.5)"] := by decide

-- (x): Holdco owned a share of Subco for 200 days and received a $40,000 deductible taxable dividend on it; Amalco owns
-- it 100 days more. For 112(3) to (4.22), Amalco has owned it 300 days and received the $40,000.
def share : HeldShare := { predecessorDays := 200, newDays := 100, predecessorDeductible := 4000000 }
example : share.days = 300 ∧ share.deductible = 4000000 := by decide

-- (o): Opco granted an option for $5,000 to an arm's length buyer; it expires after the amalgamation: for 49(2), Amalco
-- granted it and received the $5,000.
def opt : GrantedOption := { grantedBy := "Opco", proceeds := 500000, armsLength := true, expiresAfter := true }
example : opt.continued "Amalco" = { opt with grantedBy := "Amalco" } := by decide

-- (d.1): a building that cost Opco $800,000, with $200,000 of allowances: Amalco's actual cost $800,000 and $200,000
-- allowed.
example : ({ actualCost := 80000000, allowed := 20000000 } : Depreciable).continued = some (80000000, 20000000) := by
  decide

-- (kk)(i): Opco acquired control of Subco on March 1, 2015; Amalco controls it after: since March 1, 2015.
example : controlAcquired 20150301 20260601 true true = 20150301 := by decide

-- (pp): Holdco's cumulative offset account of $30,000, with $10,000 deducted in its last year, and Opco's $5,000: Amalco
-- adds $25,000.
example : addition [⟨3000000, 1000000⟩, ⟨500000, 0⟩] = 2500000 := by decide

end Canteen.Tests.ContinuationPurposes
