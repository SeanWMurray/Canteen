import Canteen.ITA.S27.CrownCorporations

/-!
# Tests: federal Crown corporations (section 27, 124(3) and Regulation 7100)

Constructed examples.
-/

namespace Canteen.Tests.CrownCorporations

open Canteen Canteen.ITA Canteen.ITA.CrownCorporations

-- Canada Post, an agent of Her Majesty, earns $100,000,000 of its own and $20,000,000 delivering for a department as
-- agent: Part I sees $120,000,000.
def post : Corporation := { crown := some .canadaPost, agent := true, ownIncome := 10000000000, agencyIncome := 2000000000 }
example : post.income = 12000000000 := by decide
-- It is wholly owned by the Crown, but 149(1)(d) does not apply.
def crownOwned : ExemptEntities.PublicCorp := { holdings := [(.crown, 10000)] }
example : crownOwned.exemptUnder = some .d := by decide
example : post.exemptUnder crownOwned = none := by decide
-- Never a private corporation, even though nothing else would make it public.
example : post.isPrivate {} = false ∧ ({} : CorporationClasses.PrivateFacts).isPrivate = true := by decide
-- No 124(1) abatement.
def ontario : ProvincialAllocation.Establishment := ⟨35, true, 100, 100⟩
example : post.abatement 12000000000 0 [ontario] = 0 := by decide

-- A subsidiary Canada Post controls: also not private.
example : ({ controlledByPrescribed := true } : Corporation).isPrivate {} = false := by decide

-- An unlisted federal Crown corporation wholly owned by the Crown stays exempt under 149(1)(d).
example : ({ crown := some .other } : Corporation).exemptUnder crownOwned = some .d := by decide

-- A private corporation with $5,000,000 of taxable income, $1,000,000 of it exempt under another Act of Parliament:
-- the abatement is 10% of $4,000,000.
example : ({} : Corporation).abatement 500000000 100000000 [ontario] = 40000000 := by decide

-- Canada Lands sells Crown land transferred to it for disposition: on account of capital.
example : ({ crown := some .canadaLands } : Corporation).landOnAccountOfCapital true = true := by decide

#guard (explain post).conclusion
