import Canteen.Core.Money
import Canteen.Core.Answer
import Canteen.Core.Finding

/-!
# Subsections 129(1) to (1.2), (4.1), (4.2) and (6): conditions on the dividend refund, and associated corporations

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-129-1-1.2-4.1-4.2-6.txt`):

**129(1)** The dividend refund (computed in `RefundableTax`) is made only where the corporation's return is filed within
three years after the end of the year, and only for taxable dividends paid while it was a private corporation.
**(1.1)** Dividends paid to a corporation that controlled the payer (186(2)) and was bankrupt in the year do not count.
**(1.2)** A dividend on a share acquired in a transaction or series one of whose main purposes was to obtain a dividend
refund is not a taxable dividend for (1).

**129(4.1), (4.2)** Where the corporation has Part IV tax, claimed 186(1)(c) or (d) losses, and would have both an
eligible and a non-eligible Part IV amount, its Part IV tax for the eligible account is A + B − C: A and B the Part IV
tax on eligible portfolio dividends and on connected dividends that came out of payers' eligible accounts; C the excess
of 38⅓% of the losses claimed over the non-eligible Part IV tax (F + G). So the losses come off the non-eligible tax
first.

**129(6)** An amount paid by an associated corporation to the recipient that would be income from property in Canada
(interest, rent and the like) is, to the extent deductible by the payer in computing its active business income in
Canada, not investment income for 129(4), but active business income for 125, with the related expenses following it.

The facts are given; 38⅓% is 115/300, rounded down.
-/

namespace Canteen.ITA.DividendRefundRules

/-- A taxable dividend paid in the year. -/
structure Paid where
  amount : Cents
  eligible : Bool := false
  /-- Paid while the corporation was a private corporation. -/
  whilePrivate : Bool := true
  /-- (1.1): to a corporation that controlled the payer and was bankrupt in the year. -/
  toBankruptController : Bool := false
  /-- (1.2): on a share acquired mainly to obtain a dividend refund. Often a judgment call. -/
  refundPurpose : Answer := .fact false
  deriving Repr, Inhabited

/-- The dividend counts for the refund. -/
def Paid.counts (d : Paid) : Bool := d.whilePrivate && !d.toBankruptController && !d.refundPurpose.value

/-- The eligible and non-eligible dividends that count for 129(1)(a). -/
def counted (ds : List Paid) : Cents × Cents :=
  (((ds.filter fun d => d.counts && d.eligible).map (·.amount)).sum, ((ds.filter fun d => d.counts && !d.eligible).map (·.amount)).sum)

/-- 129(1): the refund, if the return is filed within three years. -/
def refund (filedWithinThreeYears : Bool) (computed : Cents) : Cents := if filedWithinThreeYears then computed else 0

/-- 129(4.2): the Part IV tax for the eligible account. -/
def eligiblePartIV (a b lossesClaimed f g : Cents) : Cents := (a + b) - (lossesClaimed * 115 / 300 - (f + g))

/-- 129(6): a payment from an associated corporation. -/
structure AssociatedPayment where
  amount : Cents
  /-- (a)(i): the part deductible by the payer in computing its active business income in Canada. -/
  deductiblePortion : Cents
  /-- (a)(ii): the recipient's expenses for earning that part. -/
  expenses : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 129(6)(b): active business income of the recipient. -/
def AssociatedPayment.activeIncome (p : AssociatedPayment) : Cents := min p.deductiblePortion p.amount - p.expenses

/-- The rest stays income from property (for 129(4)). -/
def AssociatedPayment.propertyIncome (p : AssociatedPayment) : Cents := p.amount - min p.deductiblePortion p.amount

def explain (ds : List Paid) : Finding :=
  let c := formatCents
  ⟨(counted ds).1 + (counted ds).2 > 0, [⟨s!"Dividends counted for the refund: {c (counted ds).1} eligible, {c (counted ds).2} non-eligible.",
      "ITA 129(1), (1.1), (1.2)"⟩], ds.foldl (fun ids d => mergeIds ids d.refundPurpose.judgments) []⟩

/-! ## Truths -/

/-- 129(1): no refund on a return filed more than three years late. -/
theorem late_nil (c : Cents) : refund false c = 0 := rfl

/-- 129(1.2): a dividend paid to obtain the refund does not count. -/
theorem purpose_excluded (d : Paid) (h : d.refundPurpose.value = true) : d.counts = false := by simp [Paid.counts, h]

/-- 129(4.2): losses within the non-eligible Part IV tax leave the eligible part whole. -/
theorem losses_absorbed (a b l f g : Cents) (h : l * 115 / 300 ≤ f + g) : eligiblePartIV a b l f g = a + b := by
  simp [eligiblePartIV, Nat.sub_eq_zero_of_le h]

/-- 129(6): the payment splits into active and property income (plus the expenses moved with it). -/
theorem split (p : AssociatedPayment) (h : p.expenses ≤ min p.deductiblePortion p.amount) :
    p.activeIncome + p.expenses + p.propertyIncome = p.amount := by
  unfold AssociatedPayment.activeIncome AssociatedPayment.propertyIncome
  have hm : min p.deductiblePortion p.amount ≤ p.amount := Nat.min_le_right _ _
  rw [Nat.sub_add_cancel h]; exact Nat.add_sub_cancel' hm

end Canteen.ITA.DividendRefundRules
