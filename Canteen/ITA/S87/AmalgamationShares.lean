import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 87(3), (3.1), (5) to (7) and (9): paid-up capital, options, obligations, and triangular amalgamations

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-87-3-3.1-5-7-9.txt`):

**87(3)** On an amalgamation of Canadian corporations, the paid-up capital of each class of the new corporation's shares
is reduced by its share (by paid-up capital) of the excess of the new corporation's total paid-up capital over the
predecessors' (other than shares held by other predecessors), and (b) increased by the lesser of the dividends later
deemed by 84(3), (4) and (4.1) on the class beyond those that would have been without (a), and the reduction. **(3.1)**
If each class of each predecessor becomes a separate identical class of the new corporation (same holders, numbers,
terms and paid-up capital) and the new corporation elects, (3) does not apply and each class continues.

**87(5)** A holder (other than a predecessor) of an option, as capital property, to acquire a predecessor's shares that
receives only an option to acquire the new corporation's shares disposes of the old at its adjusted cost base and
acquires the new at that cost; the new option is taxable Canadian property for 60 months if the old was. **(5.1)** The
old option's 53(2)(g.1) amounts are deducted from and added back to the new's adjusted cost base.

**87(6)** A holder (other than a predecessor) of a bond, debenture, note or similar obligation of a predecessor, as
capital property, that receives only such an obligation of the new corporation payable at maturity in the same amount,
disposes of the old at its adjusted cost base and acquires the new at that cost. **(6.1)** For a convertible one, the
(g.1) amounts carry over likewise. **(7)** A predecessor's debt that becomes the new corporation's, payable at maturity
in the same amount, is not transferred: the new corporation is treated as having issued it when the predecessor did.

**87(9)** On a merger of taxable Canadian corporations into a new corporation controlled by a taxable Canadian
corporation (the parent) whose shares are issued to the predecessors' shareholders: (a) the parent shares are treated
as new corporation shares for 87(1)(c) and (4); (b) the paid-up capital of the parent's classes that include parent
shares is ground, like 87(3), by the excess of the parent's total paid-up capital after the merger over the paid-up
capital of the parent's and the predecessors' shares before it (leaving out predecessor shares held by the parent or
other predecessors, and those not exchanged for parent shares), with the same add-back; and (c) where the parent owns
all of the new corporation's shares, the parent's cost of them is the 87(4)(b) cost plus what it designates, up to,
for each class, its value less that cost, and in all, the excess of the new corporation's net tax cost (money and cost
amounts less debts) over the parent's adjusted cost base of the predecessors' shares it owned.

The paid-up capitals, adjusted cost bases, values and cost amounts are given; proportions are rounded down to the cent.
-/

namespace Canteen.ITA.AmalgamationShares

/-- A class of the new corporation's (or the parent's) shares: its paid-up capital without the grind. -/
structure ShareClass where
  name : String
  puc : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 87(3)(a), 87(9)(b)(i): the reduction for a class: its share of the excess of the total over the predecessors'. -/
def reduction (classes : List ShareClass) (predecessorsPuc : Cents) (c : ShareClass) : Cents :=
  let total := (classes.map (·.puc)).sum
  if total = 0 then 0 else (total - predecessorsPuc) * c.puc / total

/-- 87(3)(b), 87(9)(b)(ii): the add-back: the lesser of the excess deemed dividends and the reduction. -/
def addBack (r deemed deemedWithoutReduction : Cents) : Cents := min (deemed - deemedWithoutReduction) r

/-- 87(3), (3.1): the class's paid-up capital. -/
def paidUpCapital (classes : List ShareClass) (predecessorsPuc : Cents) (elected31 : Bool) (c : ShareClass)
    (deemed deemedWithoutReduction : Cents := 0) : Cents :=
  if elected31 then c.puc
  else
    let r := reduction classes predecessorsPuc c
    c.puc - r + addBack r deemed deemedWithoutReduction

/-- 87(5), (6): a predecessor's option or obligation exchanged. -/
structure Exchange where
  /-- Capital property of a holder that is not a predecessor; only the new corporation's option (or obligation) received. -/
  qualifies : Bool := true
  /-- (6): the new obligation pays the same amount at maturity. -/
  sameMaturityAmount : Bool := true
  adjustedCostBase : Cents
  /-- The value of what is received (for a disposition outside the rollover). -/
  valueReceived : Cents
  deriving Repr, DecidableEq, Inhabited

def Exchange.rolls (e : Exchange) : Bool := e.qualifies && e.sameMaturityAmount

/-- 87(5)(a), (6)(a): the proceeds of the old: its adjusted cost base (otherwise, the value received). -/
def Exchange.proceeds (e : Exchange) : Cents := if e.rolls then e.adjustedCostBase else e.valueReceived

/-- 87(5)(b), (6)(b): the cost of the new. -/
def Exchange.newCost (e : Exchange) : Cents := e.proceeds

/-- 87(5): the new option is taxable Canadian property, `months` whole months after, if the old was. -/
def optionTCP (e : Exchange) (oldWasTCP : Bool) (months : Nat) : Bool := e.rolls && oldWasTCP && decide (months < 60)

/-- 87(5.1), (6.1): the (g.1) deduction and addition cancel. -/
def afterG1 (acb g1 : Cents) : Cents := acb - g1 + g1

/-- 87(9)(c): the triangular amalgamation cost of the new corporation's shares to the parent. -/
structure Triangular where
  /-- The parent owns all the new corporation's shares immediately after. -/
  ownsAll : Bool := true
  /-- (c)(ii)(A)(I): the new corporation's money and the cost amounts of its property, and its debts and obligations. -/
  moneyAndCostAmounts : Cents
  debts : Cents := 0
  /-- (II): the parent's adjusted cost base of the predecessors' shares it owned. -/
  predecessorAcb : Cents := 0
  /-- Each class: (i) its 87(4)(b) cost to the parent, its value, and what the parent designates. -/
  classes : List (Cents × Cents × Cents)
  deriving Repr, DecidableEq, Inhabited

/-- (c)(ii)(A): the room. -/
def Triangular.room (t : Triangular) : Cents := (t.moneyAndCostAmounts - t.debts) - t.predecessorAcb

/-- The designations, each within (B), in order within (C). -/
def bumps : Cents → List (Cents × Cents × Cents) → List Cents
  | _, [] => []
  | room, (cost, value, designated) :: cs =>
    let b := min room (min designated (value - cost))
    b :: bumps (room - b) cs

/-- 87(9)(c): the parent's cost of each class. -/
def Triangular.costs (t : Triangular) : List Cents :=
  if t.ownsAll then (t.classes.zip (bumps t.room t.classes)).map fun ((c, _, _), b) => c + b else t.classes.map (·.1)

/-! ## Truths -/

/-- 87(3): the reduction is never more than the class's paid-up capital. -/
theorem reduction_le (cs : List ShareClass) (p : Cents) (c : ShareClass) : reduction cs p c ≤ c.puc := by
  unfold reduction; simp only; split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (Nat.mul_le_mul_right _ (Nat.sub_le _ _))

private theorem sub_add_min (i r x : Nat) (h : r ≤ i) : i - r + min x r ≤ i := by omega

/-- 87(3): never more paid-up capital than without the grind. -/
theorem paidUpCapital_le (cs : List ShareClass) (p : Cents) (e : Bool) (c : ShareClass) (d w : Cents) :
    paidUpCapital cs p e c d w ≤ c.puc := by
  unfold paidUpCapital; split
  · exact Nat.le_refl _
  · exact sub_add_min _ _ _ (reduction_le cs p c)

/-- 87(5), (6): the rollover leaves no gain or loss: proceeds and new cost are the old adjusted cost base. -/
theorem no_gain (e : Exchange) (h : e.rolls = true) : e.proceeds = e.adjustedCostBase ∧ e.newCost = e.adjustedCostBase := by
  simp [Exchange.newCost, Exchange.proceeds, h]

private theorem step (room b s : Nat) (hb : b ≤ room) (hs : s ≤ room - b) : b + s ≤ room := by omega

theorem bumps_le : ∀ (room : Cents) (cs : List (Cents × Cents × Cents)), (bumps room cs).sum ≤ room
  | _, [] => Nat.zero_le _
  | room, (c, v, d) :: cs => by
    simp only [bumps, List.sum_cons]
    exact step _ _ _ (Nat.min_le_left _ _) (bumps_le _ cs)

/-- 87(9)(c)(ii)(C): the total bump never exceeds the room. -/
theorem bump_total (t : Triangular) : (bumps t.room t.classes).sum ≤ t.room := bumps_le _ _

end Canteen.ITA.AmalgamationShares
