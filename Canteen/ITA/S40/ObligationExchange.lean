import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Paragraphs 40(2)(e.2), (e.3) and 53(1)(f.11), (f.12): a commercial obligation settled with new obligations of the same
# debtor, and a related-party debt loss that no other paragraph restores

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-40-2-e.2-e.3-53-1-f.11-f.12.txt`):

**40(2)(e.2)** Subject to (e.3), where any part of the consideration a debtor gives a taxpayer to settle or extinguish a
commercial obligation (80(1)) it issued to the taxpayer is one or more other commercial obligations it issues to the
taxpayer, the taxpayer's loss is A × (B − C) / B: A the loss otherwise, B the value of all the consideration, C the
value of the other obligations. **(e.3)** (e.2) does not apply, for a foreign affiliate's surplus accounts, to an
obligation that is (or would be) its excluded property.

**53(1)(f.12)** The adjusted cost base of each new commercial obligation is increased by its share, by principal amount,
of the reduction the loss suffered under (e.2). **(f.11)** Where a person (other than a non-resident or a tax-exempt
person) or an eligible Canadian partnership disposes of property to the taxpayer, neither 53(1)(f.1) (an increase to the
taxpayer's cost of the property) nor (f.2) (to the person's shares of the taxpayer) applies, and 40(2)(e.1) deemed the
capital loss nil, the taxpayer's adjusted cost base of the property is increased by the loss that would otherwise have
been realized.

The loss, the values and principal amounts, and which paragraphs apply are given; proportions round down to the cent.
-/

namespace Canteen.ITA.ObligationExchange

open Canteen

/-! ## The settled obligation's loss, 40(2)(e.2), (e.3) -/

structure Settlement where
  /-- A: the loss otherwise. -/
  lossOtherwise : Cents
  /-- B: the value of all the consideration; C: of the debtor's new commercial obligations within it. -/
  consideration : Cents
  newObligations : Cents
  /-- The principal amount of each new obligation. -/
  principals : List Cents := []
  /-- (e.3): computing a foreign affiliate's surplus accounts, for its excluded property. -/
  affiliateExcluded : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- Whether (e.2) applies. -/
def Settlement.applies (s : Settlement) : Bool := 0 < s.newObligations && 0 < s.consideration && !s.affiliateExcluded

/-- 40(2)(e.2): A × (B − C) / B. -/
def Settlement.loss (s : Settlement) : Cents :=
  if s.applies then s.lossOtherwise * (s.consideration - s.newObligations) / s.consideration else s.lossOtherwise

/-- The reduction. -/
def Settlement.reduction (s : Settlement) : Cents := s.lossOtherwise - s.loss

/-- 53(1)(f.12): the addition to a new obligation's adjusted cost base, by principal. -/
def Settlement.addition (s : Settlement) (principal : Cents) : Cents :=
  let total := s.principals.sum
  if total = 0 then 0 else s.reduction * principal / total

/-! ## A loss nil under 40(2)(e.1) that nothing else restores, 53(1)(f.11) -/

structure Transfer where
  /-- The transferor is a non-resident or exempt from Part I tax (an eligible Canadian partnership is not excluded). -/
  transferorExcluded : Bool
  /-- 53(1)(f.1) increases the taxpayer's cost, or (f.2) the transferor's shares of the taxpayer. -/
  f1Applies : Bool
  f2Applies : Bool
  /-- 40(2)(e.1) deemed the capital loss nil. -/
  e1Nil : Bool
  /-- The capital loss otherwise. -/
  lossOtherwise : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 53(1)(f.11): the addition to the taxpayer's adjusted cost base. -/
def Transfer.addition (t : Transfer) : Cents :=
  if !t.transferorExcluded && !t.f1Applies && !t.f2Applies && t.e1Nil then t.lossOtherwise else 0

def explain (s : Settlement) : Finding :=
  let m := formatCents
  ⟨s.applies, [
    if s.applies then
      ⟨s!"New obligations worth {m s.newObligations} of {m s.consideration} of consideration: the {m s.lossOtherwise} loss is {m s.loss}.", "ITA 40(2)(e.2)"⟩
    else ⟨s!"(e.2) does not apply: the loss is {m s.lossOtherwise}.", "ITA 40(2)(e.2), (e.3)"⟩,
    ⟨s!"The {m s.reduction} reduction is added to the new obligations' adjusted cost base by principal amount.", "ITA 53(1)(f.12)"⟩], []⟩

/-! ## Truths -/

/-- The loss is never more than it would otherwise be. -/
theorem loss_le (s : Settlement) : s.loss ≤ s.lossOtherwise := by
  unfold Settlement.loss; split
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm]; exact Nat.mul_le_mul_right _ (Nat.sub_le _ _))
  · exact Nat.le_refl _

/-- Loss and reduction make up the loss otherwise. -/
theorem split_whole (s : Settlement) : s.loss + s.reduction = s.lossOtherwise := by
  unfold Settlement.reduction; exact Nat.add_sub_cancel' (loss_le s)

/-- Paid only in new obligations: no loss at all. -/
theorem all_new (s : Settlement) (h : s.newObligations = s.consideration) (ha : s.applies = true) : s.loss = 0 := by
  simp [Settlement.loss, ha, h]

/-- A foreign affiliate's excluded property: the loss is unchanged. -/
theorem excluded_unchanged (s : Settlement) (h : s.affiliateExcluded = true) : s.loss = s.lossOtherwise := by
  simp [Settlement.loss, Settlement.applies, h]

/-- 53(1)(f.11) adds nothing where (f.1) already did. -/
theorem f1_first (t : Transfer) (h : t.f1Applies = true) : t.addition = 0 := by simp [Transfer.addition, h]

/-- `explain` concludes whether (e.2) applies. -/
theorem explain_sound (s : Settlement) : (explain s).conclusion = s.applies := rfl

end Canteen.ITA.ObligationExchange
