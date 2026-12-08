import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Answer

/-!
# Back-to-back arrangements under Part XIII: 212(3.1) to (3.94)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-212-3.1-3.94.txt`):

**212(3.1)** Subsection (3.2) applies when a taxpayer pays interest to an *immediate funder* (other than a
non-arm's-length Canadian resident, or a partnership of them), (c) a *relevant funder* has a debt with limited recourse
to, or a specified right connected with, a *relevant funding arrangement*, (d) tax would be higher were the interest
paid to an *ultimate funder*, and (e) at some time in the period the immediate funder's relevant funding arrangements
are at least 25% of the debt (with the taxpayer's cross-secured debts to it).

**(3.2)** The taxpayer is deemed, for 212(1)(b), to pay each ultimate funder interest of (A − B) × C/D × (E − F)/E: A
the interest, B the part 214(16) deems a dividend, C the period's average of the lesser of the debt and what is owed
to (or property it granted a specified right over from) the ultimate funder under the arrangements, less what it owes
under them, D the debt's average, E the rate were it paid to the ultimate funder, F the rate on the immediate funder.
**(3.21), (3.22)** Ultimate funders may jointly elect to designate one, taxed at least as heavily as each, to receive
all their deemed interest.

**(3.3), (3.4)** A relevant funder owing more under the arrangements (A) than it is owed (B) has each amount it owes
scaled by B/A. **(3.5)** An amount serving several debts is split among them in proportion to what is owed under each.
**(3.6), (3.7)** Shares or a royalty arrangement of a relevant funder linked to the interest are a relevant funding
arrangement, deemed a debt of (A − B) × C/D: what is owed to it under the arrangements less what it owes, times the
value of these shares or royalty over all of them.

**(3.9), (3.91)** For rents and royalties to a non-resident *immediate licensor* whose relevant royalty arrangement is
linked to another's royalty, payable to someone not at arm's length (or, at arm's length, mainly to reduce the tax),
where tax would be higher paid to the *ultimate licensor*: the taxpayer is deemed to pay each ultimate licensor
(A × B/C) × (D − E)/D, B/C its demonstrated share (else one over the number of them), D its rate (else the highest),
E the rate on the immediate licensor.

The (3.1)(c) and (3.9)(b) linkage and purpose tests are facts or judgment calls; amounts at each time of the period are
given, one entry per time. (3.8), (3.81) and (3.92) to (3.94) are in `BackToBackLinks`.
-/

namespace Canteen.ITA.BackToBack

open Canteen

def avg (xs : List Cents) : Cents := if xs.length = 0 then 0 else xs.sum / xs.length

/-- One ultimate funder: its Part XIII rate on the interest, and at each time of the period what is owed to it (G(b))
and what it owes (H) under the relevant funding arrangements. -/
structure Funder where
  id : Nat
  rate : Nat
  owedTo : List Cents
  owedBy : List Cents := []
  deriving Repr

structure Interest where
  /-- A and B. -/
  amount : Cents
  dividend : Cents := 0
  /-- (b): the immediate funder is a non-arm's-length Canadian resident (or a partnership of them). -/
  residentRelated : Bool := false
  /-- (c): a relevant funding arrangement is linked to the debt. -/
  linked : Answer
  /-- The debt outstanding at each time of the period. -/
  debt : List Cents
  /-- (e): at each time, the immediate funder's relevant funding arrangements, and the taxpayer's cross-secured debts
  to it. -/
  immediateArrangements : List Cents
  crossSecured : List Cents := []
  /-- F. -/
  immediateRate : Nat
  funders : List Funder
  deriving Repr

def Interest.twentyFive (i : Interest) : Bool :=
  (List.range i.debt.length).any fun k =>
    4 * i.immediateArrangements.getD k 0 ≥ i.debt.getD k 0 + i.crossSecured.getD k 0

/-- (3.1): subsection (3.2) applies. -/
def Interest.applies (i : Interest) : Bool :=
  !i.residentRelated && i.linked.value && i.funders.any (·.rate > i.immediateRate) && i.twentyFive

/-- C for one ultimate funder. -/
def Interest.c (i : Interest) (f : Funder) : Cents :=
  avg ((List.range i.debt.length).map fun k => min (i.debt.getD k 0) (f.owedTo.getD k 0) - f.owedBy.getD k 0)

/-- (3.2): the interest deemed paid to an ultimate funder. -/
def Interest.deemed (i : Interest) (f : Funder) : Cents :=
  let d := avg i.debt
  if !i.applies || d = 0 || f.rate = 0 then 0
  else (i.amount - i.dividend) * i.c f * (f.rate - i.immediateRate) / (d * f.rate)

def Interest.deemedAll (i : Interest) : List (Nat × Cents) := i.funders.map fun f => (f.id, i.deemed f)

/-- (3.21), (3.22): the electing funders' deemed interest all goes to the designated one, if its rate is no lower. -/
def elect (i : Interest) (electing : List Nat) (designated : Nat) : List (Nat × Cents) :=
  let rateOf (id : Nat) := ((i.funders.find? (·.id == id)).map (·.rate)).getD 0
  let ok := electing.contains designated && electing.all fun e => rateOf e ≤ rateOf designated
  if !ok then i.deemedAll
  else
    let moved := ((i.deemedAll.filter fun p => electing.contains p.1).map (·.2)).sum
    (i.deemedAll.filter fun p => !electing.contains p.1) ++ [(designated, moved)]

/-- (3.3), (3.4): an amount a relevant funder owes, when it owes `owes` in all and is owed `owed`. -/
def scaled (amount owes owed : Cents) : Cents := if owes > owed then amount * owed / owes else amount

/-- (3.5): the part of `amount` for one debt, `forThis` of `forAll` owed to the funder. -/
def split (amount forThis forAll : Cents) : Cents := if forAll = 0 then 0 else amount * forThis / forAll

/-- (3.7)(d): the debt deemed owed under linked shares or royalties. -/
def characterDebt (owedTo owes value totalValue : Cents) : Cents :=
  if totalValue = 0 then 0 else (owedTo - owes) * value / totalValue

/-- One ultimate licensor: its rate and any share demonstrated to be allocable to it. -/
structure Licensor where
  id : Nat
  rate : Nat
  allocable : Option Cents := none
  deriving Repr

structure Royalty where
  amount : Cents
  /-- (3.9)(b): the linked royalty arrangement, payable to someone not at arm's length or mainly to reduce the tax. -/
  linked : Answer
  immediateRate : Nat
  licensors : List Licensor
  deriving Repr

def Royalty.applies (r : Royalty) : Bool := r.linked.value && r.licensors.any (·.rate > r.immediateRate)

def Royalty.demonstrated (r : Royalty) : Bool := r.licensors.all (·.allocable.isSome)

/-- (3.91): the amount deemed paid to an ultimate licensor. -/
def Royalty.deemed (r : Royalty) (l : Licensor) : Cents :=
  if !r.applies then 0
  else if r.demonstrated then
    let c := (r.licensors.map (·.allocable.getD 0)).sum
    if c = 0 || l.rate = 0 then 0 else r.amount * l.allocable.getD 0 * (l.rate - r.immediateRate) / (c * l.rate)
  else
    let d := (r.licensors.map (·.rate)).foldl max 0
    if d = 0 then 0 else r.amount * (d - r.immediateRate) / (r.licensors.length * d)

/-! ## Results -/

theorem resident_related (i : Interest) (h : i.residentRelated = true) : i.applies = false := by
  simp [Interest.applies, h]

theorem not_linked (i : Interest) (h : i.linked.value = false) : i.applies = false := by
  simp [Interest.applies, h]

/-- No higher rate for the ultimate funder: nothing deemed. -/
theorem same_rate (i : Interest) (f : Funder) (h : f.rate ≤ i.immediateRate) : i.deemed f = 0 := by
  unfold Interest.deemed
  simp only
  split
  · rfl
  · rw [Nat.sub_eq_zero_of_le h, Nat.mul_zero, Nat.zero_div]

private theorem frac_le (a c e f d : Nat) (hc : c ≤ d) (hf : e - f ≤ e) :
    a * c * (e - f) / (d * e) ≤ a := by
  apply Nat.div_le_of_le_mul
  calc a * c * (e - f) ≤ a * d * e := Nat.mul_le_mul (Nat.mul_le_mul_left a hc) hf
    _ = d * e * a := by rw [Nat.mul_comm a d, Nat.mul_assoc, Nat.mul_comm a e, ← Nat.mul_assoc]

/-- Where the funding never exceeds the average debt, the deemed interest is within the interest paid. -/
theorem deemed_le (i : Interest) (f : Funder) (h : i.c f ≤ avg i.debt) : i.deemed f ≤ i.amount - i.dividend := by
  unfold Interest.deemed
  simp only
  split
  · exact Nat.zero_le _
  · exact frac_le _ _ _ _ _ h (Nat.sub_le _ _)

theorem scaled_le (a o d : Cents) : scaled a o d ≤ a := by
  unfold scaled; split
  · rename_i h; exact Nat.div_le_of_le_mul (Nat.mul_comm o a ▸ Nat.mul_le_mul_left a (Nat.le_of_lt h))
  · exact Nat.le_refl _

theorem royalty_not_linked (r : Royalty) (l : Licensor) (h : r.linked.value = false) : r.deemed l = 0 := by
  simp [Royalty.deemed, Royalty.applies, h]

def explain (i : Interest) : Finding :=
  ⟨i.applies,
    [⟨if i.twentyFive then "The immediate funder's arrangements reach 25% of the debt." else "Under 25% throughout.",
      "ITA 212(3.1)(e)"⟩] ++
    i.funders.map (fun f => ⟨s!"Interest deemed paid to funder {f.id}: {formatCents (i.deemed f)}.", "ITA 212(3.2)"⟩),
    i.linked.judgments⟩

end Canteen.ITA.BackToBack
