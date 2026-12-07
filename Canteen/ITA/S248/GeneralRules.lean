import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# General rules: available for use, partitions, accounting methods, debts, no double counting, limited-recourse gift
# repayments, synthetic equity and the substantive CCPC anti-avoidance rule: 248(19) to (21), (24), (26) to (28), (34),
# (42), (43)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-248-19-21-24-26-28-34-42-43.txt`):

**248(19)** Property becomes available for use when it would under 13(26). **(20)** On a partition of co-owned property,
each co-owner keeps (not disposing of) the proportion of its interest that its value after is of its value before (at
most 100%), disposing of the rest, and acquires only the proportion of its new interest beyond its old value (not for
fungible inventory); undivided interests are valued pro rata. **(21)** If each co-owner's share of value is the same
after as before (subdivisions held by the same co-owners being one property, ignoring minority discounts), its new
interest continues the old. **(24)** Neither equity nor consolidation accounting is used unless required. **(26), (27)**
A liability to repay money borrowed, or to pay (other than interest) for property, services or a deductible amount, is
an obligation issued then with that principal amount; part of an obligation is an obligation with its share of the
principal and issue price. **(28)** Nothing is included, deducted, or credited twice. **(34)** Repaying a limited-recourse
debt that reduced a gift's (or political contribution's) eligible amount is a further gift of the eligible amount it
releases. **(42)** An arrangement tracking more than one type of identical share is separate for each. **(43)** If one
purpose of a transaction or series is to avoid the 123.3 tax on a Canadian-resident non-CCPC's aggregate investment
income, it is a substantive CCPC from the start of the series until it becomes a CCPC, has a loss restriction event or
emigrates.

The values and the facts are given.
-/

namespace Canteen.ITA.GeneralRules

open Canteen

/-! ## Partitions, 248(20), (21) -/

structure CoOwner where
  /-- The fair market value of the co-owner's interest immediately before and after the partition. -/
  before : Cents
  after : Cents
  /-- The cost (adjusted cost base) of the interest before. -/
  cost : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (20)(a), (c): the proportion (basis points) of the old interest kept, and so the cost disposed of. -/
def CoOwner.keptBp (c : CoOwner) : Nat := if c.before = 0 then 10000 else min 10000 (c.after * 10000 / c.before)

def CoOwner.costDisposed (c : CoOwner) : Cents := c.cost * (10000 - c.keptBp) / 10000

/-- (20)(c): the proceeds for the part disposed of (its value). -/
def CoOwner.proceedsDisposed (c : CoOwner) : Cents := c.before * (10000 - c.keptBp) / 10000

/-- (20)(b), (d): the value of the new interest acquired at the partition (beyond the old value). -/
def CoOwner.acquired (c : CoOwner) : Cents := c.after - c.before

/-- (21): the partition is a continuation if each co-owner's share of total value is unchanged (cross-multiplied). -/
def continuation (owners : List CoOwner) : Bool :=
  let tb := (owners.map (·.before)).sum
  let ta := (owners.map (·.after)).sum
  owners.all fun o => o.before * ta == o.after * tb

/-! ## Debts and double counting, 248(26) to (28) -/

/-- (26): a liability arising for borrowing, property or services, or a deductible amount (not interest) is an
obligation with that principal amount. -/
def obligationPrincipal (forBorrowingPropertyServicesOrDeductible interest : Bool) (amount : Cents) : Option Cents :=
  if forBorrowingPropertyServicesOrDeductible && !interest then some amount else none

/-- (27): a part of an obligation: its share of the principal and issue price (fraction in basis points). -/
def partOf (principal issuePrice : Cents) (shareBp : Nat) : Cents × Cents :=
  (principal * shareBp / 10000, issuePrice * shareBp / 10000)

/-- (28): an amount already included or deducted counts only to the extent not already counted. -/
def notTwice (amount alreadyCounted : Cents) : Cents := amount - alreadyCounted

/-! ## Limited-recourse gift repayments, 248(34) -/

/-- (34): the deemed later gift: the eligible amount had all repayments been made before the gift, less the original
eligible amount and earlier deemed gifts. -/
def deemedGift (eligibleWithRepayments originalEligible earlierDeemed : Cents) : Cents :=
  eligibleWithRepayments - (originalEligible + earlierDeemed)

/-! ## Synthetic equity and substantive CCPCs, 248(42), (43) -/

/-- (42): an arrangement tracking several types of identical share is one arrangement per type. -/
def arrangements (typesTracked : Nat) : Nat := typesTracked

inductive Ending where
  | becomesCcpc | lossRestrictionEvent | emigrates | none
  deriving Repr, DecidableEq, Inhabited

/-- (43): deemed a substantive CCPC (from the start of the series) if a purpose is avoiding 123.3 tax, for a resident
non-CCPC not otherwise a substantive CCPC, until an ending event. -/
def deemedSubstantive (resident ccpc substantive avoidancePurpose : Bool) (ending : Ending) : Bool :=
  resident && !ccpc && !substantive && avoidancePurpose && ending == .none

/-- 248(24): the accounting method allowed for the Act's amounts. -/
def methodAllowed (equityOrConsolidation specificallyRequired : Bool) : Bool :=
  !equityOrConsolidation || specificallyRequired

theorem kept_le (c : CoOwner) : c.keptBp ≤ 10000 := by
  unfold CoOwner.keptBp; split
  · exact Nat.le_refl _
  · exact Nat.min_le_left _ _

theorem notTwice_le (a c : Cents) : notTwice a c ≤ a := Nat.sub_le _ _

def explain (owners : List CoOwner) : Finding :=
  ⟨continuation owners,
    [⟨if continuation owners then "The partition continues each co-owner's interest: nothing is disposed of."
        else "The partition is a part disposition and acquisition for each co-owner whose share changed.",
      "ITA 248(20), (21)"⟩], []⟩

end Canteen.ITA.GeneralRules
