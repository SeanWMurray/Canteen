import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# RPPs: registration, interim status, amendments, administrators and revocation (147.1(2) to (6), (11) to (17))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-147.1-registration.txt`):

**147.1(2)** The Minister registers a pension plan only if the administrator applies in prescribed manner, it meets the
prescribed conditions, and any required pension standards registration has been applied for; a plan submitted after
1991 is registered from the later of January 1 of the application year and the day the plan began (before 1992, from
the day the Minister specifies). **(3)** Pending a final determination, the plan is deemed registered (except for 60(j)
and (j.2), 147.3 and 147.4) from the latest of January 1 of the application year, the plan's start and January 1, 1989;
if refused, it is treated as never registered, with relief for information returns and remittances. **(4)** An
amendment is accepted only on application, if the amended plan and the amendment meet prescribed conditions. **(5)**
The Minister may impose reasonable conditions. **(6)** Each plan has an administrator, a majority of whom are resident
in Canada unless the Minister permits otherwise. **(11)** For non-compliance, maladministration, a revocable plan,
breach of conditions, (6) or (7), (10) payments, unfiled returns or reports, or refused pension standards
registration, the Minister may give a notice of intent to revoke from a date no earlier than the failure; **(12)** and,
30 days after mailing it (or at any time after the administrator's own application), a notice of revocation from a date
no earlier than that in the notice or application; **(13)** revocation takes effect from that date unless the Federal
Court of Appeal orders otherwise. **(14)** On notice, specified multi-employer plans are tested together. **(15)** The
plan "as registered" includes accepted amendments, pending amendments the Minister is expected to accept, and terms
imposed by pension standards law. **(16)** Each member of an administering body bears the administrator's obligations.
**(17)** The Minister may consult the Superintendent of Financial Institutions.

Dates are written as numbers YYYYMMDD (so they compare in order); day counts are days; the conditions are given.
-/

namespace Canteen.ITA.RppRegistration

open Canteen

/-- January 1 of a year, as YYYYMMDD. -/
def jan1 (year : Nat) : Nat := year * 10000 + 101

/-- (2)(c): the day registration takes effect for a plan submitted after 1991. -/
def effectiveFrom (applicationYear planStart : Nat) : Nat := max (jan1 applicationYear) planStart

/-- (2)(a): whether the plan can be registered. -/
def registrable (appliedInManner meetsConditions pensionStandardsRequired pensionStandardsApplied : Bool) : Bool :=
  appliedInManner && meetsConditions && (!pensionStandardsRequired || pensionStandardsApplied)

/-- (3)(a): when interim registration starts. -/
def interimFrom (applicationYear planStart : Nat) : Nat := max (max (jan1 applicationYear) planStart) 19890101

/-- (3): whether the plan is treated as registered on a day, given the final determination (if made) and whether it
was a refusal. -/
def treatedRegistered (applicationYear planStart day : Nat) (determination : Option (Nat × Bool)) : Bool :=
  match determination with
  | none => decide (interimFrom applicationYear planStart ≤ day)
  | some (_, true) => false
  | some (d, false) => decide (interimFrom applicationYear planStart ≤ day) && decide (day ≤ d)

/-- (4): whether an amendment can be accepted. -/
def amendmentAcceptable (applied planMeets amendmentMeets : Bool) : Bool := applied && planMeets && amendmentMeets

/-- (6): a majority of the administering body is resident in Canada, unless the Minister permits otherwise. -/
def administratorOk (members residents : Nat) (permitted : Bool) : Bool :=
  permitted || decide (members < 2 * residents)

/-- (11): the grounds for a notice of intent. -/
inductive Ground where
  | nonCompliance | maladministration | revocablePlan | conditionBreached | administratorRule | improperPayment
  | adminReturnUnfiled | employerReturnUnfiled | pensionStandardsRefused
  deriving Repr, DecidableEq

/-- (11), (12): whether a proposed revocation date is allowed. -/
def revocationDateOk (failureDate intentDate revocationDate : Nat) : Bool :=
  decide (failureDate ≤ intentDate) && decide (intentDate ≤ revocationDate)

/-- (12): the earliest day (in days) the notice of revocation may be given. -/
def earliestRevocationNotice (mailingDay : Nat) (administratorApplied : Bool) : Nat :=
  if administratorApplied then mailingDay else mailingDay + 30

/-- (13): whether registration ends. -/
def revoked (noticeGiven courtOrdersOtherwise : Bool) : Bool := noticeGiven && !courtOrdersOtherwise

/-- (15): whether an amendment is part of the plan as registered. -/
def asRegistered (accepted pendingAndExpected : Bool) : Bool := accepted || pendingAndExpected

def explain (applicationYear planStart : Nat) : Finding :=
  ⟨decide (effectiveFrom applicationYear planStart = planStart),
    [⟨s!"Application in {applicationYear}; the plan began on {planStart}.", "ITA 147.1(2)(c)"⟩,
     ⟨s!"Registration takes effect on {effectiveFrom applicationYear planStart}.", "ITA 147.1(2)(c)"⟩],
    ["the application year and the plan's start"]⟩

/-! ## Truths -/

/-- Registration never takes effect before January 1 of the application year. -/
theorem not_before_year (y s : Nat) : jan1 y ≤ effectiveFrom y s := Nat.le_max_left _ _

/-- A refused plan is never treated as registered. -/
theorem refused_never (y s day d : Nat) : treatedRegistered y s day (some (d, true)) = false := rfl

/-- Without the administrator's application, revocation waits at least 30 days. -/
theorem thirty_days (m : Nat) : m + 30 ≤ earliestRevocationNotice m false := Nat.le_refl _

/-- A court order prevents revocation. -/
theorem court_stops (n : Bool) : revoked n true = false := by cases n <;> rfl

/-- `explain` concludes the plan's start governs exactly when it does. -/
theorem explain_sound (y s : Nat) : (explain y s).conclusion = decide (effectiveFrom y s = s) := rfl

end Canteen.ITA.RppRegistration
