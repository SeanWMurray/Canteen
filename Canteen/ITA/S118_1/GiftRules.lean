import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 118.1(8) to (12) and (17): partnership gifts, commuters, certified values, ecological servitudes, ordering

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-118.1-8-12-17.txt`):

**118.1(8)** A member of a partnership at the end of its fiscal period is deemed to make its share of the eligible amount
of a gift the partnership made, in the member's year in which the period ends.

**118.1(9)** An individual who lived near the border throughout the year, commuted to a principal place of employment or
business in the United States, and had that as the chief source of income, may treat gifts to United States charitable
organizations (deductible under the Internal Revenue Code) as made to a registered charity.

**118.1(10), (10.1)** The value of a cultural object is the one the Canadian Cultural Property Export Review Board
determines; a value the Board or the Minister of the Environment determines (or redetermines) within two years
before a gift is deemed its value and the proceeds (the last such amount). **(11)** Reassessments to give effect to them.

**118.1(12)** For an ecological gift, the value (and, subject to (6), the proceeds) is the value certified by the Minister of
the Environment: (a) for land, its value; (b) for a servitude, covenant or easement, the greater of its value otherwise
determined and the reduction in the land's value from the gift.

**118.1(17)** For 118.1(16) loanbacks, the consideration or property counted against a gift is reduced by what was already
applied to reduce an earlier gift.

The partnership's share, the commuting conditions, the certified values, and the loanback amounts are given.
-/

namespace Canteen.ITA.GiftRules

/-- (8): a member's share of a partnership's gift, by a fraction. -/
def partnerShare (eligible num den : Nat) : Cents := if den = 0 then 0 else eligible * num / den

/-- (9): a gift to a United States charity counts as one to a registered charity. -/
structure Commuter where
  livedNearBorder : Bool
  commutedToUS : Bool
  chiefSourceUS : Bool
  /-- The gift would be deductible under the Internal Revenue Code. -/
  irsDeductible : Bool
  deriving Repr, DecidableEq, Inhabited

def Commuter.qualifies (c : Commuter) : Bool := c.livedNearBorder && c.commutedToUS && c.chiefSourceUS && c.irsDeductible

/-- (10), (10.1): the value used: the last certified value within two years, if any. -/
def certifiedValue (otherwise : Cents) (certified : Option Cents) : Cents := certified.getD otherwise

/-- (12): an ecological gift's value and proceeds. -/
inductive Ecological where
  | land (certified : Cents)
  /-- (b): a servitude, covenant or easement: its value otherwise, and the reduction in the land's value. -/
  | servitude (value reduction : Cents)
  deriving Repr, DecidableEq, Inhabited

def Ecological.value : Ecological → Cents
  | .land v => v
  | .servitude v r => max v r

/-- (17): the loanback amounts, less what earlier gifts already absorbed. -/
def remainingLoanback (amount appliedBefore : Cents) : Cents := amount - appliedBefore

def explain (e : Ecological) : Finding :=
  ⟨true, [⟨s!"The ecological gift is valued at {formatCents e.value}.", "ITA 118.1(12)"⟩], []⟩

/-! ## Truths -/

/-- (8): a partner's share never exceeds the partnership's gift. -/
theorem share_le (e n d : Nat) (h : n ≤ d) : partnerShare e n d ≤ e := by
  unfold partnerShare; split
  · exact Nat.zero_le _
  · rename_i hd
    calc e * n / d ≤ e * d / d := Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
      _ = e := Nat.mul_div_cancel _ (Nat.pos_of_ne_zero hd)

/-- (12)(b): a servitude is never valued below the loss in the land's value. -/
theorem servitude_ge (v r : Cents) : r ≤ (Ecological.servitude v r).value := Nat.le_max_right _ _

/-- (17): a loanback already applied to earlier gifts is not counted again. -/
theorem no_double (a b : Cents) (h : a ≤ b) : remainingLoanback a b = 0 := Nat.sub_eq_zero_of_le h

end Canteen.ITA.GiftRules
