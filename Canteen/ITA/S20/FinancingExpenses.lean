import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Paragraphs 20(1)(e), (e.1) and (f): financing expenses and discounts

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-20-1-e-e.1.txt` and `statute/ITA-20-1-f.txt`):

**20(1)(e)** An expense, not otherwise deductible and not an excluded amount, incurred in the year or
earlier (i) in issuing shares (or units, or partnership interests), (ii) in borrowing money used to earn
income from a business or property (not to acquire exempt-income property), (ii.1) in incurring
indebtedness for property acquired to earn income, or (ii.2) in rescheduling, restructuring or
assuming such a debt: the lesser of (iii) 20% of the expense, prorated by the days in the year over 365,
and (iv) the expense less what was deductible for it in earlier years. (iv.1) Excluded: principal or
interest, and amounts contingent on use or production or computed by reference to revenue, profit,
cash flow, commodity prices or dividends. (v) When all the debt obligations of a borrowing or
indebtedness in (ii) or (ii.1) are settled or extinguished in the year, other than as part of a series
of refinancings and for consideration that is not the taxpayer's (or a non-arm's length person's)
units, interests, shares or debt, the rest is deducted. (vi) When a partnership ceases to exist, it deducts nothing
under (e) for its last fiscal period, and each member at that time deducts, for each later year, the share of what the
partnership would have deducted (had it continued) that the member's interest's value bears to all the interests'.

**20(1)(e.1)** Standby charges, guarantee, registrar, transfer agent, filing and service fees and the
like, relating solely to the year, for such a borrowing, indebtedness or restructuring (and not
contingent or computed by reference to revenue, profit and the like), are deducted in the year.

**20(1)(f)** An amount paid in the year on the principal of a bond, debenture, note, mortgage or similar obligation the
taxpayer issued after June 18, 1971 with interest stipulated, to the extent it does not exceed: (i) where the
obligation was issued for at least 97% of its principal and its yield (at the highest rate obtainable, where the holder
may demand early payment) is no more than 4/3 of the stipulated interest rate, the excess of the lesser of the
principal and all amounts paid on it to date over the amount it was issued for; (ii) otherwise, half of the lesser of
the amount paid and that excess.

The purpose, whether the expense is an excluded amount, and the settlement of (v) are facts. For (f) the yield and
the stipulated interest are given as annual rates in basis points, on the bases (A) and (B) set out.
-/

namespace Canteen.ITA.FinancingExpenses

inductive Purpose where
  /-- (i) issuing shares, units or partnership interests. -/
  | issuance
  /-- (ii) borrowing money used to earn income from a business or property. -/
  | borrowing
  /-- (ii.1) indebtedness for property acquired to earn income. -/
  | indebtedness
  /-- (ii.2) rescheduling, restructuring or assuming such a debt. -/
  | restructuring
  deriving Repr, DecidableEq, Inhabited

structure Expense where
  description : String
  purpose : Purpose
  amount : Cents
  /-- (iv.1): principal or interest, or contingent or computed by reference to revenue, profit and the like. -/
  excluded : Bool := false
  /-- (ii), (ii.1): the money or property is used for exempt income (or the property is a life insurance policy). -/
  exemptUse : Bool := false
  /-- (iv): deductible for it in earlier taxation years. -/
  deductedBefore : Cents := 0
  /-- (v): all the debt obligations settled or extinguished in the year, at arm's length, not refinanced. -/
  settled : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Expense.eligible (e : Expense) : Bool := !e.excluded && !(e.exemptUse && e.purpose != .issuance)

def Expense.remaining (e : Expense) : Cents := e.amount - e.deductedBefore

/-- (iii): 20%, prorated by the days in the year over 365. -/
def Expense.fifth (e : Expense) (days : Nat) : Cents := e.amount * 20 * days / (100 * 365)

/-- (v) applies to borrowings and indebtedness only. -/
def Expense.fullySettled (e : Expense) : Bool := e.settled && (e.purpose == .borrowing || e.purpose == .indebtedness)

/-- 20(1)(e): the deduction for the year. -/
def Expense.deduction (e : Expense) (days : Nat := 365) : Cents :=
  if !e.eligible then 0 else if e.fullySettled then e.remaining else min (e.fifth days) e.remaining

/-- The deductions year by year over full years, from the first. -/
def Expense.schedule (e : Expense) : Nat → List Cents
  | 0 => []
  | n + 1 => e.deduction :: ({ e with deductedBefore := e.deductedBefore + e.deduction } : Expense).schedule n

/-- 20(1)(e.1): an annual fee. -/
structure Fee where
  description : String
  amount : Cents
  /-- Relates solely to the year. -/
  solelyToYear : Bool := true
  /-- Contingent, or computed by reference to revenue, profit and the like. -/
  contingent : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Fee.deduction (f : Fee) : Cents := if f.solelyToYear && !f.contingent then f.amount else 0

/-- 20(1)(f): an obligation the taxpayer issued, with interest stipulated. -/
structure Obligation where
  description : String
  principal : Cents
  /-- The amount it was issued for. -/
  issuedFor : Cents
  /-- Issued after June 18, 1971, with interest stipulated to be payable. -/
  qualifies : Bool := true
  /-- The yield, as an annual rate on the amount issued for (the highest obtainable where the holder may demand early
  payment), in basis points. -/
  yieldBp : Nat
  /-- The stipulated interest, as an annual rate on the principal or the amount outstanding, in basis points. -/
  interestBp : Nat
  /-- Paid on the principal in earlier years. -/
  paidBefore : Cents := 0
  /-- Paid on the principal in the year. -/
  paidInYear : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (f)(i): issued for at least 97% of principal, at a yield no more than 4/3 of the stipulated interest. -/
def Obligation.shallow (o : Obligation) : Bool := decide (97 * o.principal ≤ 100 * o.issuedFor) && decide (3 * o.yieldBp ≤ 4 * o.interestBp)

/-- The excess of the lesser of the principal and all amounts paid to date over the amount issued for. -/
def Obligation.discountPaid (o : Obligation) : Cents := min o.principal (o.paidBefore + o.paidInYear) - o.issuedFor

/-- 20(1)(f): the deduction for the year. -/
def Obligation.deduction (o : Obligation) : Cents :=
  if !o.qualifies then 0
  else if o.shallow then min o.paidInYear o.discountPaid
  else min o.paidInYear o.discountPaid / 2

structure Facts where
  expenses : List Expense := []
  fees : List Fee := []
  /-- 20(1)(f): obligations on which principal was paid in the year. -/
  obligations : List Obligation := []
  /-- The days in the taxation year. -/
  days : Nat := 365
  /-- (e)(vi)(A): the last fiscal period of a partnership that has ceased to exist. -/
  ceasedPartnership : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 20(1)(e): what the expenses give for the year. -/
def expenseDeduction (f : Facts) : Cents := if f.ceasedPartnership then 0 else (f.expenses.map (·.deduction f.days)).sum

def deduction (f : Facts) : Cents :=
  expenseDeduction f + (f.fees.map Fee.deduction).sum + (f.obligations.map Obligation.deduction).sum

/-- (e)(vi)(B): a former member's share of what the partnership would have deducted, by the value of the interests. -/
def memberShare (partnershipDeduction memberValue totalValue : Cents) : Cents :=
  if totalValue = 0 then 0 else partnershipDeduction * memberValue / totalValue

def explain (f : Facts) : Finding :=
  let c := formatCents
  let steps : List Step := f.expenses.map fun e =>
    if !e.eligible then ⟨s!"{e.description}: not deductible under 20(1)(e) " ++
        (if e.excluded then "(principal, interest, or a contingent or profit-based amount)." else "(for exempt income)."), "ITA 20(1)(e)(ii), (iv.1)"⟩
    else if e.fullySettled then ⟨s!"{e.description}: the debt is settled, so the {c e.remaining} not yet deducted is deducted.", "ITA 20(1)(e)(v)"⟩
    else ⟨s!"{e.description}: the lesser of 20% of {c e.amount} for {f.days} days, {c (e.fifth f.days)}, and the {c e.remaining} " ++
        s!"not yet deducted: {c (e.deduction f.days)}.", "ITA 20(1)(e)(iii), (iv)"⟩
  let fees : List Step := f.fees.map fun x =>
    ⟨s!"{x.description}: {c x.deduction}.", "ITA 20(1)(e.1)"⟩
  let obligations : List Step := f.obligations.map fun o =>
    ⟨s!"{o.description}: {c o.paidInYear} paid on principal, of which {c o.deduction} is discount deducted" ++
      (if o.shallow then "." else " (half, as a deep discount)."), if o.shallow then "ITA 20(1)(f)(i)" else "ITA 20(1)(f)(ii)"⟩
  let ceased : List Step := if f.ceasedPartnership && !f.expenses.isEmpty then
    [⟨"The partnership has ceased to exist: nothing under 20(1)(e) for its last fiscal period; its members deduct instead.", "ITA 20(1)(e)(vi)"⟩] else []
  ⟨deduction f > 0, (if f.ceasedPartnership then [] else steps) ++ ceased ++ fees ++ obligations ++
    [⟨s!"Financing expenses deducted: {c (deduction f)}.", "ITA 20(1)(e), (e.1), (f)"⟩], []⟩

/-! ## Truths -/

/-- Never more than what is left of the expense. -/
theorem Expense.deduction_le_remaining (e : Expense) (days : Nat) : e.deduction days ≤ e.remaining := by
  unfold Expense.deduction
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.le_refl _
    · exact Nat.min_le_right _ _

/-- A full year of an expense not yet deducted: a fifth. -/
theorem Expense.full_year (e : Expense) (h : e.eligible = true) (hs : e.fullySettled = false) (h0 : e.deductedBefore = 0) :
    e.deduction = min (e.amount * 20 * 365 / 36500) e.amount := by
  simp [Expense.deduction, Expense.fifth, Expense.remaining, h, hs, h0]

/-- (f): never more than what was paid in the year. -/
theorem Obligation.deduction_le_paid (o : Obligation) : o.deduction ≤ o.paidInYear := by
  unfold Obligation.deduction; split
  · exact Nat.zero_le _
  · split
    · exact Nat.min_le_left _ _
    · exact Nat.le_trans (Nat.div_le_self _ _) (Nat.min_le_left _ _)

/-- (f): never more than the discount. -/
theorem Obligation.deduction_le_discount (o : Obligation) : o.deduction ≤ o.principal - o.issuedFor := by
  have h : o.discountPaid ≤ o.principal - o.issuedFor := Nat.sub_le_sub_right (Nat.min_le_left _ _) _
  unfold Obligation.deduction; split
  · exact Nat.zero_le _
  · split
    · exact Nat.le_trans (Nat.min_le_right _ _) h
    · exact Nat.le_trans (Nat.div_le_self _ _) (Nat.le_trans (Nat.min_le_right _ _) h)

/-- (e)(vi)(A): a partnership that has ceased deducts nothing under (e) for its last fiscal period. -/
theorem ceased_nil (f : Facts) (h : f.ceasedPartnership = true) : expenseDeduction f = 0 := by simp [expenseDeduction, h]

/-- (e)(vi)(B): a member's share is never more than the partnership's deduction. -/
theorem memberShare_le (d m t : Cents) (h : m ≤ t) : memberShare d m t ≤ d := by
  unfold memberShare; split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm t]; exact Nat.mul_le_mul_left _ h)

end Canteen.ITA.FinancingExpenses
