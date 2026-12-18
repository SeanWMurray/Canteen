import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The Canada child benefit and child disability benefit (122.61(1), (1.1), (5))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-122.61-1-1.1-5.txt`):

**122.61(1)** For each month, an overpayment of (A + M) / 12 is deemed to arise. A is E − Q: E is $6,400 for each
qualified dependant under six at the start of the month and $5,400 for each other one; Q is nil if adjusted income is
$30,000 or less, then 7%, 13.5%, 19% or 23% (for one, two, three or more children) of income over $30,000 up to $65,000,
and above $65,000, $2,450, $4,725, $6,650 or $8,050 plus 3.2%, 5.7%, 8% or 9.5% of income over $65,000. M is N − O: N is
$2,730 for each qualified dependant eligible for the disability tax credit (118.3), and O is nil to $65,000, then 3.2%
(one such child) or 5.7% (two or more) of income over $65,000.

**122.61(1.1)** A shared-custody parent receives 1/2 × (A + B): A the amount counting the shared children, B the amount
not counting them. **(5)** Each dollar amount in (1) is indexed every July from 2017 to inflation.

The dollar amounts default to the 2016 amounts in the Act; the indexed amounts for the benefit year are given. The
children, their ages and disability credit eligibility, shared custody and the family's adjusted income (both spouses'
incomes under 122.6) are given. A and M are each taken as nil rather than negative, as paid in practice; when A is
negative M is too, so the total is unaffected. The lump-sum rule for monthly amounts under $20 (122.61(2)), the 2020
and 2021 supplements ((1.01), (1.2)) and the eligibility conditions of 122.6 are not encoded.
-/

namespace Canteen.ITA.ChildBenefit

open Canteen

/-- The dollar amounts in 122.61(1), as indexed under (5) for the benefit year. -/
structure Amounts where
  under6 : Cents := 640000
  sixTo17 : Cents := 540000
  firstThreshold : Cents := 3000000
  secondThreshold : Cents := 6500000
  /-- The fixed parts of Q above the second threshold, for one, two, three, and four or more children. -/
  fixed1 : Cents := 245000
  fixed2 : Cents := 472500
  fixed3 : Cents := 665000
  fixed4 : Cents := 805000
  disability : Cents := 273000
  deriving Repr, DecidableEq, Inhabited

/-- The children at the start of the month. -/
structure Children where
  under6 : Nat := 0
  sixTo17 : Nat := 0
  /-- Of these, eligible for the disability tax credit. -/
  disabled : Nat := 0
  deriving Repr, DecidableEq, Inhabited

def Children.count (c : Children) : Nat := c.under6 + c.sixTo17

/-- Q's rates in basis points, below and above the second threshold. -/
def lowerRate : Nat → Nat
  | 0 => 0 | 1 => 700 | 2 => 1350 | 3 => 1900 | _ => 2300

def upperRate : Nat → Nat
  | 0 => 0 | 1 => 320 | 2 => 570 | 3 => 800 | _ => 950

def Amounts.fixed (a : Amounts) : Nat → Cents
  | 0 => 0 | 1 => a.fixed1 | 2 => a.fixed2 | 3 => a.fixed3 | _ => a.fixed4

/-- E. -/
def e (a : Amounts) (c : Children) : Cents := c.under6 * a.under6 + c.sixTo17 * a.sixTo17

/-- Q. -/
def q (a : Amounts) (c : Children) (income : Cents) : Cents :=
  if income ≤ a.firstThreshold then 0
  else if income ≤ a.secondThreshold then (income - a.firstThreshold) * lowerRate c.count / 10000
  else a.fixed c.count + (income - a.secondThreshold) * upperRate c.count / 10000

/-- N − O, taken as nil if negative. -/
def m (a : Amounts) (c : Children) (income : Cents) : Cents :=
  let o := if income ≤ a.secondThreshold || c.disabled = 0 then 0
    else (income - a.secondThreshold) * (if c.disabled = 1 then 320 else 570) / 10000
  c.disabled * a.disability - o

/-- 122.61(1): the month's benefit, (A + M) / 12. -/
def monthly (a : Amounts) (c : Children) (income : Cents) : Cents := ((e a c - q a c income) + m a c income) / 12

/-- 122.61(1.1): a shared-custody parent's month, half of the amount with and the amount without the shared children. -/
def sharedMonthly (a : Amounts) (all notShared : Children) (income : Cents) : Cents :=
  (monthly a all income + monthly a notShared income) / 2

def explain (a : Amounts) (c : Children) (income : Cents) : Finding :=
  let fc := formatCents
  ⟨monthly a c income > 0,
    [⟨s!"E {fc (e a c)}, Q {fc (q a c income)}, M {fc (m a c income)}: {fc (monthly a c income)} a month.",
      "ITA 122.61(1)"⟩],
    ["the children and their ages", "disability credit eligibility", "the family's adjusted income",
      "the indexed amounts"]⟩

/-! ## Truths -/

/-- No children, no benefit. -/
theorem no_children (a : Amounts) (i : Cents) : monthly a {} i = 0 := by
  simp [monthly, e, m]

/-- At or below the first threshold the full amounts are paid. -/
theorem full_below (a : Amounts) (c : Children) (i : Cents) (h : i ≤ a.firstThreshold) (h2 : a.firstThreshold ≤ a.secondThreshold) :
    monthly a c i = (e a c + c.disabled * a.disability) / 12 := by
  have : i ≤ a.secondThreshold := Nat.le_trans h h2
  simp [monthly, q, m, h, this]

/-- In the Act's 2016 amounts, Q is continuous at $65,000: each fixed amount is the lower rate on $35,000. -/
theorem continuous_at_second :
    ∀ n ∈ [1, 2, 3, 4], (6500000 - 3000000) * lowerRate n / 10000 = ({} : Amounts).fixed n := by decide

/-- A parent whose children are all shared receives half. -/
theorem all_shared (a : Amounts) (c : Children) (i : Cents) : sharedMonthly a c {} i = monthly a c i / 2 := by
  simp [sharedMonthly, no_children]

/-- The disability supplement is never more than $2,730 (indexed) a child a year. -/
theorem m_le (a : Amounts) (c : Children) (i : Cents) : m a c i ≤ c.disabled * a.disability := Nat.sub_le _ _

/-- `explain` concludes a benefit is payable exactly when one is. -/
theorem explain_sound (a : Amounts) (c : Children) (i : Cents) :
    (explain a c i).conclusion = decide (monthly a c i > 0) := rfl

end Canteen.ITA.ChildBenefit
