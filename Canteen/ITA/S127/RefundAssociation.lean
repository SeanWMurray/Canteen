import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The refundable research credit for corporations associated only through rights to shares: 127.1(2.1) to (2.3)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127.1-2.1-2.3.txt`):

**127.1(2.1)** The 127(9) definitions apply. **(2.2)** A CCPC associated with another corporation only because of
256(1.2)(a) (a person's rights to shares deemed exercised, or a group's), which has issued shares to persons the other
corporation has also issued shares to, where at least one shareholder of either is not a shareholder of the other, is
not associated with the other corporation for computing the part of its refundable investment tax credit in respect of
qualified expenditures. **(2.3)** Only if the Minister is satisfied that (a) they are not otherwise associated, and (b)
the differing shareholders are not there to meet (2.2) or 127(10.22).

The association facts, the Minister's satisfaction and the taxable capital are given.
-/

namespace Canteen.ITA.RefundAssociation

open Canteen

structure Pair where
  /-- The particular corporation is a Canadian-controlled private corporation. -/
  ccpc : Bool := true
  /-- Associated with the other corporation, and would not be without 256(1.2)(a). -/
  associatedOnlyBy256_1_2a : Bool
  /-- It has issued shares to persons the other corporation has also issued shares to. -/
  commonShareholders : Bool := true
  /-- At least one shareholder of either is not a shareholder of the other. -/
  differingShareholder : Bool
  /-- (2.3)(a): the Minister is satisfied they are not otherwise associated. -/
  ministerNotOtherwise : Bool
  /-- (2.3)(b): the Minister is satisfied the differing shareholders are not there to meet (2.2) or 127(10.22). -/
  ministerNotForPurpose : Bool
  deriving Repr, DecidableEq, Inhabited

/-- 127.1(2.2), (2.3): not associated for the qualified-expenditure part of the refundable credit. -/
def Pair.dissociated (p : Pair) : Bool :=
  p.ccpc && p.associatedOnlyBy256_1_2a && p.commonShareholders && p.differingShareholder &&
    p.ministerNotOtherwise && p.ministerNotForPurpose

/-- Whether the corporation is treated as associated for that part of the refund. -/
def Pair.associatedForRefund (p : Pair) : Bool := !p.dissociated

/-- The taxable capital employed in Canada counted for the 127(10.2) expenditure limit used for that part of the
refund: its own alone when dissociated, otherwise with the other corporation's. -/
def Pair.countedCapital (p : Pair) (own other : Cents) : Cents := if p.dissociated then own else own + other

theorem needs_minister (p : Pair) (h : p.ministerNotForPurpose = false) : p.associatedForRefund = true := by
  simp [Pair.associatedForRefund, Pair.dissociated, h]

theorem counted_ge (p : Pair) (o x : Cents) : o ≤ p.countedCapital o x := by
  unfold Pair.countedCapital
  split
  · exact Nat.le_refl _
  · exact Nat.le_add_right _ _

def explain (p : Pair) : Finding :=
  ⟨p.dissociated,
    [⟨if p.dissociated then "Not associated for the refundable credit on qualified expenditures."
      else "Associated for the refundable credit.", "ITA 127.1(2.2), (2.3)"⟩], []⟩

end Canteen.ITA.RefundAssociation
