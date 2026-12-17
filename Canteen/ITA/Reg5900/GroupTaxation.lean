import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Foreign consolidated returns and group loss relief in surplus: Regulation 5907(1.1), (1.2)

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-5907-1.1-1.2.txt`):

**5907(1.1)** If two or more foreign affiliates of a Canadian corporation determine their income or profits tax in a
country on a consolidated or combined basis, and one (the primary affiliate) pays or claims refunds for the group: (a)
the primary affiliate's actual tax is ignored and the tax it would have paid alone is deemed paid; (iv) the tax each
secondary affiliate would have paid alone is deducted from the primary affiliate's exempt, hybrid or taxable surplus
(whichever it would have reduced for the secondary), and for hybrid and taxable surplus added to the primary's hybrid
underlying tax or underlying foreign tax; (v) a reduction or refund of group tax because of a secondary affiliate's loss
is added to the primary's surplus of the kind the loss reduced, and deducted from its underlying tax; and (b) (i) an
amount a secondary pays the primary for its tax is the secondary's tax payment and is added back to the primary's
surplus (deducted from its underlying tax), and (ii) an amount the primary pays a secondary for its loss or credit is
deducted from the primary's surplus (added to its underlying tax) and is a refund to the secondary.

**5907(1.2)** If an affiliate deducts another affiliate's loss in the same country (group relief), the taxpaying
affiliate's actual tax is ignored and the tax it would have paid without the loss is deemed paid; the tax saving is
added to its surplus of the kind the loss reduced (and deducted from its underlying tax); and a payment for the loss is
deducted from that surplus (added to its underlying tax) and is a refund to the loss affiliate.

The stand-alone taxes, the savings, the payments and the kind of surplus each relates to are given.
-/

namespace Canteen.ITA.GroupTaxation

open Canteen

inductive Category where
  | exempt | hybrid | taxable
  deriving Repr, DecidableEq, Inhabited

/-- An adjustment to the primary (or taxpaying) affiliate's surplus of a kind, and the opposite adjustment to its
underlying foreign tax (hybrid underlying tax for hybrid surplus; none for exempt surplus). -/
structure Adj where
  category : Category
  surplus : Int
  underlyingTax : Int
  deriving Repr, DecidableEq, Inhabited

def adj (c : Category) (s : Int) : Adj := ⟨c, s, if c = .exempt then 0 else -s⟩

/-- A secondary affiliate of a consolidated group (or the loss affiliate of a group relief claim). -/
structure Member where
  /-- The tax it would have paid alone, and the surplus it would have reduced. -/
  standaloneTax : Cents := 0
  taxCategory : Category := .taxable
  /-- (1.1)(b)(i): paid to the primary affiliate for that tax. -/
  paidForTax : Cents := 0
  /-- (1.1)(a)(v), (1.2)(c): the reduction or refund of the group's tax because of its loss, and the surplus the loss
  reduced. -/
  lossSaving : Cents := 0
  lossCategory : Category := .taxable
  /-- (1.1)(b)(ii), (1.2)(d): paid to it for the loss. -/
  paidForLoss : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 5907(1.1)(a)(iv), (v), (b): the primary affiliate's adjustments for one secondary affiliate. -/
def primaryAdjustments (m : Member) : List Adj :=
  [adj m.taxCategory (-(m.standaloneTax : Int)), adj m.taxCategory m.paidForTax,
   adj m.lossCategory m.lossSaving, adj m.lossCategory (-(m.paidForLoss : Int))]

/-- 5907(1.2)(c), (d): the taxpaying affiliate's adjustments for a loss affiliate (no tax is borne for it). -/
def reliefAdjustments (m : Member) : List Adj :=
  [adj m.lossCategory m.lossSaving, adj m.lossCategory (-(m.paidForLoss : Int))]

/-- The secondary's deemed tax payment and the loss affiliate's deemed refund. -/
def memberTaxPaid (m : Member) : Cents := m.paidForTax
def memberRefund (m : Member) : Cents := m.paidForLoss

/-- The net change to a kind of surplus. -/
def net (c : Category) (as : List Adj) : Int := ((as.filter (·.category = c)).map (·.surplus)).sum

def explain (ms : List Member) : Finding :=
  let as := ms.flatMap primaryAdjustments
  ⟨decide (net .taxable as < 0), [
    ⟨s!"Primary affiliate: exempt surplus {net .exempt as}¢, hybrid {net .hybrid as}¢, taxable {net .taxable as}¢.",
      "ITR 5907(1.1)"⟩], []⟩

/-! ## Truths -/

/-- Exempt surplus carries no underlying foreign tax. -/
theorem exempt_no_tax (s : Int) : (adj .exempt s).underlyingTax = 0 := rfl

/-- For taxable and hybrid surplus, the underlying tax moves opposite to the surplus. -/
theorem mirror (c : Category) (s : Int) (h : c ≠ .exempt) : (adj c s).underlyingTax = -(adj c s).surplus := by
  simp [adj, h]

private theorem cancel (t l : Int) : -t + t + (l + -l) = 0 := by omega

/-- A secondary affiliate that pays the primary its stand-alone tax, and is paid for its loss, leaves the primary's
surplus where it was. -/
theorem settled_neutral (m : Member) (h : m.taxCategory = m.lossCategory) (h1 : m.paidForTax = m.standaloneTax)
    (h2 : m.paidForLoss = m.lossSaving) : net m.taxCategory (primaryAdjustments m) = 0 := by
  simp [net, primaryAdjustments, adj, h, h1, h2]
  omega

/-- Under group relief, a loss paid for in full changes nothing in the taxpaying affiliate's surplus. -/
theorem relief_paid_neutral (m : Member) (h : m.paidForLoss = m.lossSaving) : net m.lossCategory (reliefAdjustments m) = 0 := by
  simp [net, reliefAdjustments, adj, h]
  omega

/-- `explain` concludes whether the primary affiliate's taxable surplus goes down. -/
theorem explain_sound (ms : List Member) :
    (explain ms).conclusion = decide (net .taxable (ms.flatMap primaryAdjustments) < 0) := rfl

end Canteen.ITA.GroupTaxation
