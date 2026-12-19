import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Clergy residences, legal costs, repaid salary, musicians and artists (8(1)(b), (c), (n), (p), (q))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-8-1-b-c-n-p-q.txt`):

**8(1)(b)** An employee deducts legal expenses paid to collect, or establish a right to, an amount that would be
employment income. **(c)** A member of the clergy or of a religious order, or a regular minister, who is in charge of
or ministers to a diocese, parish or congregation, or is in full-time administrative service by appointment, deducts,
up to the remuneration from that office, either (iii) the amounts included under section 6 for a residence provided
because of the office, or (iv) rent and utilities paid for the principal residence, or the fair rental value with
utilities of one owned by the taxpayer or spouse, limited to the lesser of (A) the greater of $1,000 a month (for at
most ten months) and one-third of the remuneration, and (B) that rent or value less other amounts deducted for the same
accommodation. **(n)** An employee deducts repayments, under an arrangement, of amounts received and included for a
period in which no duties were performed, up to the total received for that period. **(p)** A musician required to
provide an instrument deducts its maintenance, rental and insurance and the capital cost allowance on it, up to the
income from that employment. **(q)** An employee with income from artistic creation, composition, performance or
certified association membership deducts expenses paid to earn it and not deducted before, up to the lesser of $1,000
and 20% of that income, less what is deducted under (j) or (p) for those activities. Under 8(10), (c) needs the
employer's form.

Qualification, amounts and the capital cost allowance are given.
-/

namespace Canteen.ITA.SpecialDeductions

open Canteen

inductive Home where
  /-- (c)(iii): a residence provided because of the office, with the amounts included under section 6. -/
  | provided (included : Cents)
  /-- (c)(iv): rent and utilities paid, or the fair rental value of an owned residence; less amounts deducted for it
  otherwise. -/
  | own (rentOrValue : Cents) (otherwiseDeducted : Cents := 0)
  deriving Repr, DecidableEq, Inhabited

structure Clergy where
  /-- (c)(i), (ii): a qualifying member, minister or administrator. -/
  qualifies : Bool
  /-- 8(10): the employer's form is filed. -/
  certified : Bool := true
  remuneration : Cents
  /-- Months of the year in which the taxpayer qualifies. -/
  months : Nat
  home : Home
  deriving Repr, DecidableEq, Inhabited

/-- 8(1)(c). -/
def clergyDeduction (c : Clergy) : Cents :=
  if c.qualifies && c.certified then
    match c.home with
    | .provided inc => min c.remuneration inc
    | .own v o => min c.remuneration (min (max (100000 * min c.months 10) (c.remuneration / 3)) (v - o))
  else 0

/-- 8(1)(n): `received` for the period not worked and included; `repaidBefore` deducted earlier. -/
def repaymentDeduction (repaid received repaidBefore : Cents) : Cents := min repaid (received - repaidBefore)

/-- 8(1)(p): `costs` are maintenance, rental and insurance not otherwise deducted, `cca` the regulation amount. -/
def instrumentDeduction (required : Bool) (costs cca income : Cents) : Cents :=
  if required then min income (costs + cca) else 0

/-- 8(1)(q): `expenses` paid and not deducted before; `jp` the 8(1)(j) and (p) deductions for the activities. -/
def artistDeduction (artIncome expenses jp : Cents) : Cents :=
  min expenses (min 100000 (artIncome * 20 / 100) - jp)

def explain (c : Clergy) : Finding :=
  let fc := formatCents
  ⟨clergyDeduction c > 0,
    [⟨if c.qualifies then s!"A qualifying member of the clergy with remuneration {fc c.remuneration}."
      else "Not a qualifying member of the clergy.", "ITA 8(1)(c)(i), (ii)"⟩,
     ⟨s!"Residence deduction {fc (clergyDeduction c)}.", "ITA 8(1)(c)(iii), (iv), 8(10)"⟩],
    ["the taxpayer's role", "the residence's rent or rental value"]⟩

/-! ## Truths -/

/-- The clergy residence deduction never exceeds the remuneration. -/
theorem clergy_le (c : Clergy) : clergyDeduction c ≤ c.remuneration := by
  unfold clergyDeduction; split
  · split
    · exact Nat.min_le_left _ _
    · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- Nor, for an owned or rented home, its rent or value. -/
theorem clergy_le_value (c : Clergy) (v o : Cents) (h : c.home = .own v o) : clergyDeduction c ≤ v := by
  unfold clergyDeduction; rw [h]; split
  · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.le_trans (Nat.min_le_right _ _) (Nat.sub_le _ _))
  · exact Nat.zero_le _

/-- Repayments are never deducted beyond what was received for the period. -/
theorem repayment_le (repaid received before : Cents) : repaymentDeduction repaid received before ≤ received :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.sub_le _ _)

/-- The artist's deduction is at most $1,000. -/
theorem artist_le (i e jp : Cents) : artistDeduction i e jp ≤ 100000 :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.le_trans (Nat.sub_le _ _) (Nat.min_le_left _ _))

/-- `explain` concludes a deduction exactly when there is one. -/
theorem explain_sound (c : Clergy) : (explain c).conclusion = decide (clergyDeduction c > 0) := rfl

end Canteen.ITA.SpecialDeductions
