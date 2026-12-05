import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# 111(5.01), (6), (7), (9) and (11): excess capacity after a loss restriction event, farm losses used elsewhere,
non-residents' losses, and partnership fuel tax rebates

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-111-5.01-6-7-9-11.txt`):

**111(5.01)** After a taxpayer is subject to a loss restriction event, the cumulative unused excess capacity (18.2(1))
of any taxpayer for a year ending later is determined without the particular taxpayer's absorbed, excess or transferred
capacity of years ending before: capacity, like losses, does not survive an acquisition of control, including capacity
transferred to a group member under 18.2(4).

**(6)** A farm loss, once the land is disposed of, is not a loss to the extent 53(1)(i) added it to the land's adjusted
cost base. **(7)** A farm loss included in a section 101 deduction is not a loss for later years.

**(9)** A non-resident's non-capital loss, restricted interest and financing expense, net capital loss, restricted farm
loss, farm loss and limited partnership loss for a year are computed (for the non-resident part of a year to which 114
applies, otherwise the whole year) as if its only income were 115(1)(a)(i) to (vi) income, its only gains and losses
from taxable Canadian property (not treaty-protected), and its only other losses from offices and employments in Canada
and businesses carried on in Canada (not treaty-protected).

**(11)** A partner is deemed to have received its share of a partnership's Excise Tax Act 68.4 fuel tax rebate, and to
have repaid its share of repayments, by its share of the partnership's income or loss computed without the rebate.

Capacity, losses, sources and shares are given.
-/

namespace Canteen.ITA.LossRules

/-! ## 111(5.01) -/

structure Capacity where
  /-- The taxpayer whose excess, absorbed or transferred capacity it is (an identifier). -/
  taxpayer : Nat
  /-- When its year ended. -/
  yearEnd : Nat
  /-- Positive (excess, received) and negative (absorbed, transferred out) amounts are given separately. -/
  excess : Cents
  used : Cents
  deriving Repr, DecidableEq

/-- Whether the entry survives a loss restriction event of `subject` at `lre`. -/
def Capacity.survives (c : Capacity) (subject lre : Nat) : Bool := !(c.taxpayer == subject && decide (c.yearEnd < lre))

/-- The cumulative unused excess capacity after (5.01). -/
def cumulative (cs : List Capacity) (subject lre : Nat) : Cents :=
  let kept := cs.filter (·.survives subject lre)
  (kept.map (·.excess)).sum - (kept.map (·.used)).sum

/-- No event (nobody subject to one): the plain total. -/
def plain (cs : List Capacity) : Cents := (cs.map (·.excess)).sum - (cs.map (·.used)).sum

/-- A loss restriction event wipes out all of the subject's own earlier capacity. -/
theorem wiped (y e u l : Nat) (h : y < l) (s : Nat) :
    cumulative [⟨s, y, e, u⟩] s l = 0 := by
  simp [cumulative, Capacity.survives, h]

/-! ## 111(6), (7): farm losses used elsewhere -/

/-- The farm loss remaining after amounts added to the land's cost (6) and used under section 101 (7). -/
def farmLossRemaining (loss addedToLand used101 : Cents) : Cents := loss - addedToLand - used101

theorem farm_le (l a u : Cents) : farmLossRemaining l a u ≤ l :=
  Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-! ## 111(9): non-residents' losses -/

inductive Source where
  /-- Income described in 115(1)(a)(i) to (vi), other than from businesses and gains. -/
  | canadianIncome
  | canadianEmployment
  /-- A business carried on in Canada; `treaty` if a treaty-protected business. -/
  | canadianBusiness (treaty : Bool)
  /-- A disposition of taxable Canadian property; `treaty` if treaty-protected property. -/
  | tcp (treaty : Bool)
  /-- Anything else: foreign businesses, other property. -/
  | other
  deriving Repr, DecidableEq

def Source.counts : Source → Bool
  | .canadianIncome | .canadianEmployment => true
  | .canadianBusiness p | .tcp p => !p
  | .other => false

structure Item where
  source : Source
  income : Cents := 0
  loss : Cents := 0
  /-- Earned in the non-resident part of the year. -/
  nonResidentPart : Bool := true
  deriving Repr, DecidableEq

/-- Whether an item counts, `partYear` when section 114 applies. -/
def Item.counts (i : Item) (partYear : Bool) : Bool := i.source.counts && (!partYear || i.nonResidentPart)

/-- 111(9): the loss for the year, Canadian sources only. -/
def nonResidentLoss (items : List Item) (partYear : Bool) : Cents :=
  let k := items.filter (·.counts partYear)
  (k.map (·.loss)).sum - (k.map (·.income)).sum

theorem foreign_ignored (l : Cents) (p : Bool) : nonResidentLoss [{ source := .other, loss := l }] p = 0 := by
  simp [nonResidentLoss, Item.counts, Source.counts]

/-! ## 111(11) -/

/-- A partner's share of the partnership's fuel tax rebate (or repayment). -/
def rebateShare (rebate memberShare partnershipIncome : Cents) : Cents :=
  if partnershipIncome = 0 then 0 else rebate * memberShare / partnershipIncome

def explain (items : List Item) (partYear : Bool) : Finding :=
  ⟨decide (0 < nonResidentLoss items partYear),
    [⟨s!"Counted items: {(items.filter (·.counts partYear)).length} of {items.length}; loss {formatCents (nonResidentLoss items partYear)}.",
      "ITA 111(9)"⟩], []⟩

end Canteen.ITA.LossRules
