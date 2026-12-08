import Canteen.ITA.S96.TransferToPartnership

/-!
# Transfers to a partnership: the benefit rule of 85(1)(e.2) as 97(2)(a) reads it, and eligible derivatives

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-97-2-85-1-e.2-10.1-5-6.txt`):

**97(2)** The rollover to a Canadian partnership is not available for an eligible derivative (10.1(5)) of a taxpayer
to which 10.1(6) applies (one that marks its derivatives to market). **(a)** 85(1)(a) to (f) apply with "the
corporation" read as "all the other members of the partnership" and shares read as an interest in the partnership; so
**85(1)(e.2)** applies: where the property's value exceeds the greater of (i) the value of the consideration received
(the partnership interest included) and (ii) the elected amount determined without (e.2), and part of the excess can
reasonably be regarded as a benefit the taxpayer wanted to confer on a related person (other than a corporation wholly
owned by the taxpayer immediately after), the elected amount is that amount plus that part. (e.2)'s exception for
85(1)(g) and (h) does not reach **97(2)(b)**, which adds to the cost of the partnership interest the proceeds over the
consideration other than an interest: so the benefit, though taxed, is also added to the interest's cost.

Whether the derivative is marked to market, the value of the consideration and the benefit judgment are given.
Without the rollover the property is disposed of at its value (as 69(1)(b) requires between persons not at arm's
length). The rollover itself is `TransferToPartnership`; the corporate (e.2) is `TransferToCorporation`.
-/

namespace Canteen.ITA.PartnershipTransferBenefit

open Canteen Canteen.ITA

structure Facts where
  transfer : TransferToPartnership.Facts
  /-- 10.1(5), (6): an eligible derivative of a taxpayer that marks its derivatives to market. -/
  markedDerivative : Bool := false
  /-- (e.2)(i): the value of all the consideration received, the partnership interest included. -/
  considerationValue : Cents
  /-- (e.2): part of the excess can reasonably be regarded as a benefit conferred on a related person (not a wholly
  owned corporation of the taxpayer), and that part (all of it if not given). -/
  benefit : Bool := false
  benefitPart : Option Cents := none
  deriving Repr, Inhabited

/-- 97(2): the rollover is available. -/
def available (f : Facts) : Bool := TransferToPartnership.applies f.transfer && !f.markedDerivative

/-- The elected amount without (e.2) (or the value, without the rollover). -/
def before (f : Facts) : Cents :=
  if available f then TransferToPartnership.proceeds f.transfer else f.transfer.fairMarketValue

/-- (e.2): the excess of the value over the greater of the consideration and the elected amount. -/
def excess (f : Facts) : Cents := f.transfer.fairMarketValue - max f.considerationValue (before f)

/-- (e.2): the part added. -/
def addition (f : Facts) : Cents :=
  if available f && f.benefit then min (excess f) (f.benefitPart.getD (excess f)) else 0

/-- The proceeds of disposition. -/
def proceeds (f : Facts) : Cents := before f + addition f

/-- 97(2)(b): the change in the cost of the partnership interest, on these proceeds. -/
def interestCostChange (f : Facts) : Int :=
  if available f then
    ((proceeds f - f.transfer.boot : Nat) : Int) - ((f.transfer.boot - f.transfer.fairMarketValue : Nat) : Int)
  else 0

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨addition f > 0 || f.markedDerivative, [
    if f.markedDerivative then
      ⟨"A marked-to-market eligible derivative: 97(2) does not apply.", "ITA 97(2); 10.1(5), (6)"⟩
    else ⟨s!"Elected amount {c (before f)}; value {c f.transfer.fairMarketValue}, consideration " ++
      s!"{c f.considerationValue}: an excess of {c (excess f)}, {c (addition f)} of it a benefit to a related " ++
      "person, added.", "ITA 97(2)(a); 85(1)(e.2)"⟩,
    ⟨s!"Proceeds {c (proceeds f)}; the interest's cost changes by {interestCostChange f} cents.",
      "ITA 97(2)(b)"⟩], []⟩

/-! ## Truths -/

/-- The proceeds never exceed the property's value. -/
theorem proceeds_le (f : Facts) : proceeds f ≤ f.transfer.fairMarketValue := by
  unfold proceeds addition excess
  have hb : before f ≤ f.transfer.fairMarketValue := by
    unfold before; split
    · exact TransferToPartnership.proceeds_le_value _
    · exact Nat.le_refl _
  split
  · have h1 : min (f.transfer.fairMarketValue - max f.considerationValue (before f))
        (f.benefitPart.getD (f.transfer.fairMarketValue - max f.considerationValue (before f))) ≤
        f.transfer.fairMarketValue - before f :=
      Nat.le_trans (Nat.min_le_left _ _) (Nat.sub_le_sub_left (Nat.le_max_right _ _) _)
    have h2 := Nat.add_le_add_left h1 (before f)
    rw [Nat.add_sub_cancel' hb] at h2
    exact h2
  · simpa using hb

/-- A marked-to-market derivative goes at its value, with no rollover. -/
theorem derivative_at_value (f : Facts) (h : f.markedDerivative = true) :
    proceeds f = f.transfer.fairMarketValue := by
  simp [proceeds, before, addition, available, h]

/-- Without a benefit, (e.2) adds nothing. -/
theorem no_benefit (f : Facts) (h : f.benefit = false) : proceeds f = before f := by
  simp [proceeds, addition, h]

end Canteen.ITA.PartnershipTransferBenefit
