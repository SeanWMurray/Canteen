import Canteen.ITA.Reg5900.TransparentAffiliates

/-!
# Tests: tax paid by a shareholder affiliate on a transparent affiliate's income (Regulations 5907(1.091), (1.092))

Constructed examples.
-/

namespace Canteen.Tests.TransparentAffiliates

open Canteen Canteen.ITA Canteen.ITA.GroupTaxation Canteen.ITA.TransparentAffiliates

-- A US affiliate (the shareholder affiliate) owns a US LLC that Canada treats as a corporation but the US disregards.
-- The US affiliate pays $1,050,000 of US tax: $630,000 on its own income and $420,000 on the LLC's.
def us : Conditions := {}
example : us.applies = true := by decide
example : shareholderTax us 105000000 63000000 = 63000000 := by decide
-- The LLC's $420,000 of stand-alone tax (on taxable earnings) comes out of the US affiliate's taxable surplus and goes
-- into its underlying foreign tax.
def llc : Member := { standaloneTax := 42000000 }
example : net .taxable (adjustments us llc) = -42000000 := by decide
-- The LLC reimburses the US affiliate the $420,000: the LLC is deemed to pay the tax, and the US affiliate's surplus is
-- restored.
def llcPays : Member := { standaloneTax := 42000000, paidForTax := 42000000 }
example : transparentTax us llcPays = 42000000 := by decide
example : net .taxable (adjustments us llcPays) = 0 := by decide
-- A second LLC's $100,000 loss saves $21,000 of US tax, and the US affiliate does not pay it for the loss: the
-- saving goes into the US affiliate's taxable surplus.
example : net .taxable (adjustments us { lossSaving := 2100000 }) = 2100000 := by decide
-- A UK group relief or consolidated filing is 5907(1.1), not this rule.
example : ({ onlyAsGroupMember := true } : Conditions).applies = false := by decide
example : adjustments { onlyAsGroupMember := true } llc = [] := by decide
-- (1.092)(c): $50,000 paid between two LLCs counts as paid to and then by the US affiliate.
example : routed 5000000 = (5000000, 5000000) := by decide

#guard (explain us [llc]).conclusion
#guard !(explain { shareholderLiable := false } [llc]).conclusion
