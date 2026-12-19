import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Sales tax in benefits, employee GST rebates and forfeited employee securities (6(7), (8), 8(11), (12))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-6-7-8-8-11-12.txt`):

**6(7)** Where the cost of a property or service, or a lease payment, is taken into account in valuing a section 6
benefit, it includes the tax payable on it (or that would be payable but for the payer's exemption). **6(8)** A GST
rebate received for tax included in (a) an expense deducted under section 8 is employment income of the year received;
and (b) in the capital cost of a vehicle, aircraft or musical instrument (8(1)(j)(ii), (p)(ii)) is government assistance
received for 13(7.1). **8(11)** A GST rebate is not a reimbursement for section 8 or 6. **8(12)** If an employee is
deemed by 7(2) to dispose of a security held for them by a trust, the trust disposes of it to its issuer because the
employee did not meet the vesting conditions, and the issuer paid no more than it received for it, then (e) the employee
deducts the 7(1) benefit for the security less any 110(1)(d) or (d.1) deduction for it, and (f) the gain or loss is nil
and no section 84 dividend arises.

Costs, tax, rebates and the 7(1) and 110(1) amounts are given.
-/

namespace Canteen.ITA.GstAndForfeitures

open Canteen

/-- 6(7): the cost used to value a benefit. -/
def benefitCost (cost tax : Cents) : Cents := cost + tax

structure Rebate where
  /-- (a): the part relating to expenses deducted under section 8. -/
  onExpenses : Cents
  /-- (b): the part relating to the capital cost of a vehicle, aircraft or instrument. -/
  onCapital : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 6(8)(a): included in employment income. -/
def rebateIncome (r : Rebate) : Cents := r.onExpenses

/-- 6(8)(b): the capital cost after the assistance. -/
def capitalCostAfter (capitalCost : Cents) (r : Rebate) : Cents := capitalCost - r.onCapital

/-- 8(11): a section 8 deduction is not reduced by the rebate; only actual reimbursements count. -/
def section8Deduction (expenses reimbursed : Cents) (_ : Rebate) : Cents := expenses - reimbursed

structure Forfeiture where
  /-- (a) to (d): the conditions are met. -/
  conditions : Bool
  /-- (e)(i): the 7(1) benefits for the security, this and earlier years. -/
  benefit : Cents
  /-- (e)(ii): the 110(1)(d) or (d.1) deductions for that benefit. -/
  optionDeduction : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 8(12)(e): the deduction. -/
def forfeitureDeduction (f : Forfeiture) : Cents := if f.conditions then f.benefit - f.optionDeduction else 0

def explain (f : Forfeiture) : Finding :=
  let c := formatCents
  ⟨forfeitureDeduction f > 0,
    [⟨if f.conditions then s!"The unvested security went back to its issuer: {c f.benefit} of benefit less {c f.optionDeduction} deducted under 110(1)."
      else "The conditions for the forfeiture deduction are not met.", "ITA 8(12)(a) to (e)"⟩,
     ⟨s!"Deducted {c (forfeitureDeduction f)}; no gain or loss on the disposition.", "ITA 8(12)(e), (f)"⟩],
    ["the trust and vesting arrangement", "the 7(1) benefit and 110(1) deduction"]⟩

/-! ## Truths -/

/-- Sales tax never lowers a benefit's value. -/
theorem tax_adds (c t : Cents) : c ≤ benefitCost c t := Nat.le_add_right _ _

/-- The rebate never reduces a section 8 deduction. -/
theorem rebate_not_reimbursement (e r : Cents) (x y : Rebate) : section8Deduction e r x = section8Deduction e r y := rfl

/-- The forfeiture deduction undoes the net benefit: added to the 110(1) deduction, it equals the benefit taxed. -/
theorem undoes (f : Forfeiture) (h : f.conditions = true) (hd : f.optionDeduction ≤ f.benefit) :
    forfeitureDeduction f + f.optionDeduction = f.benefit := by
  simp only [forfeitureDeduction, h, ite_true]; exact Nat.sub_add_cancel hd

/-- `explain` concludes a deduction exactly when there is one. -/
theorem explain_sound (f : Forfeiture) : (explain f).conclusion = decide (forfeitureDeduction f > 0) := rfl

end Canteen.ITA.GstAndForfeitures
