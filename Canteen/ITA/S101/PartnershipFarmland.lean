import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 101: restricted farm losses on farmland a partnership disposes of

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-101.txt`):

**101** A member of a partnership at the end of a partnership year in which the partnership disposed of land used in
its farming business may deduct, in the member's year in which that partnership year ends, 1/2 of the total of its
farming losses for that year and preceding years ending after 1971, each only to the extent that the loss (a) was not
deductible because of section 31, (b) was not deducted in computing taxable income for this or an earlier year, (c) did
not exceed the member's proportion (its farming loss over the partnership's) of the partnership's property taxes (other
than income taxes and transfer taxes) and interest on money borrowed to buy the land, or owing for it, included in the
partnership's farming loss for the year, and (d) did not exceed twice the member's taxable capital gain from the
disposition, less the losses of earlier years counted under this section.

So the land's carrying costs that the restricted farm loss rule kept out of income come back against the gain, up to
the gain. The losses, taxes, interest and the taxable capital gain are given, year by year in order; each (c) proportion
is rounded down to the cent. The restricted farm loss itself is `RestrictedFarmLoss`.
-/

namespace Canteen.ITA.PartnershipFarmland

open Canteen

structure Year where
  /-- (a): the member's farming loss for the year not deductible because of section 31. -/
  restricted : Cents
  /-- (b): the part already deducted under 111(1)(c). -/
  deducted : Cents := 0
  /-- (c): the partnership's property taxes and land interest included in its farming loss, the member's farming loss
  and the partnership's farming loss. -/
  taxesAndInterest : Cents
  memberLoss : Cents
  partnershipLoss : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (a) to (c): the year's loss that can count. -/
def Year.eligible (y : Year) : Cents :=
  let c := if y.partnershipLoss = 0 then 0
    else y.taxesAndInterest * min y.memberLoss y.partnershipLoss / y.partnershipLoss
  min (y.restricted - y.deducted) c

/-- (d): earlier years first, each up to what is left of twice the taxable capital gain. -/
def capped : Cents → List Cents → List Cents
  | _, [] => []
  | room, x :: xs => min x room :: capped (room - min x room) xs

/-- The losses counted. -/
def counted (years : List Year) (taxableGain : Cents) : Cents :=
  (capped (2 * taxableGain) (years.map Year.eligible)).sum

/-- Section 101: the deduction, half the losses counted. -/
def deduction (years : List Year) (taxableGain : Cents) : Cents := counted years taxableGain / 2

def explain (years : List Year) (taxableGain : Cents) : Finding :=
  let c := formatCents
  ⟨deduction years taxableGain > 0, [
    ⟨s!"Restricted farm losses from the land's taxes and interest, not yet deducted: " ++
      s!"{c (counted years taxableGain)} counted, up to twice the taxable capital gain of {c taxableGain}.",
      "ITA 101(a)–(d)"⟩,
    ⟨s!"Half is deducted: {c (deduction years taxableGain)}.", "ITA 101"⟩], []⟩

/-! ## Truths -/

theorem capped_le (room : Cents) (xs : List Cents) : (capped room xs).sum ≤ room := by
  induction xs generalizing room with
  | nil => exact Nat.zero_le _
  | cons x xs ih =>
    simp only [capped, List.sum_cons]
    have h1 := ih (room - min x room)
    have h2 : min x room ≤ room := Nat.min_le_right _ _
    have h3 : min x room + (room - min x room) = room := Nat.add_sub_cancel' h2
    calc _ ≤ min x room + (room - min x room) := Nat.add_le_add_left h1 _
      _ = room := h3

/-- (d): the deduction is never more than the taxable capital gain. -/
theorem deduction_le (years : List Year) (g : Cents) : deduction years g ≤ g := by
  unfold deduction counted
  have := capped_le (2 * g) (years.map Year.eligible)
  exact Nat.div_le_of_le_mul this

/-- (b): a loss fully deducted already counts for nothing. -/
theorem deducted_nil (y : Year) (h : y.restricted ≤ y.deducted) : y.eligible = 0 := by
  simp [Year.eligible, Nat.sub_eq_zero_of_le h]

end Canteen.ITA.PartnershipFarmland
