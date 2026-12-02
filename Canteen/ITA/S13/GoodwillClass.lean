import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 13(34) to (39) and paragraph 20(1)(b): goodwill and class 14.1

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-13-34-39-20-1-b.txt`):

**13(34)** Each business has a single goodwill property: (b) goodwill acquired with a business (or deemed by (35)) adds to
its cost; (c) on disposing of goodwill with part of the business (or by (37)), the taxpayer disposes of a portion with a
cost equal to the lesser of the goodwill's cost and the proceeds attributable to goodwill, and the cost is reduced by it.
**(35)** A capital outlay for the business that is not the cost of property, not deductible (or denied by a provision
other than 18(1)(b)), not paid to a creditor or a shareholder, partner or beneficiary, is goodwill acquired. **(36)** Not
the purchase of shares. **(37)** A capital receipt for the business that is not income, not a reduction of a cost or
balance, and not part of a capital gain or loss, is proceeds from disposing of goodwill (less outlays to obtain it).

**13(38)** For a business with eligible capital expenditure before 2017, class 14.1's opening capital cost is 4/3 × (A + B
− C) (A the cumulative eligible capital, B and C adjustments for past recaptures and deductions), allocated first to the
other former eligible capital property and then to goodwill; and the excess of (the capital cost + C) over A is deemed
capital cost allowance already taken. **(39)** On disposing of class 14.1 property acquired before 2017 (or of goodwill
then held), the taxpayer is deemed to acquire a class 14.1 property, for the class's undepreciated capital cost, at the
least of a quarter of the proceeds, a quarter of its capital cost and the (a) to (e) amount (for pre-2017 property, a
quarter of its capital cost; for goodwill, a quarter of its (38)(b)(iii) capital cost less what earlier dispositions
used), so the quarter that was never deductible is not recaptured.

**20(1)(b)** Incorporation expenses are deductible up to $3,000 (less what others deducted for the same corporation).

The amounts are given. Products are rounded down to the cent.
-/

namespace Canteen.ITA.GoodwillClass

/-! ## 13(34) to (37): the goodwill property -/

/-- 13(34)(c): disposing of goodwill with proceeds `p`: the cost disposed of, and the cost left. -/
def disposedCost (cost p : Cents) : Cents := min cost p
def costAfter (cost p : Cents) : Cents := cost - disposedCost cost p

/-- 13(35): an outlay that becomes goodwill. -/
structure Outlay where
  amount : Cents
  capital : Bool := true
  costOfProperty : Bool := false
  deductible : Bool := false
  deniedOtherThan18_1_b : Bool := false
  toCreditor : Bool := false
  toMember : Bool := false
  forShares : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Outlay.goodwill (o : Outlay) : Cents :=
  if o.capital && !o.costOfProperty && !o.deductible && !o.deniedOtherThan18_1_b && !o.toCreditor && !o.toMember && !o.forShares
  then o.amount else 0

/-- 13(37): a capital receipt that is proceeds of goodwill, net of outlays to obtain it. -/
def receiptProceeds (receipt outlays : Cents) (otherwiseCounted : Bool) : Cents :=
  if otherwiseCounted then 0 else receipt - outlays

/-! ## 13(38): the 2017 transition -/

structure Transition where
  /-- A, B, C. -/
  cec : Cents
  b : Cents := 0
  c : Cents := 0
  /-- The eligible capital expenditures for the other former eligible capital properties, in the order designated. -/
  others : List Cents := []
  deriving Repr, DecidableEq, Inhabited

/-- (a): the class's opening capital cost: 4/3 × (A + B − C). -/
def Transition.capitalCost (t : Transition) : Cents := 4 * ((t.cec + t.b) - t.c) / 3

/-- (b)(ii): the other properties' capital costs, in order, each up to what is left. -/
def allocate : Cents → List Cents → List Cents
  | _, [] => []
  | left, x :: xs => min x left :: allocate (left - min x left) xs

/-- (b)(iii): goodwill takes the rest. -/
def Transition.goodwillCost (t : Transition) : Cents := t.capitalCost - (allocate t.capitalCost t.others).sum

/-- (c): the capital cost allowance deemed already taken. -/
def Transition.deemedAllowance (t : Transition) : Cents := (t.capitalCost + t.c) - t.cec

/-- The undepreciated capital cost at the start: the capital cost less the deemed allowance. -/
def Transition.ucc (t : Transition) : Cents := t.capitalCost - t.deemedAllowance

/-! ## 13(39): the quarter not recaptured -/

/-- 13(39): the deemed acquisition: the least of a quarter of the proceeds, a quarter of the capital cost, and the (a)
to (e) amount. -/
def deemedAddition (proceeds capitalCost limit : Cents) : Cents := min (proceeds / 4) (min (capitalCost / 4) limit)

/-- (d): for goodwill, a quarter of the (38)(b)(iii) capital cost, less what earlier dispositions used. -/
def goodwillLimit (transitionGoodwill used : Cents) : Cents := transitionGoodwill / 4 - used

/-! ## 20(1)(b) -/

def incorporation (expenses othersDeducted : Cents) : Cents := min expenses (300000 - othersDeducted)

def explain (t : Transition) : Finding :=
  let c := formatCents
  ⟨true, [⟨s!"Cumulative eligible capital {c t.cec}: class 14.1 opens at a capital cost of {c t.capitalCost}, with {c t.deemedAllowance} " ++
    s!"deemed claimed, an undepreciated capital cost of {c t.ucc}; goodwill's share {c t.goodwillCost}.", "ITA 13(38)"⟩], []⟩

/-! ## Truths -/

/-- 13(34)(c): what is disposed of and what is left add up to the cost. -/
theorem goodwill_split (cost p : Cents) : disposedCost cost p + costAfter cost p = cost :=
  Nat.add_sub_cancel' (Nat.min_le_left _ _)

private theorem step (room b s : Nat) (hb : b ≤ room) (hs : s ≤ room - b) : b + s ≤ room := by omega

theorem allocate_le : ∀ (left : Cents) (xs : List Cents), (allocate left xs).sum ≤ left
  | _, [] => Nat.zero_le _
  | left, x :: xs => by
    simp only [allocate, List.sum_cons]
    exact step _ _ _ (Nat.min_le_right _ _) (allocate_le _ xs)

/-- 13(38)(b): the allocation never exceeds the class's capital cost. -/
theorem allocation_within (t : Transition) : (allocate t.capitalCost t.others).sum ≤ t.capitalCost := allocate_le _ _

/-- 13(39): never more than a quarter of the proceeds. -/
theorem quarter (p c l : Cents) : deemedAddition p c l ≤ p / 4 := Nat.min_le_left _ _

/-- 20(1)(b): at most $3,000. -/
theorem incorporation_le (e o : Cents) : incorporation e o ≤ 300000 :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.sub_le _ _)

end Canteen.ITA.GoodwillClass
