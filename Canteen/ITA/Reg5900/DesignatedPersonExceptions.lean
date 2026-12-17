import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.Reg5900.AffiliateEarnings
import Canteen.ITA.Reg5900.AffiliateEarningsRules

/-!
# Designated-person exceptions for transfers on the way out of the group: Regulation 5907(2.01) and (2.011)

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-5907-2.01-2.011.txt`):

**5907(2.01)** Subparagraphs (2)(f)(ii) and (j)(iii) and subsection (5.1) do not apply to a disposition of property by
a foreign affiliate of a taxpayer to another foreign affiliate of the taxpayer if (a) the only consideration is shares
of the other affiliate and the other affiliate's assumption of debts or obligations of the transferor that arose in the
ordinary course of the business the property relates to, (b) all the shares of the other affiliate the transferor owns
immediately after are disposed of, within 90 days of the day of the disposition, to a person or partnership that is not
then a designated person or partnership in respect of the taxpayer, and (c) the property is not disposed of by the
other affiliate as part of the same series.

**5907(2.011)** The same provisions do not apply if (a) the disposition is one referred to in 15(1.5)(c)(i) (a foreign
merger, absorption or amalgamation-type transfer), (b) all the shares of the other affiliate are owned, at a time within
180 days after the day of the disposition, by a person or partnership that is not then a designated person or
partnership in respect of the taxpayer, and (c) the property is not disposed of by the other affiliate as part of the
same series.

The effect: a foreign rollover to a sister affiliate that is about to leave the group is treated as an ordinary
disposition, so its gain is in earnings (it is not excluded under (2)(f)(ii)), its loss is deductible (it is not
excluded under (j)(iii)), and 5907(5.1) does not deem the proceeds to be cost. The consideration, the timing, the
designated status of the buyer and the series are given.
-/

namespace Canteen.ITA.DesignatedPersonExceptions

open Canteen

/-- The consideration for the transfer to the other affiliate. -/
inductive Consideration where
  /-- Only shares of the other affiliate. -/
  | sharesOnly
  /-- Shares plus assumption of ordinary-course debts of the business the property relates to. -/
  | sharesAndOrdinaryDebt
  /-- Anything else (cash, non-ordinary debt, other property). -/
  | other
  deriving Repr, DecidableEq, Inhabited

def Consideration.qualifies : Consideration → Bool
  | .other => false
  | _ => true

/-- The route by which the other affiliate leaves the group. -/
inductive Route where
  /-- (2.01): the transferor sells all the other affiliate's shares it received, `daysLater` days after the transfer,
  to a buyer whose designated status at the sale is `buyerDesignated`. -/
  | shareSale (consideration : Consideration) (daysLater : Nat) (buyerDesignated : Bool)
  /-- (2.011): a 15(1.5)(c)(i) disposition; all the other affiliate's shares are owned by a holder whose designated
  status is `ownerDesignated`, `daysLater` days after the transfer. -/
  | foreignMerger (daysLater : Nat) (ownerDesignated : Bool)
  /-- Neither: the other affiliate stays in the group. -/
  | stays
  deriving Repr, DecidableEq, Inhabited

/-- A transfer of property by one foreign affiliate of the taxpayer to another. -/
structure Transfer where
  route : Route
  /-- The other affiliate disposes of the property as part of the same series ((2.01)(c), (2.011)(c)). -/
  propertySoldInSeries : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (2.01). -/
def Transfer.under201 (t : Transfer) : Bool :=
  match t.route with
  | .shareSale c d designated => c.qualifies && decide (d ≤ 90) && !designated && !t.propertySoldInSeries
  | _ => false

/-- (2.011). -/
def Transfer.under2011 (t : Transfer) : Bool :=
  match t.route with
  | .foreignMerger d designated => decide (d ≤ 180) && !designated && !t.propertySoldInSeries
  | _ => false

/-- The exclusions in (2)(f)(ii), (2)(j)(iii) and (5.1) are switched off. -/
def Transfer.excepted (t : Transfer) : Bool := t.under201 || t.under2011

/-- (2)(f): revenue from the transfer, with the designated-rollover exclusion switched off when excepted. -/
def Transfer.revenue (t : Transfer) (r : AffiliateEarnings.Revenue) : AffiliateEarnings.Revenue :=
  if t.excepted then { r with designatedRollover := false } else r

/-- (2)(j): a loss on the transfer, with the designated-deferral exclusion switched off when excepted. -/
def Transfer.expense (t : Transfer) (e : AffiliateEarnings.Expense) : AffiliateEarnings.Expense :=
  if t.excepted then { e with designatedDeferral := false } else e

/-- (5.1): the cost-proceeds rule does not apply when excepted. -/
def Transfer.rollover (t : Transfer) (r : AffiliateEarningsRules.Rollover) : AffiliateEarningsRules.Rollover :=
  if t.excepted then { r with applies := false } else r

def explain (t : Transfer) : Finding :=
  ⟨t.excepted,
    [⟨if t.under201 then "Shares of the transferee sold to a non-designated buyer within 90 days: the exclusions do not apply."
      else if t.under2011 then "Foreign merger transferee owned by a non-designated person within 180 days: the exclusions do not apply."
      else "The designated-person exclusions in 5907(2)(f)(ii), (j)(iii) and (5.1) apply as usual.",
      "ITR 5907(2.01), (2.011)"⟩],
    ["the consideration", "the timing", "the buyer's designated status", "the series"]⟩

/-! ## Truths -/

/-- A transfer to an affiliate that stays in the group is never excepted. -/
theorem stays_not_excepted (t : Transfer) (h : t.route = .stays) : t.excepted = false := by
  simp [Transfer.excepted, Transfer.under201, Transfer.under2011, h]

/-- If the property itself is sold in the series, neither exception applies. -/
theorem series_blocks (t : Transfer) (h : t.propertySoldInSeries = true) : t.excepted = false := by
  unfold Transfer.excepted Transfer.under201 Transfer.under2011
  cases t.route <;> simp [h]

/-- A sale to a designated buyer is never excepted under (2.01). -/
theorem designated_buyer (c : Consideration) (d : Nat) (s : Bool) :
    (Transfer.mk (.shareSale c d true) s).excepted = false := by
  simp [Transfer.excepted, Transfer.under201, Transfer.under2011]

/-- Cash or other boot takes the transfer out of (2.01). -/
theorem boot_blocks (d : Nat) (b s : Bool) : (Transfer.mk (.shareSale .other d b) s).excepted = false := by
  simp [Transfer.excepted, Transfer.under201, Transfer.under2011, Consideration.qualifies]

/-- Excepted revenue is added under (2)(f) whenever the foreign law does not otherwise include it. -/
theorem excepted_revenue_added (t : Transfer) (r : AffiliateEarnings.Revenue) (h : t.excepted = true)
    (hl : r.includedUnderLaw = false) : (t.revenue r).added = r.amount := by
  simp [Transfer.revenue, h, AffiliateEarnings.Revenue.added, hl]

/-- An excepted transfer is not a 5907(5.1) cost rollover: the proceeds are the ordinary ones. -/
theorem excepted_proceeds (t : Transfer) (r : AffiliateEarningsRules.Rollover) (h : t.excepted = true) :
    (t.rollover r).proceeds = r.otherwise := by
  simp [Transfer.rollover, h, AffiliateEarningsRules.Rollover.proceeds]

/-- Without the exception, nothing changes. -/
theorem not_excepted_unchanged (t : Transfer) (r : AffiliateEarnings.Revenue) (e : AffiliateEarnings.Expense)
    (h : t.excepted = false) : t.revenue r = r ∧ t.expense e = e := by
  simp [Transfer.revenue, Transfer.expense, h]

/-- `explain` concludes whether the exclusions are switched off. -/
theorem explain_sound (t : Transfer) : (explain t).conclusion = t.excepted := rfl

end Canteen.ITA.DesignatedPersonExceptions
