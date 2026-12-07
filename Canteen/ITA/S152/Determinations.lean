import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding
import Canteen.ITA.S152.Reassessment

/-!
# Assessments and determinations: losses, GAAR amounts and partnerships: 152(1), (1.1) to (3), (3.4), (3.5), (4.4),
# (7) to (10)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-152-1-3-4.4-7-10.txt`):

**152(1), (2)** The Minister examines the return, assesses tax, interest and penalties, determines dividend and capital
gains refunds and credits deemed paid, and sends a notice. **(3)** Liability does not depend on an assessment. **(1.1),
(1.2)(b)** A non-capital, net capital, restricted farm, farm or limited partnership loss differing from the one reported
is determined only at the taxpayer's request; **(1.3)** a determination binds both sides for every year. **(1.11),
(1.12)** On a 245(2) GAAR consequence the Minister determines (on a 245(8) request must determine) amounts relevant now
or later, but not amounts relevant only to years already ended. **(1.4)** A partnership's income, loss and other matters
may be determined within 3 years after the later of the information return's due date and its filing; **(1.5), (1.6)**
notice goes to the partnership and members (a missed member does not invalidate it); **(1.7)** it binds the members, who
may be reassessed within one year after objection and appeal rights end; **(1.8)** if the partnership or membership is
found not to exist, the Minister has a year from then for related assessments; **(1.9)** a designated or authorized
member may waive the period. **(3.4), (3.5)** 125.7 subsidies and clean electricity credits are determined. **(4.4)** A
*balance* is income, taxable income, loss, tax, refund, or amount deemed paid or overpaid. **(7)** The Minister is not
bound by the return. **(8)** An assessment is valid despite errors. **(9)** After the normal reassessment period, the
Minister may advance an alternative basis for the amount assessed unless evidence the taxpayer can no longer adduce
would be needed and the court will not allow it. **(10)** For federal-provincial agreements, tax secured or (for late
information) uncollected is not yet assessed.

The partnership information return due date follows Regulation 229(5): March 31 after the calendar year for individual
members, five months after the fiscal period for corporate members, and the earlier otherwise. 152(1.01), (3.2), (3.3)
(disability and child benefit determinations) are not encoded.
-/

namespace Canteen.ITA.Determinations

open Canteen

/-! ## Loss and GAAR determinations, 152(1.1) to (1.3), (1.11), (1.12) -/

inductive Loss where
  | nonCapital | netCapital | restrictedFarm | farm | limitedPartnership
  deriving Repr, DecidableEq, Inhabited

/-- (1.1), (1.2)(b): a loss is determined (originally) only on request, where it differs from the one reported. -/
def lossDetermined (requested : Bool) (reported ascertained : Cents) : Bool := requested && reported != ascertained

/-- (1.11): on a 245(8) request the Minister must determine; otherwise may. -/
def gaarDetermination (request245_8 : Bool) : Bool := request245_8

/-- (1.12): a GAAR amount may be determined only if relevant to a year not yet ended. -/
def gaarAmountDeterminable (relevantYearEnds : List Date) (now : Date) : Bool :=
  relevantYearEnds.any fun ye => !ye.before now

/-! ## Partnership determinations, 152(1.4) to (1.9) -/

inductive Members where
  | individuals | corporations | mixed
  deriving Repr, DecidableEq, Inhabited

/-- Regulation 229(5): the partnership information return's due date. -/
def returnDue (m : Members) (fiscalPeriodEnd : Date) : Date :=
  let march : Date := ⟨fiscalPeriodEnd.year + 1, 3, 31⟩
  let five := Reassessment.addMonths fiscalPeriodEnd 5
  match m with
  | .individuals => march
  | .corporations => five
  | .mixed => if march.before five then march else five

/-- (1.4): within 3 years after the later of the due date and the filing (and any waiver period, (1.9)). -/
def determinationDeadline (m : Members) (fiscalPeriodEnd filed : Date) : Date :=
  let due := returnDue m fiscalPeriodEnd
  Reassessment.addYears (if due.before filed then filed else due) 3

/-- (1.9): a waiver by one member binds the partnership if designated or authorized. -/
def waiverValid (designated authorized : Bool) : Bool := designated || authorized

/-- (1.7)(b): members are reassessed to give effect to the determination within one year after rights expire. -/
def memberDeadline (rightsExpired : Date) : Date := Reassessment.addYears rightsExpired 1

/-- (1.8): after a finding that the partnership or membership did not exist, one year for related assessments. -/
def nonExistenceDeadline (concluded : Date) (related : Bool) : Option Date :=
  if related then some (Reassessment.addYears concluded 1) else none

/-- (1.6): a member's missed notice does not invalidate the determination. -/
def determinationValid (sentToPartnership : Bool) (_membersMissed : Nat) : Bool := sentToPartnership

/-! ## Assessments, 152(3), (7) to (10) -/

/-- (3), (7): the tax payable is the tax the Act imposes, whatever was assessed or reported. -/
def liability (taxImposed _assessed _reported : Cents) : Cents := taxImposed

/-- (9): an alternative basis after the normal reassessment period, unless evidence is lost and not allowed in, and
not for more than the amount assessed. -/
def alternativeBasis (lostEvidence courtAllows : Bool) (assessed supported : Cents) : Option Cents :=
  if lostEvidence && !courtAllows then none else some (min assessed supported)

/-- (10): tax is not yet assessed for federal-provincial agreements while security is held, or (late information)
until collected. -/
def assessedForAgreements (securityHeld lateInformationUncollected : Bool) : Bool :=
  !securityHeld && !lateInformationUncollected

theorem request_needed (r a : Cents) : lossDetermined false r a = false := by simp [lossDetermined]

theorem liability_fixed (t a r : Cents) : liability t a r = t := rfl

theorem alt_le (l c : Bool) (a s x : Cents) (h : alternativeBasis l c a s = some x) : x ≤ a := by
  unfold alternativeBasis at h; split at h
  · contradiction
  · cases h; exact Nat.min_le_left _ _

def explain (m : Members) (fpe filed : Date) : Finding :=
  ⟨true,
    [⟨s!"The partnership may be determined until {determinationDeadline m fpe filed}.", "ITA 152(1.4)"⟩], []⟩

end Canteen.ITA.Determinations
