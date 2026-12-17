import Canteen.ITA.ITCIA.TreatyInterpretation

/-!
# Tests: reading Canada's tax treaties (Income Tax Conventions Interpretation Act)

Constructed examples.
-/

namespace Canteen.Tests.TreatyInterpretation

open Canteen Canteen.ITA Canteen.ITA.TreatyInterpretation

-- "Dividend" defined by the treaty partly by reference to the taxation law of the source state: the current Act.
example : meaning true true false = .currentAct := by decide
-- "Permanent establishment", fully defined in the treaty: the treaty's meaning.
example : meaning true false false = .convention := by decide
-- An undefined term, where the context requires the treaty's own sense: the treaty.
example : meaning false false true = .convention := by decide

-- A US company's Canadian branch: $1,000,000 of sales, $600,000 of expenses, $50,000 of club dues (18(1)(l), not
-- deductible), $40,000 of head office charges a competent authority agreement allows though the Act would not, and
-- $30,000 of foreign exchange gains the treaty expressly excludes: profits $1,000,000 − $640,000 = $360,000.
def branch : List Item :=
  [⟨100000000, false, true, false⟩, ⟨60000000, true, true, false⟩, ⟨5000000, true, false, false⟩,
   ⟨4000000, true, false, true⟩, ⟨3000000, false, true, true⟩]
example : profits branch = 36000000 := by decide

example : gaarApplies = true := by decide
-- A Canadian oil royalty held by a non-resident: immovable property in Canada. Shares are not (without more).
example : immovable false false true = true ∧ immovable false false false = false := by decide
-- A US-resident trust deemed resident by 94(3): resident in Canada for the treaty. A US LLC partnership with a Canadian
-- partner: not a US resident for the Canadian partner.
example : residentOfOtherState true true false = false ∧ residentOfOtherState true false true = false := by decide
example : residentOfOtherState true false false = true := by decide
-- Shares of a private company deriving their value from Canadian land (taxable Canadian property): the gain arises in
-- Canada, unless the treaty expressly provides otherwise.
example : arisesInCanada true false = true ∧ arisesInCanada true true = false := by decide

#guard (explain branch).steps.head!.claim ==
  "The profits attributable to the permanent establishment, computed as a Canadian resident would compute them, are $360,000.00."

end Canteen.Tests.TreatyInterpretation
