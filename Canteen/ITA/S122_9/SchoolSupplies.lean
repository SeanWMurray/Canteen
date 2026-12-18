import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The eligible educator school supply tax credit (122.9)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-122.9.txt`):

**122.9(1)** An *eligible educator* is an individual employed in Canada at some time in the year as a teacher or early
childhood educator at an elementary or secondary school or a regulated child care facility, holding a valid teaching or
early childhood education certificate, licence, permit or diploma recognized where employed. An *eligible supplies
expense* is an amount paid in the year for teaching supplies (consumable supplies and prescribed durable goods), not
deducted in computing anyone's income or tax, to the extent that the supplies were bought for teaching or facilitating
students' learning and directly consumed or used in the employment, and no reimbursement, allowance or other assistance
(other than amounts included in income and not deductible) is receivable for it.
**(2)** An eligible educator who files a return and claims is deemed to have paid on account of tax, at the end of the
year, 25% of the least of (a) $1,000, (b) the year's eligible supplies expenses, and (c) nil if the employer's certificate
is not given when the Minister asks for it. **(3)** The certificate attests to the expenses. **(4)** On bankruptcy the
calendar year stands for the taxation year. **(5)** For a part-year resident the credit may not exceed the lesser of
(a) the credits computed for the resident and non-resident periods as if each were a whole year, and (b) the credit had
the educator been resident all year. **(6)** If the educator is never resident in the year there is no credit unless all
or substantially all their income is taxable income earned in Canada.

Whether the educator qualifies, what was bought and why, and the assistance receivable are facts; the taxation year is
taken as given, so 122.9(4) is not separately modelled.
-/

namespace Canteen.ITA.SchoolSupplies

open Canteen

/-- One purchase of supplies. -/
structure Purchase where
  paid : Cents
  /-- Consumable supplies, or durable goods that are prescribed. -/
  teachingSupplies : Bool := true
  /-- Bought for teaching or facilitating students' learning. -/
  forTeaching : Bool := true
  /-- Directly consumed or used in the employment. -/
  usedInDuties : Bool := true
  /-- Deducted in computing someone's income, or counted in another deduction from tax. -/
  claimedElsewhere : Bool := false
  /-- Reimbursement, allowance or other assistance receivable for it (other than amounts taxed and not deductible). -/
  assistance : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 122.9(1): the eligible supplies expense in a purchase. -/
def expense (p : Purchase) : Cents :=
  if p.teachingSupplies && p.forTeaching && p.usedInDuties && !p.claimedElsewhere then p.paid - p.assistance else 0

def total (ps : List Purchase) : Cents := (ps.map expense).sum

/-- 25% of the lesser of $1,000 and the expenses. -/
def rate (expenses : Cents) : Cents := 25 * min 100000 expenses / 100

/-- Residence in the year. -/
inductive Residence where
  | throughout
  /-- Resident for part of the year: the purchases of the non-resident and resident periods. -/
  | partYear (nonResident resident : List Purchase)
  /-- Never resident: whether all or substantially all income is taxable income earned in Canada. -/
  | nonResident (substantiallyAllCanadian : Bool)
  deriving Repr, DecidableEq, Inhabited

/-- One taxation year. -/
structure Year where
  eligibleEducator : Bool := true
  purchases : List Purchase := []
  /-- The employer's certificate was given when the Minister asked (or was not asked for). -/
  certified : Bool := true
  residence : Residence := .throughout
  deriving Repr, DecidableEq, Inhabited

/-- 122.9(2), (5), (6): the credit. -/
def credit (y : Year) : Cents :=
  if y.eligibleEducator && y.certified then
    match y.residence with
    | .throughout => rate (total y.purchases)
    | .partYear n r => min (rate (total n) + rate (total r)) (rate (total n + total r))
    | .nonResident true => rate (total y.purchases)
    | .nonResident false => 0
  else 0

def explain (y : Year) : Finding :=
  let c := formatCents
  ⟨credit y > 0,
    [⟨s!"Eligible educator: {y.eligibleEducator}; certificate given: {y.certified}.", "ITA 122.9(1), (2)(c), (3)"⟩,
      ⟨s!"Credit {c (credit y)}.", "ITA 122.9(2), (5), (6)"⟩],
    ["employment and certification", "what was bought and why", "assistance receivable", "residence"]⟩

/-! ## Truths -/

/-- The credit is at most $250. -/
theorem credit_le (y : Year) : credit y ≤ 25000 := by
  have key : ∀ m : Nat, m ≤ 100000 → 25 * m / 100 ≤ 25000 := by intro m h; omega
  have hr : ∀ e, rate e ≤ 25000 := fun e => key _ (Nat.min_le_left _ _)
  unfold credit; split
  · split
    · exact hr _
    · exact Nat.le_trans (Nat.min_le_right _ _) (hr _)
    · exact hr _
    · exact Nat.zero_le _
  · exact Nat.zero_le _

/-- A part-year resident gets no more than a full-year resident would. -/
theorem part_year_le (y : Year) (n r : List Purchase) (h : y.residence = .partYear n r) :
    credit y ≤ rate (total n + total r) := by
  unfold credit; split
  · rw [h]; exact Nat.min_le_right _ _
  · exact Nat.zero_le _

/-- Without the certificate there is nothing. -/
theorem uncertified (y : Year) (h : y.certified = false) : credit y = 0 := by
  simp [credit, h]

/-- A fully reimbursed purchase counts for nothing. -/
theorem reimbursed (p : Purchase) (h : p.paid ≤ p.assistance) : expense p = 0 := by
  unfold expense; split
  · exact Nat.sub_eq_zero_of_le h
  · rfl

/-- Never more is counted than was paid. -/
theorem expense_le (p : Purchase) : expense p ≤ p.paid := by
  unfold expense; split
  · exact Nat.sub_le _ _
  · exact Nat.zero_le _

/-- `explain` concludes a credit exactly when there is one. -/
theorem explain_sound (y : Year) : (explain y).conclusion = decide (credit y > 0) := rfl

end Canteen.ITA.SchoolSupplies
