import Canteen.ITA.S127_491.CleanElectricity

/-!
# Section 127.491, the rest: nuclear leaseholds, filing, capital cost, partnerships and trusts, compliance reports,
related-party transfers, environmental non-compliance and temporary ineligible use

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127.491-4-36.txt`):

**127.491(4)** A leasehold interest in nuclear energy property: acquiring it acquires the property at the leasehold's
capital cost; ceasing to hold it disposes of the property at fair market value. **(5)** Amounts payable are tax or
payments in lieu. **(6)** A form filed after the filing-due date but within a year of it (or by December 31, 2026)
still counts, from filing. **(7)** Property is acquired when available for use. **(8)** Natural gas evaluations.

**(9)** Capital cost excludes amounts already credited under this or another clean economy credit, section 21 interest,
a natural gas system part of which got the CCUS credit, preliminary work, and property part of which got the CCUS or
clean hydrogen credit; and is reduced by assistance received or expected (except from the qualifying corporations in
(g) and (h), the Canada Infrastructure Bank and the like). **(10)** The credit is deducted for 12(1)(t), 13(7.1), UCC,
53(2) and the other credits. **(11)** Assistance repaid or no longer expected is the cost of a new property then.
**(12)** A member adds its share of a partnership's credit. **(13)** Assistance to a qualifying trust or its corporate
beneficiary for property whose credit a partnership allocated to the trust is the partnership's. **(14)** Cost unpaid
180 days after year-end counts only when paid.

**(19), (21)** A natural gas system's compliance report is due within 180 days of each of its first 20 operating
years; a failure costs 4% a year, per day, of the credits deducted, up to their total. **(22), (23)** No recapture on a
disposition to a related qualifying entity for which it would be clean electricity property but for having been used
(127(34) applies). **(24), (25)** Recapture is reported. **(26) to (30)** A partnership's recapture is computed as a
corporation's; members add their shares (or a corporate member elects to take it all); the rest is joint and several,
limited for a former member to the credits it received. **(32)** Property is not clean electricity property if, when it
becomes available for use, the entity is in substantial non-compliance with environmental law applying to it.
**(33)** Abated natural gas, hydrogen or ammonia generation run unabated only because of a failure of its system beyond
the entity's control (including others' property it depends on, if the failure could not have been anticipated within
five years of start-up) is not an ineligible use while the entity makes all reasonable efforts to fix it. **(34)** A
major project in bona fide phases may be treated as separate projects.

Amounts, dates (as day numbers) and the facts are given.
-/

namespace Canteen.ITA.ElectricityRules

/-! ## Leaseholds, filing and acquisition, (4), (6), (7) -/

structure Leasehold where
  leaseholdCost : Cents
  acquiredAt : Nat
  /-- When it ceased to hold the leasehold, if it has. -/
  ceasedAt : Option Nat := none
  fairMarketValue : Cents := 0
  deriving Repr, DecidableEq

/-- (4)(b): the capital cost of the property. -/
def Leasehold.capitalCost (l : Leasehold) : Cents := l.leaseholdCost

/-- (4)(c): the proceeds of the deemed disposition, when the leasehold ends. -/
def Leasehold.proceeds (l : Leasehold) : Option Cents := l.ceasedAt.map fun _ => l.fairMarketValue

/-- (6): the form counts if filed within a year of the filing-due date or by the 2026 date. -/
def formTimely (filed filingDue dec2026 : Nat) : Bool := decide (filed ≤ max dec2026 (filingDue + 365))

/-- (7): acquired when available for use. -/
def acquiredAt (acquired available : Nat) : Nat := max acquired available

/-! ## Capital cost, (9), (11), (13), (14) -/

structure Cost where
  cost : Cents
  /-- (9)(a)(i) to (iii), (v): already credited, section 21 interest, preliminary work. -/
  excluded : Cents := 0
  /-- (9)(a)(iv), (vi): a CCUS or clean hydrogen credit on part of the property or system. -/
  otherCredit : Bool := false
  /-- (9)(c): assistance, other than from the (g) and (h) qualifying corporations; (13) includes the trust's. -/
  assistance : Cents := 0
  /-- (14): unpaid 180 days after year-end. -/
  unpaid : Cents := 0
  /-- (32): substantial environmental non-compliance when it became available for use. -/
  nonCompliant : Bool := false
  deriving Repr, DecidableEq

def Cost.net (c : Cost) : Cents :=
  if c.otherCredit || c.nonCompliant then 0 else c.cost - c.excluded - c.assistance - c.unpaid

private theorem sub3_le (a b c d : Nat) : a - b - c - d ≤ a := by omega

theorem net_le (c : Cost) : c.net ≤ c.cost := by
  unfold Cost.net; split
  · exact Nat.zero_le _
  · exact sub3_le _ _ _ _

/-- (11), (14): a later amount is the cost of a new property, unless the original has been disposed of, converted or
exported. -/
def laterCost (amount : Cents) (originalGone : Bool) : Cents := if originalGone then 0 else amount

/-- (12): a member's share of a partnership's credit. -/
def memberShare (partnershipCredit share total : Cents) : Cents :=
  if total = 0 then 0 else partnershipCredit * min share total / total

/-! ## Compliance reports, (19), (21) -/

/-- (21): the penalty for a report `days` late, on credits deducted `a`: 4% a year, up to the credits. -/
def reportPenalty (a : Cents) (days : Nat) : Cents := min a (4 * a * days / 36500)

theorem penalty_le (a : Cents) (d : Nat) : reportPenalty a d ≤ a := Nat.min_le_left _ _

/-- (19): reports are due for the first 20 operating years. -/
def reportDue (operatingYear : Nat) : Bool := decide (1 ≤ operatingYear ∧ operatingYear ≤ 20)

/-! ## Recapture with the related-party and temporary-use rules, (22), (33) -/

structure Event where
  credit : Cents
  priorRecovery : Cents := 0
  capitalCost : Cents
  /-- C before the cap: proceeds or fair market value. -/
  value : Cents
  /-- (22): to a related qualifying entity for which it would be clean electricity property but for prior use. -/
  relatedTransfer : Bool := false
  /-- (33): unabated operation only because of a system failure beyond control, with reasonable efforts to fix it. -/
  temporaryFailure : Bool := false
  deriving Repr, DecidableEq

def Event.recapture (e : Event) : Cents :=
  if e.relatedTransfer || e.temporaryFailure then 0
  else CleanElectricity.recapture e.credit e.priorRecovery (min e.value e.capitalCost) e.capitalCost

theorem related_none (e : Event) (h : e.relatedTransfer = true) : e.recapture = 0 := by
  simp [Event.recapture, h]

/-- (30): a former member's joint liability is limited to the credits it received through the partnership. -/
def formerMemberLimit (unpaid creditsReceived : Cents) : Cents := min unpaid creditsReceived

def explain (e : Event) : Finding :=
  ⟨decide (0 < e.recapture),
    [⟨s!"Related transfer: {e.relatedTransfer}; temporary failure: {e.temporaryFailure}.", "ITA 127.491(22), (33)"⟩,
     ⟨s!"Recapture: {formatCents e.recapture}.", "ITA 127.491(17)"⟩], []⟩

end Canteen.ITA.ElectricityRules
