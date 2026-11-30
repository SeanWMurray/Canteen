import Canteen.ITA.S56.Support
import Canteen.Core.Date

/-!
# Subsections 56.1(1) to (3) and 60.1(1) to (3): support paid to others, and before the order

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-56.1-1-3-60.1-1-3.txt`):

**56.1(1), 60.1(1)** An amount an order or agreement provides to be paid to a person or for the benefit of the
person, children in the person's custody, or both, is, when payable or paid, deemed payable or paid to that person.

**56.1(2), 60.1(2)** Where the order or written agreement provides that these subsections apply, A − B is deemed an
allowance payable on a periodic basis, with the recipient having discretion as to its use: A the amounts (other
than support amounts) payable in the year under it for expenses incurred in the year or the preceding year for the
maintenance of the recipient (a spouse or former spouse, or under a provincial order a parent of the payer's child),
children in their custody, or both, other than for the payer's own home or for tangible property (except medical
or education expenses, or the recipient's home); B the excess of the amounts in A for acquiring or improving the
recipient's home (principal and interest included) over 1/5 of the original principal of the loans for it.

**56.1(3), 60.1(3)** Where an order or written agreement made in a year provides that amounts paid before then, in the
year or the preceding year, are to be considered paid under it, they are; and it is deemed made on the day the first
of them was paid (with a special rule for post-April 1997 variations of pre-May 1997 child support, not encoded).

The payer's side (60.1) and the recipient's (56.1) are the same amounts. Each expense's kind, the year it was incurred
and the loans' principal are given. A deemed allowance then counts in A of 60(b) and 56(1)(b) (`Support`).
-/

namespace Canteen.ITA.ThirdPartySupport

inductive Kind where
  /-- An ordinary maintenance expense (rent, tuition, medical bills, childcare and the like). -/
  | maintenance
  /-- For a self-contained domestic establishment in which the payer resides: excluded. -/
  | payersHome
  /-- For tangible property, not medical or education and not the recipient's home: excluded. -/
  | tangibleProperty
  /-- For acquiring or improving the recipient's home, including principal and interest on a loan for it. -/
  | recipientsHome
  /-- An amount that is otherwise a support amount: excluded (it is support already). -/
  | supportAmount
  deriving Repr, DecidableEq, Inhabited

structure Expense where
  description : String
  amount : Cents
  kind : Kind := .maintenance
  /-- Incurred in the year or the preceding taxation year. -/
  inTime : Bool := true
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  /-- The order or written agreement provides that 56.1(2) and 60.1(2) apply. -/
  provides : Bool
  /-- The recipient is a spouse or former spouse, or (under a provincial order) a parent of the payer's child. -/
  eligibleRecipient : Bool := true
  expenses : List Expense
  /-- B(b): the original principal of each loan for acquiring or improving the recipient's home. -/
  homeLoans : List Cents := []
  deriving Repr, DecidableEq, Inhabited

def Expense.inA (e : Expense) : Bool := e.inTime && (e.kind == .maintenance || e.kind == .recipientsHome)

def paraA (f : Facts) : Cents := ((f.expenses.filter (·.inA)).map (·.amount)).sum

def homeAmounts (f : Facts) : Cents := ((f.expenses.filter fun e => e.inA && e.kind == .recipientsHome).map (·.amount)).sum

/-- B: the home amounts over 1/5 of the loans' original principal. -/
def paraB (f : Facts) : Cents := homeAmounts f - (f.homeLoans.map (· / 5)).sum

/-- 56.1(2), 60.1(2): the deemed allowance. -/
def deemedAllowance (f : Facts) : Cents := if f.provides && f.eligibleRecipient then paraA f - paraB f else 0

/-! ## (3): prior payments -/

structure Prior where
  /-- The payments made before the order or agreement, in the year or the preceding year, that it says are paid under it. -/
  payments : List (Date × Cents)
  /-- The day the order or agreement is made. -/
  madeOn : Date
  /-- The start of the preceding taxation year. -/
  precedingYearStart : Date
  deriving Repr, DecidableEq, Inhabited

def Prior.covered (p : Prior) : List (Date × Cents) :=
  p.payments.filter fun (d, _) => !d.before p.precedingYearStart && d.before p.madeOn

/-- (3)(a): the amounts deemed paid under it. -/
def Prior.deemedPaid (p : Prior) : Cents := (p.covered.map (·.2)).sum

/-- (3)(b): the day it is deemed made: the first covered payment. -/
def Prior.deemedMade (p : Prior) : Date :=
  p.covered.foldl (fun acc (d, _) => if d.before acc then d else acc) p.madeOn

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨deemedAllowance f > 0, [
    if f.provides && f.eligibleRecipient then
      ⟨s!"Expenses paid for the recipient's maintenance of {c (paraA f)}, less {c (paraB f)} of home costs over a fifth of the loans: " ++
        s!"{c (deemedAllowance f)} is a periodic allowance at the recipient's discretion.", "ITA 56.1(2); 60.1(2)"⟩
    else ⟨"The order or agreement does not provide that 56.1(2) and 60.1(2) apply (or the recipient is not eligible).", "ITA 56.1(2); 60.1(2)"⟩],
    []⟩

/-! ## Truths -/

/-- Never more than the qualifying expenses. -/
theorem allowance_le (f : Facts) : deemedAllowance f ≤ paraA f := by
  unfold deemedAllowance; split
  · exact Nat.sub_le _ _
  · exact Nat.zero_le _

/-- Without the provision in the order or agreement, no allowance. -/
theorem needs_provision (f : Facts) (h : f.provides = false) : deemedAllowance f = 0 := by simp [deemedAllowance, h]

/-- The payer's own home and other tangible property never count. -/
theorem excluded_kinds (e : Expense) (h : e.kind = .payersHome ∨ e.kind = .tangibleProperty) : e.inA = false := by
  rcases h with h | h <;> simp [Expense.inA, h]

/-- (3)(b): never deemed made later than it was. -/
theorem deemed_not_later (p : Prior) : p.deemedMade.before p.madeOn = true ∨ p.deemedMade = p.madeOn := by
  unfold Prior.deemedMade
  generalize p.covered = l
  suffices ∀ acc, (acc.before p.madeOn = true ∨ acc = p.madeOn) →
      ((l.foldl (fun acc (x : Date × Cents) => if x.1.before acc then x.1 else acc) acc).before p.madeOn = true ∨
        l.foldl (fun acc (x : Date × Cents) => if x.1.before acc then x.1 else acc) acc = p.madeOn) from this _ (Or.inr rfl)
  induction l with
  | nil => intro acc h; exact h
  | cons x xs ih =>
    intro acc h
    simp only [List.foldl_cons]
    apply ih
    split
    · rename_i hx
      left
      rcases h with h | h
      · unfold Date.before at *; simp_all; omega
      · subst h; exact hx
    · exact h

end Canteen.ITA.ThirdPartySupport
