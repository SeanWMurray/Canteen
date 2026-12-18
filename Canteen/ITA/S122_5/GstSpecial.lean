import Canteen.ITA.S122_5.GstCredit

/-!
# The GST/HST credit: the 2026 top-up, the enhanced credit, shared custody and lump sums (122.5)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-122.5-3.004-6.txt`):

**122.5(3.004)** For the month specified by **(4.4)**, January 2026, on the 2024 taxation year, an eligible individual is
deemed to have paid 0.25 × (A − B) − C: A the total of $1,047 for the individual, $1,047 for a qualified relation or
for a dependant for whom the eligible dependant amount is claimed, $552 for each other qualified dependant, $552 for a
single parent, and for one with neither the lesser of $552 and 6% of income over $11,337; B 15% of adjusted income over
$45,521; C the regular quarterly payment under (3) for the month. **(3.005)** For each month specified by **(4.5)**,
July 2026 to April 2031 (on the 2025 to 2029 taxation years), the payment is ¼ of A − B with $445, $234, 2% of income
over $11,564 and 5% of adjusted income over $46,432 (indexed for years after 2026 by 117.1(1)(m.1)); **(4.6)** the
regular payment under (3) is then nil. **(3.01)**, **(3.06)** A shared-custody parent receives ½ (A + B): A the payment
computed normally and B the payment computed without the shared-custody dependants. **(3.1)**, **(3.2)** If a payment
is under $50 and each later payment for the taxation year can be expected to be too, all of them are paid in that
month. **(5)** Of two spouses both eligible, only the one the Minister designates is. **(6)** A dependant of two or more
individuals is the dependant of the one they agree on; failing agreement, of those who are eligible individuals for the
child benefit at the start of the month; otherwise of the one the Minister designates.

The 2024 amounts used by (3.004) — three times $349 and $184, and $11,337 and $45,521 — are those `GstCredit` gives for
payments from July 2025, confirming its reading that the amounts are indexed to the year in which payments begin. The
one-time payments of 2020 and 2022-23 ((3.001) to (3.003), (4.1) to (4.3)) are not encoded. Amounts for indexed years
after 2026 are given.
-/

namespace Canteen.ITA.GstSpecial

open Canteen Canteen.ITA.GstCredit

/-- The dollar amounts and rates of one version of the formula. -/
structure Amounts where
  adult : Cents
  child : Cents
  phaseIn : Cents
  threshold : Cents
  phaseInRate : Nat
  reductionRate : Nat
  deriving Repr, DecidableEq, Inhabited

/-- 122.5(3.004). -/
def topUpAmounts : Amounts := ⟨104700, 55200, 1133700, 4552100, 6, 15⟩

/-- 122.5(3.005), for the 2025 and 2026 taxation years. -/
def enhancedAmounts : Amounts := ⟨44500, 23400, 1156400, 4643200, 2, 5⟩

/-- A − B with the given amounts, on the facts of `GstCredit`. -/
def annualWith (a : Amounts) (f : Facts) : Cents :=
  let edc := !f.relation && f.eligibleDependantClaimed && f.dependants > 0
  let A := a.adult + (if f.relation then a.adult else 0) + (if edc then a.adult else 0)
    + a.child * (f.dependants - (if edc then 1 else 0))
    + (if !f.relation && f.dependants > 0 then a.child else 0)
    + (if !f.relation && f.dependants == 0 then min a.child ((f.income - a.phaseIn) * a.phaseInRate / 100) else 0)
  A - (f.adjustedIncome - a.threshold) * a.reductionRate / 100

/-- (4.5): the taxation years paid under the enhanced credit. -/
def enhancedYear (f : Facts) : Bool := 2025 ≤ f.taxationYear && f.taxationYear ≤ 2029

/-- One quarterly payment: (3), nil in the enhanced years (4.6), and (3.005). -/
def payment (enh : Amounts) (f : Facts) : Cents :=
  if enhancedYear f then annualWith enh f / 4 else quarterly f

/-- The facts without `n` shared-custody dependants. -/
def without (f : Facts) (n : Nat) : Facts :=
  if n = 0 then f
  else { f with dependants := f.dependants - n, eligibleDependantClaimed := f.eligibleDependantClaimed && decide (n < f.dependants) }

/-- (3.01), (3.06): the payment of a shared-custody parent of `n` of the dependants. -/
def sharedPayment (enh : Amounts) (f : Facts) (n : Nat) : Cents := (payment enh f + payment enh (without f n)) / 2

/-- (3.004): the January 2026 top-up, on the 2024 taxation year. -/
def topUp (f : Facts) : Cents :=
  if f.taxationYear = 2024 then annualWith topUpAmounts f / 4 - quarterly f else 0

/-- (3.1), (3.2): from the first payment after which every payment is under $50, all are paid at once. -/
def lump : List Cents → List Cents
  | [] => []
  | x :: xs => if (x :: xs).all (· < 5000) then (x :: xs).sum :: xs.map (fun _ => 0) else x :: lump xs

/-- The four payments for a taxation year, with `n` shared-custody dependants. -/
def schedule (enh : Amounts) (f : Facts) (n : Nat := 0) : List Cents :=
  let q := if n = 0 then payment enh f else sharedPayment enh f n
  lump [q, q, q, q]

/-- (6): whose dependant a child is, given an agreement, the child benefit eligible individuals, and the Minister's
choice. -/
def dependantOf (agreed : Option String) (ccbEligible : List String) (designated : String) : List String :=
  match agreed with
  | some p => [p]
  | none => if ccbEligible.isEmpty then [designated] else ccbEligible

def explain (enh : Amounts) (f : Facts) (n : Nat := 0) : Finding :=
  let c := formatCents
  ⟨(schedule enh f n).sum + topUp f > 0,
    [⟨s!"Enhanced year: {enhancedYear f}; each payment {c (if n = 0 then payment enh f else sharedPayment enh f n)}.",
        "ITA 122.5(3), (3.005), (3.01), (3.06), (4.5), (4.6)"⟩,
      ⟨s!"Payments {(schedule enh f n).map c}.", "ITA 122.5(3.1), (3.2)"⟩,
      ⟨s!"January 2026 top-up {c (topUp f)}.", "ITA 122.5(3.004), (4.4)"⟩],
    ["eligibility, relations and dependants", "income and adjusted income", "shared custody"]⟩

/-! ## Truths -/

theorem zeros_sum (xs : List Cents) : (xs.map fun _ => (0 : Cents)).sum = 0 := by
  induction xs with
  | nil => rfl
  | cons _ _ ih => simp [ih]

/-- Lumping moves payments, never changing the total. -/
theorem lump_sum (l : List Cents) : (lump l).sum = l.sum := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    unfold lump; split
    · simp only [List.sum_cons, zeros_sum, Nat.add_zero]
    · simp [ih]

/-- Nor the number of payments. -/
theorem lump_length (l : List Cents) : (lump l).length = l.length := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    unfold lump; split
    · simp
    · simp [ih]

/-- In the enhanced years the regular payment gives way entirely. -/
theorem enhanced_replaces (enh : Amounts) (f : Facts) (h : enhancedYear f = true) :
    payment enh f = annualWith enh f / 4 := by
  simp [payment, h]

/-- Without shared custody, the shared formula gives the ordinary payment. -/
theorem shared_none (enh : Amounts) (f : Facts) : sharedPayment enh f 0 = payment enh f := by
  have key : ∀ x : Nat, (x + x) / 2 = x := by intro x; omega
  simp [sharedPayment, without]; exact key _

/-- The top-up is for the 2024 taxation year only. -/
theorem top_up_once (f : Facts) (h : f.taxationYear ≠ 2024) : topUp f = 0 := by
  simp [topUp, h]

/-- An agreement settles whose dependant a child is. -/
theorem agreement_settles (p : String) (ccb : List String) (d : String) : dependantOf (some p) ccb d = [p] := rfl

end Canteen.ITA.GstSpecial
