import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 39(2.1) to (2.3): currency gains and losses on repaying an upstream loan

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-39-2.1-2.3.txt`):

**39(2.1)** A Canadian corporation (or a partnership of which one is a member), the *borrowing party*, that repays a
loan from a foreign affiliate of a *qualifying entity* (or from a partnership of which such an affiliate is a member)
reduces its foreign exchange capital gain or loss under 39(2) on the repayment by twice the foreign accrual property
income that the qualifying entities would include under 91(1) if the creditor's mirror loss (treated as a gain) or gain
were its only income: so where the group owns the creditor, the borrowing party's gain and the creditor's loss cancel,
and so do its loss and the creditor's gain (which 95(2)(g.04), in `AffiliateComputation`, excludes from the creditor's
income). **(2.2)** The qualifying entities are the borrowing party, its wholly-owning Canadian parents, Canadian
corporations wholly owned within that group (or substantially all owned by borrowing parties under 90(7)), and
partnerships of them. **(2.3)** Not if they jointly elected before 2019.

The creditor's mirror amount (in Canadian dollars), each path from the creditor to a qualifying entity (the share of a
creditor partnership's amount, and the entity's participating percentage), are given. Twice the taxable half of a gain
is the whole gain, so the reduction is computed as the participating share of the whole mirror amount, rounded down to
the cent.
-/

namespace Canteen.ITA.UpstreamLoanCurrency

/-- 39(2.2): how an entity stands to the borrowing party. -/
inductive Relation where
  /-- (a)(i), (b)(i): the borrowing party itself. -/
  | borrower
  /-- (a)(ii), (b)(ii)(A): a Canadian corporation of which the borrowing party (or such a corporation) is a subsidiary
  wholly-owned corporation; for a partnership borrower, the parent all its members are or are wholly owned by. -/
  | whollyOwningParent
  /-- (a)(iii)(A), (b)(ii)(B): a Canadian corporation each share of which is owned within the group. -/
  | whollyOwnedInGroup
  /-- (a)(iii)(B): a Canadian corporation substantially all owned by borrowing parties under 90(7). -/
  | ownedByBorrowingParties
  /-- (a)(iv), (b)(iii): a partnership each member of which is one of the above. -/
  | groupPartnership
  /-- Anyone else. -/
  | other
  deriving Repr, DecidableEq, Inhabited

/-- A Canadian taxpayer of which the creditor (or a member of a creditor partnership) is a foreign affiliate. -/
structure Entity where
  relation : Relation
  /-- Its participating percentage in the affiliate (basis points), for 91(1). -/
  participatingBp : Nat
  deriving Repr, DecidableEq, Inhabited

/-- 39(2.2): a qualifying entity. -/
def Entity.qualifying (e : Entity) : Bool := e.relation != .other

/-- One creditor affiliate, or one member of a creditor partnership that is a foreign affiliate, with the Canadian
entities of which it is a foreign affiliate. -/
structure Creditor where
  /-- (ii): the member's share (basis points) of the creditor partnership's amount; all of it for a creditor affiliate. -/
  shareBp : Nat := 10000
  entities : List Entity
  deriving Repr, DecidableEq, Inhabited

structure Repayment where
  /-- The borrowing party's capital gain or loss under 39(2) on the repayment. -/
  amount : Cents
  isLoss : Bool := false
  /-- The creditor's capital loss (for a gain) or capital gain (for a loss) on the repayment, in Canadian dollars. -/
  mirror : Cents
  creditors : List Creditor
  /-- (2.3): the joint election filed before 2019. -/
  elected : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- Twice the 91(1) inclusion, for one creditor: the qualifying entities' participating share of its part of the mirror
amount. -/
def Creditor.twice (mirror : Cents) (c : Creditor) : Cents :=
  ((c.entities.filter (·.qualifying)).map fun e => mirror * c.shareBp * e.participatingBp / 100000000).sum

/-- 39(2.1): the reduction, never more than the gain or loss. -/
def Repayment.reduction (r : Repayment) : Cents :=
  if r.elected then 0 else min r.amount ((r.creditors.map (·.twice r.mirror)).sum)

/-- The gain or loss after (2.1). -/
def Repayment.adjusted (r : Repayment) : Cents := r.amount - r.reduction

def explain (r : Repayment) : Finding :=
  let c := formatCents
  let kind := if r.isLoss then "loss" else "gain"
  ⟨r.reduction > 0, [⟨s!"A foreign exchange capital {kind} of {c r.amount} on repaying the upstream loan, reduced by " ++
    s!"{c r.reduction} to {c r.adjusted}.", "ITA 39(2.1)-(2.3)"⟩], []⟩

/-! ## Truths -/

/-- Never more than the gain or loss: the reduction never turns a gain into a loss, nor a loss into a gain. -/
theorem reduction_le (r : Repayment) : r.reduction ≤ r.amount := by
  unfold Repayment.reduction; split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

/-- (2.3): the election turns the rule off. -/
theorem elected_unchanged (r : Repayment) (h : r.elected = true) : r.adjusted = r.amount := by
  simp [Repayment.adjusted, Repayment.reduction, h]

private theorem whole (a : Nat) : a - min a (a * 10000 * 10000 / 100000000) = 0 := by
  rw [Nat.mul_assoc, Nat.mul_div_cancel a (by decide : 0 < 10000 * 10000)]; simp

private theorem sum_zero : ∀ (l : List Nat), (∀ x ∈ l, x = 0) → l.sum = 0
  | [], _ => rfl
  | x :: xs, h => by
    simp only [List.sum_cons, h x (List.mem_cons_self ..), sum_zero xs (fun y hy => h y (List.mem_cons_of_mem _ hy))]

/-- A wholly-owned creditor whose mirror amount equals the borrowing party's: the gain or loss is eliminated. -/
theorem wholly_owned (a : Cents) (l : Bool) :
    ({ amount := a, isLoss := l, mirror := a, creditors := [{ entities := [{ relation := .borrower, participatingBp := 10000 }] }] } : Repayment).adjusted = 0 := by
  simp [Repayment.adjusted, Repayment.reduction, Creditor.twice, Entity.qualifying]
  exact whole a

/-- No qualifying entity, no reduction. -/
theorem outsiders (r : Repayment) (h : ∀ c ∈ r.creditors, ∀ e ∈ c.entities, e.relation = .other) : r.reduction = 0 := by
  have hc : ∀ c ∈ r.creditors, c.twice r.mirror = 0 := by
    intro c hc
    have : c.entities.filter (·.qualifying) = [] := by
      rw [List.filter_eq_nil_iff]; intro e he; simp [Entity.qualifying, h c hc e he]
    simp [Creditor.twice, this]
  have : (r.creditors.map (·.twice r.mirror)).sum = 0 := by
    apply sum_zero; intro x hx
    obtain ⟨c, hc', rfl⟩ := List.mem_map.mp hx; exact hc c hc'
  unfold Repayment.reduction; split
  · rfl
  · rw [this]; exact Nat.min_zero _

end Canteen.ITA.UpstreamLoanCurrency
