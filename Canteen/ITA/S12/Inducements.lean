import Canteen.Core.Money
import Canteen.Core.Answer
import Canteen.Core.Finding

/-!
# Paragraph 12(1)(x): inducements, reimbursements and assistance; and the elections to reduce cost instead

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-12-1-x-2.2-13-7.4-53-2.1.txt`):

**12(1)(x)** A taxpayer includes an amount (not prescribed) received in the course of earning income from a business or
property, from (i) a person paying it in the course of earning income, to benefit itself or non-arm's length persons,
or because it received such amounts, or (ii) a government, municipality or public authority, that can reasonably be
considered received (iii) as an inducement, or (iv) as a reimbursement, contribution, allowance or assistance for the
cost of property or an outlay or expense; to the extent it (v) was not otherwise included or deducted from a pool, (v.1)
is not a restrictive covenant amount included in a related person's income, (vi) does not reduce the cost or expense
under other provisions, (vii) does not reduce it under 12(2.2), 13(7.4) or 53(2)(s), (viii) is not a payment to acquire
an interest in the taxpayer, its business or its property, and (ix) is not an excluded loan.

**12(2.2)** For an outlay or expense (not the cost of property) made by the end of the following year, the taxpayer may
elect to reduce it by up to the amount received. **13(7.4)** For a depreciable property acquired in the year, the three
before or the one after, it may elect to reduce the capital cost by up to the least of the amount received, the capital
cost, and nil if disposed of before the year; amounts repaid under a legal obligation add back. **53(2.1), 53(2)(s)** For
other property acquired in that window, the same, reducing the adjusted cost base (less repayments).

Whether the payer, purpose and exclusions are met is a fact or a judgment call; the elections are given.
-/

namespace Canteen.ITA.Inducements

/-- What the amount relates to. -/
inductive Target where
  /-- An outlay or expense (12(2.2)): its amount, and whether made by the end of the following year. -/
  | expense (amount : Cents) (inWindow : Bool := true)
  /-- Depreciable property (13(7.4)): its capital cost otherwise, acquired in the window, disposed of before the year. -/
  | depreciable (capitalCost : Cents) (inWindow : Bool := true) (disposedBefore : Bool := false)
  /-- Other property (53(2.1)): its adjusted cost base without 53(2)(s). -/
  | property (adjustedCostBase : Cents) (inWindow : Bool := true) (disposedBefore : Bool := false)
  /-- An inducement not tied to a cost or expense. -/
  | none
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  amount : Cents
  /-- (i), (ii) and (iii) or (iv): from a qualifying payer, as an inducement or as assistance. Often a judgment call. -/
  qualifies : Answer := .fact true
  /-- (v) to (ix) and prescribed amounts: the part excluded (already included, reducing cost otherwise, a payment for an
  interest, an excluded loan, a related person's restrictive covenant). -/
  excluded : Cents := 0
  target : Target := .none
  /-- The amount elected under 12(2.2), 13(7.4) or 53(2.1). -/
  elected : Cents := 0
  /-- 13(7.4)(b), 53(2)(s): amounts repaid under a legal obligation, for the elected amount. -/
  repaid : Cents := 0
  deriving Repr, Inhabited

/-- The most that may be elected: the least of the amount received, the cost or expense, and nil if disposed of. -/
def maxElection (f : Facts) : Cents :=
  match f.target with
  | .expense e w => if w then min f.amount e else 0
  | .depreciable c w d => if w && !d then min f.amount c else 0
  | .property a w d => if w && !d then min f.amount a else 0
  | .none => 0

/-- The reduction actually made. -/
def reduction (f : Facts) : Cents := if f.qualifies.value then min f.elected (maxElection f) else 0

/-- 12(1)(x): the inclusion. -/
def inclusion (f : Facts) : Cents := if f.qualifies.value then f.amount - (f.excluded + reduction f) else 0

/-- The cost or expense after the election (with repayments added back for property). -/
def reducedCost (f : Facts) : Cents :=
  match f.target with
  | .expense e _ => e - reduction f
  | .depreciable c _ _ => c + min f.repaid (reduction f) - reduction f
  | .property a _ _ => a + min f.repaid (reduction f) - reduction f
  | .none => 0

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨inclusion f > 0, [⟨s!"Of {c f.amount} of assistance, {c (reduction f)} reduces the cost or expense on election, and {c (inclusion f)} " ++
      "is income.", "ITA 12(1)(x); 12(2.2); 13(7.4); 53(2.1)"⟩], f.qualifies.judgments⟩

/-! ## Truths -/

private theorem add_sub (a x r : Nat) (h : x + r ≤ a) : a - (x + r) + r + x = a := by omega

/-- Nothing is lost: income, the reduction and the excluded part make up the amount (where they fit). -/
theorem split (f : Facts) (hq : f.qualifies.value = true) (h : f.excluded + reduction f ≤ f.amount) :
    inclusion f + reduction f + f.excluded = f.amount := by
  simp only [inclusion, hq, ite_true]
  exact add_sub _ _ _ h

/-- The reduction never exceeds the amount received. -/
theorem reduction_le (f : Facts) : reduction f ≤ f.amount := by
  unfold reduction maxElection; split
  · refine Nat.le_trans (Nat.min_le_right _ _) ?_
    split
    · split
      · exact Nat.min_le_left _ _
      · exact Nat.zero_le _
    · split
      · exact Nat.min_le_left _ _
      · exact Nat.zero_le _
    · split
      · exact Nat.min_le_left _ _
      · exact Nat.zero_le _
    · exact Nat.zero_le _
  · exact Nat.zero_le _

/-- No election: all of it (less exclusions) is income. -/
theorem no_election (f : Facts) (hq : f.qualifies.value = true) (h : f.elected = 0) : inclusion f = f.amount - f.excluded := by
  simp [inclusion, reduction, hq, h]

/-- 13(7.4)(e), 53(2.1)(c): nothing may be elected for property disposed of before the year. -/
theorem disposed_nil (f : Facts) (c : Cents) (w : Bool) (h : f.target = .depreciable c w true) : maxElection f = 0 := by
  simp [maxElection, h]

end Canteen.ITA.Inducements
