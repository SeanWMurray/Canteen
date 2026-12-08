import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 66 adjustments: amounts receivable for resource work, unitizations, foreign recoveries, short years, the
cumulative offset designation, late designations, partnership timing, and lithium brine wells

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-66-12.1-12.5-13-14.6-16-21.txt`):

**66(12.1)** An amount receivable for property (not a share or Canadian resource property) or services whose original
cost was primarily (a) Canadian exploration (or exploration and development) expense is added to G of cumulative
Canadian exploration expense, and (b) primarily Canadian development expense to G of cumulative Canadian development
expense. **(12.2), (12.3), (12.5)** Under an agreement to unitize an oil or gas field in Canada, an amount receivable
from the other party for exploration, development or oil and gas property expense goes to G of the taxpayer's matching
pool, and the amount payable is the payer's own expense of that kind. **(12.4)** An amount receivable for property (not
foreign resource property) or services whose cost was primarily foreign exploration and development expense (a) reduces
those expenses; (b) any excess over the undeducted expenses, less the part the taxpayer designates as relating to
specified foreign exploration and development expense or foreign resource expense of a country, is a 59(3.2)(a) income
amount; (c) the expenses are then nil. **(12.41)** The designated part goes to G of that country's cumulative foreign
resource expense. **(12.42)** A partnership's receivable is its members' at the end of its fiscal period, by share.

**66(13)** An outlay deductible under more than one of 66, 66.1, 66.2 and 66.4 is deducted under one only. **(13.1)** In
a year of less than 51 weeks, the rate-based limits are prorated by days over 365. **(14.2)** A corporation may
designate, by its filing-due date, up to (a) where it deducted under 66.2(2), the lesser of 30% of its prescribed
development expense and 30% of its cumulative development expense less the 66.2(2) deduction, or (b) otherwise, the
lesser of 30% of its prescribed development expense and 30% of its adjusted cumulative development expense **(14.3)**
(its pool if it had not disposed of any resource property in the year); the amount goes to its cumulative offset account
and comes off its pool after the year. **(14.4)** The Minister may permit a late or amended (14.1) or (14.2)
designation, deemed on time if in prescribed form and the penalty is paid; an amended designation replaces the original.
**(14.5)** The penalty is the lesser of 0.0025 × A × B (A the amount designated, or the change in it; B the months or
part-months late) and $100 × B, at most $8,000. **(14.6)** Carved-out income (209(1)) is deductible.

**66(16)** For flow-through share purposes, a partnership is a person with its fiscal period as its year. **(17)** For
the (12.66)(d) look-back, a partnership and a corporation do not deal at arm's length in a calendar year if a (12.61)
expense of the partnership would otherwise be the corporation's in that year and a share of it is, by 66.1(6)(h), the
corporation's or a non-arm's length member's exploration expense; otherwise they do. **(18)** A member's share of a
partnership's resource expense is made or incurred at the end of the fiscal period. **(19), (20)** A corporation cannot
renounce a specified amount (its share of a partnership's expense, or an amount renounced to it) that it could not
renounce if its share were incurred when the partnership incurred it and the renounced expense were incurred when the
corporation first incurred any part. **(21)** A well extracting material from a lithium brine deposit is a mine; wells
feeding the same plant, or the Minister's one project, are one mine.

Original costs, the agreements, the prescribed development expense, designations, relationships and the facts of the
wells are given. Percentages and proration are rounded down. 66(1), (3), (4.1) to (4.3), (5), (10.4), (11.5), (11.6) and
(15.1) are in `ExplorationRules`, (4) in `ForeignExplorationDeduction` and (11.4) in `ResourceControlTiming`; (2) (salt
and potash before May 7, 1974), (11) (control acquired from 1977 to 1981) and (14) (the Income Tax Application Rules)
are spent.
-/

namespace Canteen.ITA.ResourceAdjustments

/-- The pool an amount receivable reduces. -/
inductive Pool where
  | exploration
  | development
  | oilGasProperty
  | foreign
  deriving Repr, DecidableEq

/-- (12.1)-(12.5): an amount receivable. -/
structure Receivable where
  amount : Cents
  /-- The kind of expense the original cost primarily was (or the unitized expense). -/
  primarily : Pool
  /-- The consideration was a share or resource property (Canadian, or foreign for (12.4)). -/
  shareOrResource : Bool := false
  /-- Under a unitization agreement. -/
  unitization : Bool := false
  deriving Repr, DecidableEq

/-- (12.1)-(12.3), (12.5): the pool whose G the amount is added to (none where 66 does not move it there). -/
def Receivable.toPool (r : Receivable) : Option Pool :=
  if r.shareOrResource then none else
  match r.primarily, r.unitization with
  | .oilGasProperty, true => some .oilGasProperty
  | .oilGasProperty, false => none
  | p, _ => some p

/-- (12.2)(b), (12.3)(b), (12.5)(b): the payer's expense from a unitization payment, in the matching kind. -/
def payerExpense (r : Receivable) : Option (Pool × Cents) :=
  if r.unitization && r.primarily != .foreign then some (r.primarily, r.amount) else none

/-- (12.4), (12.41): a foreign recovery. -/
structure ForeignRecovery where
  amount : Cents
  /-- Foreign exploration and development expenses not yet deducted. -/
  undeducted : Cents
  /-- (b)(ii): the part designated to a country's specified or foreign resource expenses. -/
  designated : Cents := 0
  deriving Repr, DecidableEq

/-- (12.4)(b): the 59(3.2)(a) income amount. -/
def ForeignRecovery.income (f : ForeignRecovery) : Cents := f.amount - (f.undeducted + f.designated)

/-- (12.4)(a), (c): the foreign exploration and development expenses left. -/
def ForeignRecovery.remaining (f : ForeignRecovery) : Cents :=
  if f.income > 0 then 0 else f.undeducted - f.amount

/-- (12.41): added to G of the country's cumulative foreign resource expense. -/
def ForeignRecovery.toCountry (f : ForeignRecovery) : Cents := min f.designated f.amount

/-- (12.42): a member's share of a partnership's receivable, in parts per million. -/
def memberShare (amount : Cents) (sharePpm : Nat) : Cents := amount * sharePpm / 1000000

/-- (13.1): a rate-based limit in a short year. -/
def shortYear (limit : Cents) (days : Nat) (weeks51 : Bool) : Cents := if weeks51 then limit else min limit (limit * days / 365)

/-- (14.2), (14.3): the cumulative offset designation room. -/
structure Offset where
  prescribedCde : Cents
  cumulativeCde : Cents
  /-- (14.3): the pool if no resource property had been disposed of in the year. -/
  adjustedCde : Cents
  /-- The 66.2(2) deduction for the year, if one was made. -/
  deducted : Option Cents
  deriving Repr, DecidableEq

def Offset.room (o : Offset) : Cents :=
  match o.deducted with
  | some d => min (o.prescribedCde * 3 / 10) (o.cumulativeCde * 3 / 10 - d)
  | none => min (o.prescribedCde * 3 / 10) (o.adjustedCde * 3 / 10)

/-- (14.2): the amount designated, within the room. -/
def Offset.designate (o : Offset) (claim : Cents) : Cents := min claim o.room

/-- (14.5): the penalty for a late or amended designation, `amount` the amount designated (or the change). -/
def designationPenalty (amount : Cents) (months : Nat) : Cents :=
  min (amount * months / 400) (min 8000_00 (100_00 * months))

/-- (17): whether a partnership and a corporation deal at arm's length for the look-back. -/
def armsLength17 (wouldBeCorporations shareToCorpOrNonArmsMember : Bool) : Bool :=
  !(wouldBeCorporations && shareToCorpOrNonArmsMember)

/-- (18): the day a member's share of a partnership's resource expense is incurred: the end of the fiscal period. -/
def incurredOn (_partnershipIncurred fiscalEnd : Nat) : Nat := fiscalEnd

/-- (19), (20): a specified amount may be renounced only if it could be with the real timing. -/
def mayRenounce (asTimed realTiming : Bool) : Bool := asTimed && realTiming

/-- (21): lithium brine wells grouped into mines: each well's plant (or the Minister's project, if any). -/
def mines (wells : List (String × Option String)) : List String :=
  (wells.map fun (plant, project) => project.getD plant).eraseDups

/-- (12.1): a share or resource property given as consideration moves nothing. -/
theorem share_none (r : Receivable) (h : r.shareOrResource = true) : r.toPool = none := by
  simp [Receivable.toPool, h]

/-- (14.2): the designation never exceeds 30% of the prescribed development expense. -/
theorem designate_le (o : Offset) (c : Cents) : o.designate c ≤ o.prescribedCde * 3 / 10 := by
  unfold Offset.designate Offset.room
  split
  · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _)
  · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _)

/-- (14.5): never more than $8,000. -/
theorem penalty_le (a : Cents) (m : Nat) : designationPenalty a m ≤ 8000_00 :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _)

/-- (13.1): a short year never raises a limit. -/
theorem short_le (l : Cents) (d : Nat) (w : Bool) : shortYear l d w ≤ l := by
  unfold shortYear; split
  · exact Nat.le_refl _
  · exact Nat.min_le_left _ _

/-- (12.4)(c): once there is income, nothing is left. -/
theorem income_clears (f : ForeignRecovery) (h : f.income > 0) : f.remaining = 0 := by
  simp [ForeignRecovery.remaining, h]

def explain (o : Offset) (claim : Cents) : Finding :=
  ⟨o.designate claim > 0,
    [⟨s!"30% of prescribed Canadian development expense: {o.prescribedCde * 3 / 10}.", "ITA 66(14.2)(a)(i), (b)(i)"⟩,
     ⟨s!"Room: {o.room}.", match o.deducted with | some _ => "ITA 66(14.2)(a)(ii)" | none => "ITA 66(14.2)(b)(ii), (14.3)"⟩,
     ⟨s!"Designated to the cumulative offset account: {o.designate claim}.", "ITA 66(14.2)"⟩], []⟩

end Canteen.ITA.ResourceAdjustments
