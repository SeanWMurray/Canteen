import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Paragraphs 18(1)(q), 20(1)(z) and (z.1): a landlord's payment to cancel a lease

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-18-1-q-20-1-z-z.1.txt`):

**18(1)(q)** A landlord's payment to its tenant to cancel a lease is not deductible, except as **20(1)(z)** and **(z.1)**
allow. **(z)** While the landlord (or a non-arm's length person) owns the property at the end of a year, it deducts the
part of the payment that the days of the year in the lease's remaining term (with renewals, at most 40 years) bear to
that whole remaining term: so the payment is spread over the term it bought back. **(z.1)** In the first year in which
neither owns the property at its end, it deducts what (z) has not (half of it for capital property), once.

The payment, the remaining term in days, and each year (from the one in which the payment was made) with its days of the
remaining term and whether the property was owned at its end, are given. Each year's (z) amount is the cumulative
proportion to its end less that to the year before, rounded down, so the amounts add up exactly.
-/

namespace Canteen.ITA.LeaseCancellation

/-- (z)(i), (ii): 40 years of days. -/
def fortyYears : Nat := 14610

structure Year where
  /-- The days of the year in the lease's remaining term immediately before its cancellation. -/
  days : Nat
  /-- The property was owned at the end of the year by the landlord or a person not at arm's length with it. -/
  owned : Bool := true
  deriving Repr, DecidableEq, Inhabited

structure Payment where
  amount : Cents
  /-- The days remaining in the term (with all renewal periods) immediately before the cancellation. -/
  remainingDays : Nat
  /-- (z.1): the property is capital property. -/
  capital : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- (z)(ii): the remaining term, at most 40 years. -/
def Payment.term (p : Payment) : Nat := min p.remainingDays fortyYears

/-- The part of the payment for the first `used` days of the term. -/
def Payment.toDay (p : Payment) (used : Nat) : Cents := p.amount * used / p.term

/-- The deductions year by year, given the days of the term already used. -/
def Payment.schedule (p : Payment) : Nat → List Year → List Cents
  | _, [] => []
  | used, y :: ys =>
    if y.owned then
      (p.toDay (used + min y.days (p.term - used)) - p.toDay used) :: p.schedule (used + min y.days (p.term - used)) ys
    else
      (if p.capital then (p.amount - p.toDay used) / 2 else p.amount - p.toDay used) :: ys.map fun _ => 0

/-- 20(1)(z), (z.1): the deductions for each year from the payment's. -/
def Payment.deductions (p : Payment) (years : List Year) : List Cents := p.schedule 0 years

/-- 18(1)(q): what is never deductible: the half of a capital property's balance (z.1) does not allow. -/
def Payment.neverDeducted (p : Payment) (years : List Year) : Cents := p.amount - (p.deductions years).sum

def explain (p : Payment) (years : List Year) : Finding :=
  let c := formatCents
  ⟨true, [⟨s!"A lease cancellation payment of {c p.amount} over a remaining term of {p.term} days: deductions " ++
    s!"{(p.deductions years).map c}.", "ITA 18(1)(q); 20(1)(z), (z.1)"⟩], []⟩

/-! ## Truths -/

private theorem mono (a u v t : Nat) (h : u ≤ v) : a * u / t ≤ a * v / t := Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

private theorem bound (a u t : Nat) (h : u ≤ t) : a * u / t ≤ a := by
  rcases Nat.eq_zero_or_pos t with ht | ht
  · subst ht; simp
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm t]; exact Nat.mul_le_mul_left _ h)

private theorem zeros : ∀ (l : List Year), (l.map fun _ => (0 : Nat)).sum = 0
  | [] => rfl
  | _ :: l => by simp only [List.map_cons, List.sum_cons, zeros l]

private theorem within (u d t : Nat) (h : u ≤ t) : u + min d (t - u) ≤ t := by omega

private theorem step (x y r a : Nat) (hxy : x ≤ y) (hr : r + y ≤ a) : (y - x) + r + x ≤ a := by omega

private theorem last (x a : Nat) (b : Bool) (hx : x ≤ a) : (if b then (a - x) / 2 else a - x) + 0 + x ≤ a := by
  split
  · have := Nat.div_le_self (a - x) 2; omega
  · omega

/-- The deductions from any point, with what (z) allowed before, never exceed the payment. -/
theorem schedule_le (p : Payment) : ∀ (used : Nat) (ys : List Year), used ≤ p.term →
    (p.schedule used ys).sum + p.toDay used ≤ p.amount
  | used, [], h => by simp only [Payment.schedule, List.sum_nil, Nat.zero_add]; exact bound _ _ _ h
  | used, y :: ys, h => by
    unfold Payment.schedule
    split
    · simp only [List.sum_cons]
      have hu : used + min y.days (p.term - used) ≤ p.term := within _ _ _ h
      exact step _ _ _ _ (mono _ _ _ _ (Nat.le_add_right _ _)) (schedule_le p _ ys hu)
    · simp only [List.sum_cons, zeros]
      exact last _ _ _ (bound _ _ _ h)

/-- In total, never more than the payment. -/
theorem deductions_le (p : Payment) (years : List Year) : (p.deductions years).sum ≤ p.amount := by
  exact Nat.le_trans (Nat.le_add_right _ _) (schedule_le p 0 years (Nat.zero_le _))

/-- Owned throughout a term it covers entirely: the whole payment is deducted, spread over the term. -/
theorem owned_throughout (a : Cents) (d : Nat) (hd : 0 < d) (hd' : d ≤ fortyYears) :
    (({ amount := a, remainingDays := d } : Payment).deductions [{ days := d }]).sum = a := by
  simp [Payment.deductions, Payment.schedule, Payment.toDay, Payment.term, Nat.min_eq_left hd', Nat.mul_div_cancel _ hd]

end Canteen.ITA.LeaseCancellation
