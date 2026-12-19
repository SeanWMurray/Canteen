import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Retirement compensation arrangements: the employee's side (56(1)(x), (y), (z), 56(10) to (12), 60(t), (u))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-56-1-x-y-z-10-12-60-t-u.txt`):

**56(1)(x)** Amounts (including returned contributions) received by anyone out of an RCA in respect of the taxpayer's
employment are the taxpayer's income, unless included in the recipient's income under 12(1)(n.3). **(y)** Proceeds of
disposing of an interest in an RCA are income. **(z)** Amounts received out of an RCA in respect of someone else's
employment are income except as included under 12(1)(n.3), or under (x) or 70(2) for a Canadian resident. **56(10)** An
RCA within a broader plan is a separate arrangement, and payments out of the plan come first from it unless the plan
says otherwise. **(11)** A sale by an RCA trust below value, a purchase above value, or free or cheap use of its property
is a receipt out of the RCA of the difference. **(12)** An amount treated as distributed from a foreign retirement
arrangement under that country's law is a payment received then. **60(t)** The taxpayer deducts, for an RCA, the lesser
of the (x), (z) and 70(2) inclusions for the year and (A) their own non-deductible contributions, (A.1) amounts
transferred in from another RCA under 207.6(7) to the extent deductible there, (B) amounts paid while resident to
acquire an interest, and (C) proceeds of disposing of an interest received while resident, less (D) amounts deducted
under (t) or (u) before and (E) amounts transferred out under 207.6(7). **(u)** For (y) inclusions, the same without (C).

The arrangement's terms, residence and the amounts are given.
-/

namespace Canteen.ITA.RetirementCompensation

open Canteen

structure Basis where
  /-- (A): the taxpayer's contributions not deducted under 8(1)(m.2). -/
  contributions : Cents := 0
  /-- (A.1): transferred in from another RCA under 207.6(7), to the extent deductible there. -/
  transferredIn : Cents := 0
  /-- (B): paid while resident to acquire an interest. -/
  acquisitionCost : Cents := 0
  /-- (C): proceeds of disposing of an interest, received while resident. -/
  dispositionProceeds : Cents := 0
  /-- (D): deducted under 60(t) or (u) in earlier years. -/
  deductedBefore : Cents := 0
  /-- (E): transferred out to another RCA under 207.6(7). -/
  transferredOut : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 60(t): the deduction against (x), (z) and 70(2) inclusions. -/
def distributionDeduction (included : Cents) (b : Basis) : Cents :=
  min included (b.contributions + b.transferredIn + b.acquisitionCost + b.dispositionProceeds -
    (b.deductedBefore + b.transferredOut))

/-- 60(u): the deduction against (y) inclusions. -/
def dispositionDeduction (included : Cents) (b : Basis) : Cents :=
  min included (b.contributions + b.transferredIn + b.acquisitionCost - (b.deductedBefore + b.transferredOut))

/-- 56(11): the deemed receipt from a non-arm's length dealing with the RCA trust. -/
def deemedReceipt (value consideration : Cents) : Cents := value - consideration

/-- 56(10)(b): the part of a payment out of a broader plan that comes from the RCA. -/
def fromRca (payment rcaBalance : Cents) (planSaysOtherwise : Bool) (stated : Cents := 0) : Cents :=
  if planSaysOtherwise then min payment stated else min payment rcaBalance

def explain (included : Cents) (b : Basis) : Finding :=
  let c := formatCents
  ⟨distributionDeduction included b > 0,
    [⟨s!"RCA receipts included {c included}.", "ITA 56(1)(x), (z)"⟩,
     ⟨s!"Deducted {c (distributionDeduction included b)} for the taxpayer's own unrecovered contributions and cost.",
      "ITA 60(t)"⟩],
    ["the arrangement's terms", "the taxpayer's contributions and cost"]⟩

/-! ## Truths -/

/-- The deduction never exceeds the inclusion. -/
theorem t_le (i : Cents) (b : Basis) : distributionDeduction i b ≤ i := Nat.min_le_left _ _

/-- With no contributions of one's own, nothing is deductible: employer-funded RCA benefits are fully taxed. -/
theorem employer_funded (i : Cents) (b : Basis) (h : b.contributions = 0) (h1 : b.transferredIn = 0)
    (h2 : b.acquisitionCost = 0) (h3 : b.dispositionProceeds = 0) : distributionDeduction i b = 0 := by
  simp [distributionDeduction, h, h1, h2, h3]

/-- Own contributions are recovered once: after deducting them all, nothing more. -/
theorem recovered_once (i : Cents) (b : Basis) (h : b.contributions + b.transferredIn + b.acquisitionCost +
    b.dispositionProceeds ≤ b.deductedBefore) : distributionDeduction i b = 0 := by
  have key : ∀ i a d e : Nat, a ≤ d → min i (a - (d + e)) = 0 := by intro i a d e h; omega
  exact key _ _ _ _ h

/-- A sale by the RCA trust at value is no receipt. -/
theorem at_value (v : Cents) : deemedReceipt v v = 0 := Nat.sub_self _

/-- `explain` concludes a deduction exactly when there is one. -/
theorem explain_sound (i : Cents) (b : Basis) :
    (explain i b).conclusion = decide (distributionDeduction i b > 0) := rfl

end Canteen.ITA.RetirementCompensation
