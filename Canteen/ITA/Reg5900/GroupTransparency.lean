import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.Reg5900.GroupTaxation

/-!
# Consolidated groups with related Canadian owners and transparent affiliates: Regulations 5907(1.11) to (1.13),
# (1.21) and (1.22)

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-5907-1.11-1.13-1.21-1.22.txt`):

**5907(1.11)** For 5907(1.1), a non-resident corporation that is a foreign affiliate of another Canadian corporation
related to the particular corporation (other than only because of a 251(5)(b) right) is deemed a foreign affiliate of
the particular corporation.

**(1.12)** Subsection (1.13) applies to a secondary affiliate of a consolidated group and its primary affiliate if (a)
the secondary affiliate has an equity percentage in a transparent affiliate, (b) outside the group, the secondary
affiliate (not the transparent affiliate) would be liable for tax on the transparent affiliate's income or loss, and
(c) the primary affiliate pays the tax (or gets the refund) on it. **(1.13)** Then (a) for 5907(1.1)(a)(iv) and
(b)(i), to the extent the secondary affiliate's stand-alone tax rises because of the transparent affiliate's income,
that income is deemed included in the secondary affiliate's exempt, hybrid or taxable surplus (whichever it increases
for the transparent affiliate), and the tax on it is deemed to reduce that same surplus; and (b) for (1.1)(a)(v) and
(b)(ii), a loss of the transparent affiliate that reduces the group's tax is deemed the secondary affiliate's loss,
reducing its surplus as it reduces the transparent affiliate's.

**(1.21)** Subsection (1.22) applies if a shareholder affiliate has an equity percentage in a transparent affiliate and,
under its country's law, it (not the transparent affiliate) is liable for tax on the transparent affiliate's income or
loss. **(1.22)** For 5907(1.2) (group relief), a loss of the transparent affiliate deducted by the shareholder affiliate
is deemed the shareholder affiliate's loss, reducing its exempt, hybrid or taxable surplus as it reduces the
transparent affiliate's.

The stand-alone taxes, income, losses and the surplus each affects are given; the group adjustments are `GroupTaxation`.
-/

namespace Canteen.ITA.GroupTransparency

open Canteen Canteen.ITA GroupTaxation

/-- (1.11): a related Canadian corporation's affiliate counts as the corporation's affiliate for (1.1). -/
def deemedAffiliate (affiliateOfRelated relatedOnlyBy251_5b : Bool) : Bool := affiliateOfRelated && !relatedOnlyBy251_5b

/-- A transparent affiliate below a group member (or a shareholder affiliate). -/
structure Transparent where
  /-- The income the member is taxed on for it, and the surplus that income increases for the transparent affiliate. -/
  income : Cents := 0
  incomeCategory : Category := .taxable
  /-- The member's added stand-alone tax because of that income. -/
  addedTax : Cents := 0
  /-- A loss of the transparent affiliate used by the group (or the shareholder affiliate), the surplus it reduces,
  and the tax it saves. -/
  loss : Cents := 0
  lossCategory : Category := .taxable
  lossSaving : Cents := 0
  deriving Repr, DecidableEq

/-- (1.12): the conditions. -/
def applies13 (equityPercentage memberWouldBeLiable primaryPays : Bool) : Bool :=
  equityPercentage && memberWouldBeLiable && primaryPays

/-- (1.13)(a)(A): the secondary affiliate's own surplus, increased by the transparent affiliate's income. -/
def memberSurplus (t : Transparent) : Adj := ⟨t.incomeCategory, t.income, 0⟩

/-- (1.13)(a)(B), (b): the transparent affiliate's income tax and loss, as parts of the secondary affiliate for the
primary affiliate's (1.1) adjustments. -/
def asMember (t : Transparent) : Member :=
  { standaloneTax := t.addedTax, taxCategory := t.incomeCategory, lossSaving := t.lossSaving,
    lossCategory := t.lossCategory }

/-- (1.13)(b), (1.22)(b): the member's (or shareholder affiliate's) surplus, reduced by the transparent affiliate's
loss. -/
def lossSurplus (t : Transparent) : Adj := ⟨t.lossCategory, -(t.loss : Int), 0⟩

/-- (1.21), (1.22): under group relief, the shareholder affiliate's loss for (1.2) adjustments. -/
def asReliefLoss (t : Transparent) : Member := { lossSaving := t.lossSaving, lossCategory := t.lossCategory }

def explain (t : Transparent) : Finding :=
  let as := primaryAdjustments (asMember t)
  ⟨decide (net t.incomeCategory as ≠ 0), [
    ⟨s!"Primary affiliate's {repr t.incomeCategory} surplus moves {net t.incomeCategory as}¢ for the transparent affiliate.",
      "ITR 5907(1.12), (1.13)"⟩], []⟩

/-! ## Truths -/

/-- A relationship resting only on a 251(5)(b) right does not bring the affiliate into the group. -/
theorem right_only : deemedAffiliate true true = false := rfl

/-- The transparent affiliate's tax reduces the primary affiliate's surplus in the category its income increased. -/
theorem tax_follows_income (t : Transparent) (h : t.lossSaving = 0) :
    net t.incomeCategory (primaryAdjustments (asMember t)) = -(t.addedTax : Int) := by
  cases hc : t.incomeCategory <;> cases hl : t.lossCategory <;>
    simp [net, primaryAdjustments, asMember, adj, hc, hl, h]

/-- The secondary affiliate's surplus rises by exactly the transparent affiliate's income. -/
theorem income_in_surplus (t : Transparent) : (memberSurplus t).surplus = t.income := rfl

/-- The loss reduces the same category of surplus for the member as for the transparent affiliate. -/
theorem loss_same_category (t : Transparent) : (lossSurplus t).category = t.lossCategory := rfl

/-- `explain` concludes whether the primary affiliate's surplus moves. -/
theorem explain_sound (t : Transparent) :
    (explain t).conclusion = decide (net t.incomeCategory (primaryAdjustments (asMember t)) ≠ 0) := rfl

end Canteen.ITA.GroupTransparency
