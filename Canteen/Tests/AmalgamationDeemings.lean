import Canteen.ITA.S87.AmalgamationDeemings

/-!
# Tests: 87(1.1), (1.2), (4.1) to (4.4)

Constructed examples.
-/

namespace Canteen.Tests.AmalgamationDeemings

open Canteen Canteen.ITA Canteen.ITA.AmalgamationDeemings

-- 87(1.1): Parent amalgamates with its wholly-owned subsidiary; Parent's shareholders keep their shares (not cancelled).
example : sharesReceived .vertical false true = true ∧ sharesReceived .other false true = false := by decide
-- 87(1.2): the exploration pools of $2 million and $3 million carry on in full; not on an arm's length amalgamation.
example : continuedPool .sister [200000000, 300000000] = some 500000000 ∧ continuedPool .other [200000000] = none := by decide

-- 87(4.2): a preferred share issued in 1985, exchanged on the same terms (judged): the new share dates from 1985.
def old : ExchangedShare := { sameTerms := .judged "J-87-4.2" true, issued := ⟨1985, 6, 1⟩, acquired := ⟨1990, 3, 15⟩, grandfathered := true, elected191_2 := true }
example : (carry old).issued = some ⟨1985, 6, 1⟩ ∧ (carry old).grandfathered = true ∧ (carry old).elected191_2 = true := by decide
-- Different terms: a new issue, grandfathering lost.
example : (carry { old with sameTerms := .judged "J-87-4.2" false }).grandfathered = false := by decide
example : (explain old).reliesOn = ["J-87-4.2"] := by decide

-- 87(4.4): two junior miners amalgamate; the flow-through agreement continues.
example : ({} : FlowThrough).continues = true ∧ ({ principalBusiness := false } : FlowThrough).continues = false := by decide

end Canteen.Tests.AmalgamationDeemings
