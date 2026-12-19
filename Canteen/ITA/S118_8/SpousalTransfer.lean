import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Transfer of unused credits from a spouse or common-law partner (118.8)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-118.8.txt`):

**118.8** An individual married or in a common-law partnership at any time in the year (other than one living apart
at the end of the year, and for 90 days beginning in the year, because of a breakdown of the relationship) deducts
A + B − C, where A is the tuition credit the spouse transfers for the year (118.81); B is the spouse's credits for an
infirm child under 18 (118(1) B (b.1)), age (118(2)), pension income (118(3)) and disability (118.3(1)); and C is the
excess of (a) the spouse's tax after only the single-status, Canada employment, 118.01 to 118.07, disability, carried
forward tuition and CPP and EI credits (118(1) B (c), 118(10), 118.01 to 118.07, 118.3, 118.61, 118.7), over (b) the
lesser of the spouse's 118.5 tuition credit and the spouse's tax after all the credits in 118 to 118.07, 118.3, 118.61
and 118.7.

Each credit and tax amount is given; they come from the credit modules.
-/

namespace Canteen.ITA.SpousalTransfer

open Canteen

structure Spouse where
  /-- A: the tuition credit transferred (118.81). -/
  tuitionTransferred : Cents := 0
  /-- B: the infirm child, age, pension and disability credits. -/
  transferable : Cents
  /-- C(a): the spouse's tax after only the listed credits. -/
  taxBefore : Cents
  /-- C(b)(i): the spouse's 118.5 tuition credit. -/
  ownTuition : Cents := 0
  /-- C(b)(ii): the spouse's tax after all the credits in 118 to 118.07, 118.3, 118.61 and 118.7. -/
  taxAfter : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- C. -/
def spouseUse (s : Spouse) : Cents := s.taxBefore - min s.ownTuition s.taxAfter

/-- 118.8: A + B − C; nothing for a separated individual. -/
def transfer (separated : Bool) (s : Spouse) : Cents :=
  if separated then 0 else s.tuitionTransferred + s.transferable - spouseUse s

def explain (separated : Bool) (s : Spouse) : Finding :=
  let f := formatCents
  ⟨transfer separated s > 0,
    [⟨if separated then "Separated at year end because of a breakdown: nothing is transferred."
      else s!"Transferable {f (s.tuitionTransferred + s.transferable)}, less the {f (spouseUse s)} the spouse needs.",
      "ITA 118.8"⟩],
    ["each credit amount", "the spouse's tax"]⟩

/-! ## Truths -/

/-- Never more than the transferable credits. -/
theorem transfer_le (b : Bool) (s : Spouse) : transfer b s ≤ s.tuitionTransferred + s.transferable := by
  unfold transfer; split
  · exact Nat.zero_le _
  · exact Nat.sub_le _ _

/-- A spouse who has no tax to reduce transfers everything. -/
theorem no_tax (s : Spouse) (h : s.taxBefore = 0) : transfer false s = s.tuitionTransferred + s.transferable := by
  simp [transfer, spouseUse, h]

/-- The more tax the spouse has, the less is transferred. -/
theorem antitone (s : Spouse) (t : Cents) (h : s.taxBefore ≤ t) :
    transfer false { s with taxBefore := t } ≤ transfer false s := by
  simp only [transfer, spouseUse, Bool.false_eq_true, ite_false]
  have key : ∀ a b c d : Nat, b ≤ c → a - (c - d) ≤ a - (b - d) := by intro a b c d h; omega
  exact key _ _ _ _ h

/-- `explain` concludes a transfer exactly when there is one. -/
theorem explain_sound (b : Bool) (s : Spouse) : (explain b s).conclusion = decide (transfer b s > 0) := rfl

end Canteen.ITA.SpousalTransfer
