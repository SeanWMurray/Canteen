import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 18.1: matchable expenditures on rights to receive production

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-18.1.txt`):

**18.1(1)** A *matchable expenditure* is one made to acquire, preserve or protect a *right to receive production* (a
right to amounts computed by reference to another's use of property, production, revenue, profit, cash flow, prices,
dividends and the like; not a trust income interest or resource property), or to fulfil a related obligation, other than
a section 20 deduction. **(2), (3)** It is deductible only as (4) allows: each year, the least of (a) the lesser of 1/5 of
it and its share A/B × C for the months of the year after the right was acquired (B being the right's term in months, at
most 240), plus last year's unused (a) amount; (b) the year's income from the right, plus last year's unused (b) amount;
and (c) what would have been deductible to date but for the section less what has been deducted.

**(5)** An expenditure made before the right is acquired is made when it is acquired; renewal rights extend the term;
related rights are one; an indefinite term is 240 months. **(6)** Proceeds of disposing of the right are income. **(7)**
On disposing of all the right, or its expiry, the whole (c) amount is deductible; **(8) to (10)** but not where the
taxpayer or an affiliated or non-arm's length person holds the right or an identical one 30 days around the disposition
(or a holder of the right holds a tax shelter right within 30 days after): the least of the (4) amounts continues until
the substitute has been gone for 30 days, or an emigration, loss restriction event or winding-up. **(14)** A right with
a reasonably certain return is a prescribed debt obligation, and nothing is deductible under (3). **(15), (16)** Ceded
insurance commissions between supervised insurers, and expenditures not paid to acquire the right from another, not
related to a tax shelter and not mainly for a tax benefit, are outside (2) to (13). **(17)** The (a) limit does not
apply if income from the right in the year of the expenditure exceeds 80% of it and it was not paid to acquire the right
from another.
-/

namespace Canteen.ITA.MatchableExpenditures

structure Right where
  /-- C: the matchable expenditure. -/
  expenditure : Cents
  /-- The right's term in months from its acquisition, with renewals ((5)(b)); none if indefinite ((5)(d)). -/
  termMonths : Option Nat
  /-- (15), (16): outside the matching rules. -/
  excluded : Bool := false
  /-- (14): a reasonably certain rate of return. -/
  certainReturn : Bool := false
  /-- (17): income in the year of the expenditure over 80% of it, and not paid to acquire the right from another. -/
  quickRecovery : Bool := false
  deriving Repr

/-- B: the lesser of 240 and the term in months. -/
def Right.b (r : Right) : Nat := match r.termMonths with
  | some m => min 240 m
  | none => 240

structure Year where
  /-- A: months of the year after the day the right was acquired. -/
  monthsAfter : Nat
  /-- (b)(i): income from the right for the year (net of reserves), including (6) proceeds. -/
  income : Cents := 0
  /-- (c)(i): the part of the expenditure that would, but for the section, be deductible for this year. -/
  otherwiseDeductible : Cents := 0
  /-- (7): all the right was disposed of, or it expired, in the year. -/
  ends : Bool := false
  /-- (8), (9): a substitute or tax shelter right is held around the end; and (10)(b): the year in which the
  suspension ends. -/
  substituted : Bool := false
  suspensionEnds : Bool := false
  deriving Repr

structure State where
  carryA : Cents := 0
  carryB : Cents := 0
  otherwise : Cents := 0
  deducted : Cents := 0
  /-- Whether (10) applies (the right ended with a substitute held). -/
  suspended : Bool := false
  deriving Repr

/-- (4)(a), before last year's carry. -/
def Right.aLimit (r : Right) (y : Year) : Cents :=
  min (r.expenditure / 5) (y.monthsAfter * r.expenditure / r.b)

/-- (4)(c): what would have been deductible to date but for the section, less what has been deducted. -/
def remaining (s : State) (y : Year) : Cents := (s.otherwise + y.otherwiseDeductible) - s.deducted

/-- (4)(a) with last year's unused amount; unlimited under (17). -/
def Right.a (r : Right) (s : State) (y : Year) : Cents :=
  if r.quickRecovery then remaining s y else r.aLimit y + s.carryA

/-- (4)(b) with last year's unused amount. -/
def b (s : State) (y : Year) : Cents := y.income + s.carryB

/-- (7), (10)(b): the year the whole remainder is released. -/
def releases (s : State) (y : Year) : Bool :=
  (y.ends && !y.substituted) || ((s.suspended || (y.ends && y.substituted)) && y.suspensionEnds)

/-- (3), (4), (7), (10), (14) to (16): the year's deduction. -/
def deduction (r : Right) (s : State) (y : Year) : Cents :=
  if r.certainReturn then 0
  else if r.excluded || releases s y then remaining s y
  else min (min (r.a s y) (b s y)) (remaining s y)

def step (r : Right) (s : State) (y : Year) : State × Cents :=
  let d := deduction r s y
  ({ carryA := r.a s y - d, carryB := b s y - d, otherwise := s.otherwise + y.otherwiseDeductible,
     deducted := s.deducted + d, suspended := (s.suspended || (y.ends && y.substituted)) && !y.suspensionEnds }, d)

def run (r : Right) (s : State) : List Year → State × List Cents
  | [] => (s, [])
  | y :: ys =>
    let now := step r s y
    let rest := run r now.1 ys
    (rest.1, now.2 :: rest.2)

/-! ## Results -/

/-- Never more than what would have been deductible to date, less what has been deducted. -/
theorem deduction_le (r : Right) (s : State) (y : Year) : deduction r s y ≤ remaining s y := by
  unfold deduction
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.le_refl _
    · exact Nat.min_le_right _ _

private theorem add_rem (a o x d : Nat) (h : a ≤ o) (hd : d ≤ o + x - a) : a + d ≤ o + x := by omega

/-- So the deductions never exceed what the section deferred. -/
theorem deducted_le (r : Right) (s : State) (h : s.deducted ≤ s.otherwise) (ys : List Year) :
    (run r s ys).1.deducted ≤ (run r s ys).1.otherwise := by
  induction ys generalizing s with
  | nil => exact h
  | cons y ys ih => exact ih _ (add_rem _ _ _ _ h (deduction_le r s y))

/-- Before the right ends, the deduction is matched to the income from it (with last year's unused amount). -/
theorem matched (r : Right) (s : State) (y : Year) (h1 : r.certainReturn = false) (h2 : r.excluded = false)
    (h3 : releases s y = false) : deduction r s y ≤ y.income + s.carryB := by
  simp only [deduction, h1, h2, h3, Bool.false_eq_true, ite_false, Bool.or_self]
  exact Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_right _ _)

/-- (4)(a): at most a fifth of the expenditure a year, plus last year's unused amount. -/
theorem fifth (r : Right) (s : State) (y : Year) (h1 : r.certainReturn = false) (h2 : r.excluded = false)
    (h3 : releases s y = false) (h5 : r.quickRecovery = false) :
    deduction r s y ≤ r.expenditure / 5 + s.carryA := by
  simp only [deduction, Right.a, h1, h2, h3, h5, Bool.false_eq_true, ite_false, Bool.or_self]
  exact Nat.le_trans (Nat.min_le_left _ _) (Nat.le_trans (Nat.min_le_left _ _)
    (Nat.add_le_add_right (Nat.min_le_left _ _) _))

/-- (14): nothing is deductible. -/
theorem certain (r : Right) (s : State) (y : Year) (h : r.certainReturn = true) : deduction r s y = 0 := by
  simp [deduction, h]

/-- (7): on the end of the right without a substitute, the whole remainder is deducted. -/
theorem ends_all (r : Right) (s : State) (y : Year) (h1 : r.certainReturn = false) (h3 : y.ends = true)
    (h4 : y.substituted = false) : deduction r s y = remaining s y := by
  have : releases s y = true := by simp [releases, h3, h4]
  simp [deduction, h1, this]

def explain (r : Right) (ys : List Year) : Finding :=
  ⟨true, [⟨s!"Matchable expenditure of {formatCents r.expenditure}: deducted {formatCents ((run r {} ys).2.sum)} over {ys.length} years.",
    "ITA 18.1(3), (4)"⟩], []⟩

end Canteen.ITA.MatchableExpenditures
