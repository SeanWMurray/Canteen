import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 127.45, the rest: small nuclear leaseholds, filing, environmental non-compliance, temporary failures,
repaid assistance, unpaid amounts and partnership recapture

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127.45-1.1-3-5.1-20.txt`):

**127.45(1.1)** A leasehold interest in small nuclear energy property: acquiring it acquires the property at the
leasehold's capital cost; ceasing to hold it disposes of the property at fair market value. **(3)** The form must be
filed by the later of December 31, 2026 and a year after the filing-due date (and counts only from filing). **(5.1)**
Property is not clean technology property if, when it becomes available for use, the taxpayer is in substantial
non-compliance with environmental law applying to it. **(5.2)** Abated natural gas heat and power equipment run
unabated only because of a failure of its system beyond the taxpayer's control (including others' property it depends
on, if not foreseeable within five years) is not a non-clean technology use while reasonable efforts are made to fix
it. **(7)** Assistance repaid or no longer expected is the cost of a new property then. **(8)** A member adds its share
of a partnership's credit. **(9)** Cost unpaid 180 days after year-end counts only when paid. **(14), (15)** On a
related transfer 127(34) applies; recapture is reported.

**(16), (17)** If a partnership's property (acquired in the period or the 10 preceding calendar years, whose cost went
into a member's credit) is converted, exported or disposed of, each member adds its share of the lesser of the credit
amount included for the property and the credit percentage of the proceeds (arm's length) or fair market value.
**(18) to (18.3)** The partnership reports; a member may elect to take all of it; the rest is joint and several, limited
for a former member to the credits it received for the property.

Amounts, dates (as day numbers) and the facts are given.
-/

namespace Canteen.ITA.TechnologyRules

/-! ## Leaseholds and filing, (1.1), (3) -/

/-- (1.1)(b), (c): the property's capital cost, and its deemed proceeds once the leasehold ends. -/
def leaseholdCost (leaseholdCapitalCost : Cents) : Cents := leaseholdCapitalCost
def leaseholdProceeds (ended : Bool) (fairMarketValue : Cents) : Cents := if ended then fairMarketValue else 0

/-- (3): the form counts if filed by the later of the 2026 date and a year after the filing-due date. -/
def formTimely (filed filingDue dec2026 : Nat) : Bool := decide (filed ≤ max dec2026 (filingDue + 365))

/-! ## Qualification and use, (5.1), (5.2) -/

/-- (5.1): still clean technology property. -/
def qualifies (otherwise nonCompliant : Bool) : Bool := otherwise && !nonCompliant

/-- (5.2): the property counts as in a non-clean technology use. -/
def nonCleanUse (runUnabated failureBeyondControl reasonableEfforts : Bool) : Bool :=
  runUnabated && !(failureBeyondControl && reasonableEfforts)

/-! ## Cost timing, (7), (9) -/

/-- (9): the capital cost counted this year. -/
def costNow (capitalCost unpaidAfter180 : Cents) : Cents := capitalCost - unpaidAfter180

/-- (7), (9): a later amount is the cost of a new property, unless the original is gone. -/
def laterCost (amount : Cents) (originalGone : Bool) : Cents := if originalGone then 0 else amount

/-! ## Partnerships, (8), (16) to (18.3) -/

def memberShare (amount share total : Cents) : Cents :=
  if total = 0 then 0 else amount * min share total / total

structure PartnershipEvent where
  /-- (17)(a): the credit amount included for the property under (8). -/
  included : Cents
  /-- (16)(b): the credit percentage. -/
  pct : Nat
  armsLength : Bool
  proceeds : Cents
  fairMarketValue : Cents
  /-- (16)(a): acquired in the period or the 10 preceding calendar years. -/
  within10 : Bool := true
  deriving Repr, DecidableEq

/-- (17): the partnership's amount, before members' shares. -/
def PartnershipEvent.amount (e : PartnershipEvent) : Cents :=
  if !e.within10 then 0 else min e.included (e.pct * (if e.armsLength then e.proceeds else e.fairMarketValue) / 100)

theorem amount_le (e : PartnershipEvent) : e.amount ≤ e.included := by
  unfold PartnershipEvent.amount; split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

/-- (18.3): a former member's joint liability. -/
def formerMemberLimit (unpaid creditsReceived : Cents) : Cents := min unpaid creditsReceived

def explain (e : PartnershipEvent) : Finding :=
  ⟨decide (0 < e.amount),
    [⟨s!"Included credit {formatCents e.included}; {e.pct}% of the proceeds or value; amount {formatCents e.amount}.",
      "ITA 127.45(16), (17)"⟩], []⟩

end Canteen.ITA.TechnologyRules
