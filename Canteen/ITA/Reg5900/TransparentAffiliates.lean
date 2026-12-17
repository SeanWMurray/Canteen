import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.Reg5900.GroupTaxation

/-!
# Tax paid by a shareholder affiliate on a transparent affiliate's income: Regulations 5907(1.091), (1.092)

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-5907-1.091-1.092.txt`):

**5907(1.091)** Subsection (1.092) applies to foreign income or profits tax paid by, or refunded to, a foreign affiliate
(the *shareholder affiliate*) for a year on its own income or loss and that of another foreign affiliate (the
*transparent affiliate*) if (a) the shareholder affiliate has an equity percentage in the transparent affiliate, (b) the
tax is paid to or refunded by a foreign government, and (c) under that country's law the shareholder affiliate, and not
the transparent affiliate, is liable for it (other than solely as a member of a consolidated group).

**5907(1.092)** Then (a) for the shareholder affiliate, (i) the tax actually paid (or refunded) is ignored, (ii) the tax
it would have paid alone, without the transparent affiliate's income, is deemed paid, (iii) reductions or refunds from
its own losses are refunds for the loss year, (iv) the tax the transparent affiliate would have paid alone reduces the
shareholder affiliate's exempt, hybrid or taxable surplus (whichever it would have reduced for the transparent
affiliate), with the hybrid or taxable part added to its hybrid underlying tax or underlying foreign tax, and (v)
reductions or refunds from the transparent affiliate's losses are added back to the surplus the loss reduced, with the
matching underlying tax taken out; (b) a payment by the transparent affiliate to the shareholder affiliate for the tax
it would have paid alone is a payment of that tax by the transparent affiliate, and is added to the shareholder
affiliate's surplus (with the matching underlying tax out); a payment by the shareholder affiliate to the transparent
affiliate for a reduction from the transparent affiliate's loss or credit is deducted from the shareholder affiliate's
surplus (and underlying tax added) for the loss year, and is a refund to the transparent affiliate for that year; and
(c) a payment between two transparent affiliates of the same shareholder affiliate is deemed paid through it.

These are the same adjustments as for a consolidated group's primary affiliate (5907(1.1)), and are computed with
`GroupTaxation`; the stand-alone taxes, loss savings, payments and categories are given.
-/

namespace Canteen.ITA.TransparentAffiliates

open Canteen Canteen.ITA GroupTaxation

/-- (1.091): the conditions. -/
structure Conditions where
  equityPercentage : Bool := true
  foreignTax : Bool := true
  /-- The shareholder affiliate, not the transparent affiliate, is liable under the foreign law... -/
  shareholderLiable : Bool := true
  /-- ...and not solely as a member of a consolidated or combined group (which is 5907(1.1)). -/
  onlyAsGroupMember : Bool := false
  deriving Repr, DecidableEq

def Conditions.applies (c : Conditions) : Bool :=
  c.equityPercentage && c.foreignTax && c.shareholderLiable && !c.onlyAsGroupMember

/-- (1.092)(a)(i), (ii): the shareholder affiliate's tax paid for the year: its stand-alone tax if the subsection
applies, otherwise what it actually paid. -/
def shareholderTax (c : Conditions) (actual standalone : Cents) : Cents := if c.applies then standalone else actual

/-- (1.092)(a)(iv), (v), (b): the shareholder affiliate's surplus and underlying tax adjustments for a transparent
affiliate. -/
def adjustments (c : Conditions) (t : Member) : List Adj := if c.applies then primaryAdjustments t else []

/-- (1.092)(b)(i)(A), (ii)(B): the transparent affiliate's deemed tax paid and deemed refund. -/
def transparentTax (c : Conditions) (t : Member) : Cents := if c.applies then memberTaxPaid t else 0
def transparentRefund (c : Conditions) (t : Member) : Cents := if c.applies then memberRefund t else 0

/-- (1.092)(c): a payment between transparent affiliates is two payments through the shareholder affiliate (from the
payer, then to the payee). -/
def routed (amount : Cents) : Cents × Cents := (amount, amount)

def explain (c : Conditions) (ts : List Member) : Finding :=
  let as := ts.flatMap (adjustments c)
  ⟨c.applies, [
    ⟨if c.applies then s!"Shareholder affiliate: taxable surplus {net .taxable as}¢, hybrid {net .hybrid as}¢, exempt {net .exempt as}¢."
      else "5907(1.092) does not apply.", "ITR 5907(1.091), (1.092)"⟩], []⟩

/-! ## Truths -/

/-- Consolidated filing alone is 5907(1.1), not this rule. -/
theorem consolidated_excluded (c : Conditions) (h : c.onlyAsGroupMember = true) : c.applies = false := by
  simp [Conditions.applies, h]

/-- The shareholder affiliate bears only its stand-alone tax. -/
theorem standalone_only (c : Conditions) (a s : Cents) (h : c.applies = true) : shareholderTax c a s = s := by
  simp [shareholderTax, h]

/-- A transparent affiliate that pays its own stand-alone tax, and is paid for its losses, leaves the shareholder
affiliate's surplus where it was. -/
theorem settled_neutral (c : Conditions) (t : Member) (h : c.applies = true) (hc : t.taxCategory = t.lossCategory)
    (h1 : t.paidForTax = t.standaloneTax) (h2 : t.paidForLoss = t.lossSaving) :
    net t.taxCategory (adjustments c t) = 0 := by
  simp only [adjustments, h, ite_true]; exact GroupTaxation.settled_neutral t hc h1 h2

/-- Unless the rule applies, nothing is adjusted. -/
theorem off_nothing (c : Conditions) (t : Member) (h : c.applies = false) : adjustments c t = [] := by
  simp [adjustments, h]

/-- `explain` concludes whether the rule applies. -/
theorem explain_sound (c : Conditions) (ts : List Member) : (explain c ts).conclusion = c.applies := rfl

end Canteen.ITA.TransparentAffiliates
