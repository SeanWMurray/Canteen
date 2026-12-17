import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Answer
import Canteen.ITA.S67_1.MealsEntertainment

/-!
# The general limitation to reasonable outlays: section 67

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-67.txt`):

**67** In computing income, no deduction is made for an outlay or expense for which an amount is otherwise deductible
under the Act, except to the extent that the outlay or expense was reasonable in the circumstances.

Section 67 limits deductions only; it does not change what the payee includes in income or the cost of property. The
reasonable amount is a judgment call (salary or bonuses to the owner's family, management fees between related
corporations, rent to a shareholder): when it is disputed, the amount assumed on the branch and the judgment's id are
given. Meals and entertainment already take the lesser of the amount and a reasonable amount under 67.1(1); applying
section 67 first changes nothing there.
-/

namespace Canteen.ITA.ReasonableOutlays

open Canteen Canteen.ITA

/-- A reasonable amount: settled (no question it is reasonable in full), or a judgment with the amount assumed. -/
inductive Reasonable where
  | whole
  | judged (judgment : String) (amount : Cents)
  deriving Repr, DecidableEq

def Reasonable.judgments : Reasonable → List String
  | .whole => []
  | .judged j _ => [j]

/-- An outlay or expense. -/
structure Outlay where
  amount : Cents
  /-- An amount is otherwise deductible for it under the Act. -/
  otherwiseDeductible : Bool := true
  reasonable : Reasonable := .whole
  deriving Repr, DecidableEq

/-- The reasonable part of the outlay. -/
def Outlay.reasonablePart (o : Outlay) : Cents :=
  match o.reasonable with
  | .whole => o.amount
  | .judged _ r => min o.amount r

/-- Section 67: the part that may be deducted (if anything is otherwise deductible). -/
def Outlay.deductible (o : Outlay) : Cents := if o.otherwiseDeductible then o.reasonablePart else 0

/-- The part section 67 denies. -/
def Outlay.denied (o : Outlay) : Cents := if o.otherwiseDeductible then o.amount - o.reasonablePart else 0

/-- Section 67 then 67.1: a meal or entertainment expense limited first to its reasonable part. -/
def throughMeals (o : Outlay) (e : MealsEntertainment.Expense) : MealsEntertainment.Expense :=
  { e with amount := o.deductible }

def explain (o : Outlay) : Finding :=
  let c := formatCents
  ⟨decide (o.denied > 0), [
    ⟨s!"Of {c o.amount}, {c o.deductible} is reasonable in the circumstances and {c o.denied} is denied.", "ITA 67"⟩],
    o.reasonable.judgments⟩

/-! ## Truths -/

private theorem sub_add_min (a r : Nat) : a - min a r + min a r = a := by omega

/-- What is deducted and what is denied add up to the outlay. -/
theorem split (o : Outlay) (h : o.otherwiseDeductible = true) : o.deductible + o.denied = o.amount := by
  simp only [Outlay.deductible, Outlay.denied, h, ite_true, Outlay.reasonablePart]
  cases o.reasonable with
  | whole => simp
  | judged _ r => rw [Nat.add_comm]; exact sub_add_min _ _

/-- Never more is deducted than was laid out. -/
theorem deductible_le (o : Outlay) : o.deductible ≤ o.amount := by
  unfold Outlay.deductible Outlay.reasonablePart
  split
  · split
    · exact Nat.le_refl _
    · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- An outlay nothing makes deductible is not made deductible by section 67. -/
theorem not_otherwise (o : Outlay) (h : o.otherwiseDeductible = false) : o.deductible = 0 := by
  simp [Outlay.deductible, h]

/-- An outlay reasonable in full is deducted in full. -/
theorem whole_deducted (a : Cents) : (Outlay.deductible ⟨a, true, .whole⟩) = a := rfl

/-- A finding on a disputed amount relies on the judgment. -/
theorem relies (a r : Cents) (j : String) : (explain ⟨a, true, .judged j r⟩).reliesOn = [j] := rfl

/-- `explain` concludes whether anything is denied. -/
theorem explain_sound (o : Outlay) : (explain o).conclusion = decide (o.denied > 0) := rfl

end Canteen.ITA.ReasonableOutlays
