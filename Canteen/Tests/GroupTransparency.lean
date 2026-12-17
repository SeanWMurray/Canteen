import Canteen.ITA.Reg5900.GroupTransparency

/-!
# Tests: consolidated groups with related Canadian owners and transparent affiliates (Regulations 5907(1.11) to (1.13),
# (1.21), (1.22))

Constructed examples.
-/

namespace Canteen.Tests.GroupTransparency

open Canteen Canteen.ITA Canteen.ITA.GroupTaxation Canteen.ITA.GroupTransparency

-- (1.11): Canco's sister Canadian corporation owns an Australian company in Canco's Australian tax consolidated group:
-- it counts as Canco's affiliate for 5907(1.1). Related only through an option (251(5)(b)): it does not.
example : deemedAffiliate true false = true ∧ deemedAffiliate true true = false := by decide

-- An Australian secondary affiliate owns a unit trust that Australia taxes through it ($500,000 of active business
-- income, exempt earnings in Canada), raising its stand-alone tax by $150,000; the head company pays it.
def trust : Transparent := { income := 50000000, incomeCategory := .exempt, addedTax := 15000000 }
example : applies13 true true true = true := by decide
-- The secondary affiliate's exempt surplus rises by $500,000...
example : (memberSurplus trust).surplus = 50000000 := by decide
-- ...and the $150,000 comes out of the head company's exempt surplus (exempt surplus carries no underlying tax).
example : net .exempt (primaryAdjustments (asMember trust)) = -15000000 := by decide
-- A $200,000 hybrid-surplus loss of another trust saves the group $60,000: hybrid surplus moves for both.
def lossTrust : Transparent := { loss := 20000000, lossCategory := .hybrid, lossSaving := 6000000 }
example : (lossSurplus lossTrust).surplus = -20000000 := by decide
example : net .hybrid (primaryAdjustments (asMember lossTrust)) = 6000000 := by decide
-- (1.21), (1.22): a UK shareholder affiliate claiming its transparent affiliate's $200,000 loss under group relief:
-- the loss is its own for 5907(1.2), and reduces its hybrid surplus.
example : net .hybrid (reliefAdjustments (asReliefLoss lossTrust)) = 6000000 := by decide

#guard (GroupTransparency.explain trust).conclusion
#guard !(GroupTransparency.explain {}).conclusion
