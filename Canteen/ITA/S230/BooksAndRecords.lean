import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding
import Canteen.ITA.S152.Reassessment

/-!
# Books and records, audits, requirements, foreign-based information and compliance orders: 230(1), (2.1) to (8),
# 231.1(1), (3), 231.2, 231.6, 231.7

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-230-231.1-231.2-231.6-231.7.txt`):

**230(1)** Every person carrying on business, or required to pay or collect amounts, keeps books and records (including
an annual inventory) at its place of business or residence in Canada, or where the Minister designates, sufficient to
determine its taxes and withholdings; **(2.1)** a lawyer's include all accounting records. **(3)** The Minister may
specify the records of a person who kept inadequate ones. **(4)** They are kept for the prescribed period, or else six
years after the end of the last taxation year they relate to; **(4.1), (4.2)** electronic records in readable form unless
exempted; **(5)** for a year whose return was late, six years after it is filed; **(6)** through an objection until the
time to appeal ends, and through an appeal until it and further appeals are disposed of; **(7)** for the period the
Minister demands; **(8)** unless the Minister permits earlier disposal.

**231.1(1)** An authorized person may inspect documents, examine property and processes, enter business premises (a
dwelling only with consent or a warrant), and require assistance and answers, orally (in person or by video) or in
writing. **(3)** A judge may issue a warrant for a dwelling if it is such a place, entry is necessary and entry has been
or will be refused, or else order access. **231.2** The Minister may by notice (served personally, by registered mail,
or electronically to a consenting bank or credit union) require any person to provide information or documents within a
reasonable time, but not about unnamed persons without a Federal Court judge's authorization, given if the group is
ascertainable and the requirement verifies their compliance.

**231.6** The Minister may require a resident, or a non-resident carrying on business in Canada, to provide information
or documents outside Canada, by notice giving at least 90 days, describing them and stating the consequences. Within 90
days the person may apply for review; a judge may confirm, vary or set aside an unreasonable requirement (not
unreasonable merely because a related, uncontrolled non-resident holds them). The review suspends the notice period and
the 152(4) period. If the person does not substantially comply and the notice stands, a court must on the Minister's
motion bar the person from introducing the information or documents in civil proceedings.

**231.7** A judge may order a person to give access, assistance, information or documents required under 231.1 or
231.2 and not given (unless privileged), on an application heard at least five clear days after service; the order may
carry conditions, is enforced by contempt, and is not stayed by appeal unless ordered.

Prescribed retention periods (Regulation 5800) and the dates are given. 230(2) (qualified donees) is not encoded.
-/

namespace Canteen.ITA.BooksAndRecords

open Canteen

def later (a b : Date) : Date := if a.before b then b else a

/-! ## Keeping records, 230(1), (2.1), (3) -/

/-- (1): who must keep books and records. -/
def mustKeep (carriesOnBusiness paysOrCollects : Bool) : Bool := carriesOnBusiness || paysOrCollects

/-- (1): the place: in Canada at the place of business or residence, or where the Minister designates. -/
def placeOk (inCanada designated : Bool) : Bool := inCanada || designated

/-! ## Retention, 230(4) to (8) -/

structure Retention where
  /-- The end of the last taxation year the records relate to. -/
  lastYearEnd : Date
  /-- (4)(a): a prescribed period's end (Regulation 5800), if any. -/
  prescribed : Option Date := none
  /-- (5): the return was late, filed on this day. -/
  lateFiled : Option Date := none
  /-- (6): the end of the time to appeal, or the final disposition of appeals. -/
  disputeEnds : Option Date := none
  /-- (7): a Minister's demand to keep them until this day. -/
  demand : Option Date := none
  deriving Repr, DecidableEq, Inhabited

/-- The day the records may be destroyed (without permission). -/
def Retention.until (r : Retention) : Date :=
  let base := match r.prescribed with
    | some p => p
    | none => Reassessment.addYears r.lastYearEnd 6
  let base := match r.lateFiled with
    | some f => later base (Reassessment.addYears f 6)
    | none => base
  [r.disputeEnds, r.demand].foldl (fun d o => match o with | some x => later d x | none => d) base

/-- (8): disposal on a day is allowed after the period, or earlier with the Minister's written permission. -/
def Retention.mayDispose (r : Retention) (day : Date) (permission : Bool) : Bool := permission || r.until.before day

/-- (4.1), (4.2): electronic records must stay electronically readable unless exempted. -/
def readableRequired (electronic exempted : Bool) : Bool := electronic && !exempted

/-! ## Audits and requirements, 231.1, 231.2 -/

/-- 231.1(1)(c): entering premises; a dwelling-house only with the occupant's consent or a warrant. -/
def mayEnter (businessPlace dwelling consent warrant : Bool) : Bool := businessPlace && (!dwelling || consent || warrant)

/-- 231.1(3): a warrant for a dwelling-house (else an access order). -/
def warrantAvailable (suchPlace necessary refused : Bool) : Bool := suchPlace && necessary && refused

inductive Service where
  | personal | registeredMail | electronicToConsentingBank | other
  deriving Repr, DecidableEq, Inhabited

def Service.valid : Service → Bool
  | .other => false
  | _ => true

/-- 231.2(2), (3): a requirement about unnamed persons needs a judge's authorization, given if the group is
ascertainable and the requirement verifies their compliance. -/
def requirementValid (s : Service) (unnamed authorized : Bool) : Bool := s.valid && (!unnamed || authorized)

def authorizationAvailable (ascertainable verifiesCompliance : Bool) : Bool := ascertainable && verifiesCompliance

/-! ## Foreign-based information, 231.6 -/

/-- (2): who may be required: a resident, or a non-resident carrying on business in Canada. -/
def subject (resident carriesOnBusinessInCanada : Bool) : Bool := resident || carriesOnBusinessInCanada

/-- (3): the notice gives at least 90 days, describes what is sought and states the consequences. -/
def noticeValid (s : Service) (periodDays : Nat) (described consequencesStated : Bool) : Bool :=
  s.valid && decide (90 ≤ periodDays) && described && consequencesStated

/-- (4): the review application is within 90 days of the notice. -/
def reviewTimely (notice applied : Date) : Bool := !(notice.addDays 90).before applied

/-- (5)(c), (6): set aside as unreasonable; not merely because a related non-resident the person does not control
holds the information. -/
inductive Ground where
  /-- (6): the information is held by a related non-resident the person does not control. -/
  | heldByRelatedNonResident
  | other
  deriving Repr, DecidableEq, Inhabited

def unreasonable (grounds : List Ground) : Bool := grounds.any (· == .other)

inductive Outcome where
  | confirmed | varied | setAside
  deriving Repr, DecidableEq, Inhabited

/-- (7): the days of review added to the notice period and the 152(4) period. -/
def reviewDays (applied disposed : Date) : Nat := disposed.toDays - applied.toDays

def extended (deadline : Date) (applied disposed : Date) : Date := deadline.addDays (reviewDays applied disposed)

/-- (8): the court must bar the evidence on the Minister's motion. -/
def evidenceBarred (substantiallyComplied : Bool) (outcome : Option Outcome) (motion : Bool) : Bool :=
  !substantiallyComplied && outcome != some .setAside && motion

/-! ## Compliance orders, 231.7 -/

/-- (1): an order if the person was required and did not comply, and the information is not privileged. -/
def complianceOrder (required complied privileged : Bool) : Bool := required && !complied && !privileged

/-- (2): heard no earlier than the end of five clear days after service. -/
def hearingTimely (served hearing : Date) : Bool := decide (served.toDays + 6 ≤ hearing.toDays)

/-- (5): an appeal stays the order only if a judge of the appeal court so orders. -/
def stayed (appealed stayOrdered : Bool) : Bool := appealed && stayOrdered

theorem dispose_with_permission (r : Retention) (d : Date) : r.mayDispose d true = true := by
  simp [Retention.mayDispose]

theorem no_order_if_privileged (r c : Bool) : complianceOrder r c true = false := by
  simp [complianceOrder]

theorem related_nonresident_reasonable : unreasonable [.heldByRelatedNonResident] = false := by decide

theorem setAside_not_barred (s m : Bool) : evidenceBarred s (some .setAside) m = false := by
  simp [evidenceBarred]

def explain (r : Retention) : Finding :=
  ⟨true, [⟨s!"The records must be kept until {r.until}.", "ITA 230(4) to (7)"⟩], []⟩

end Canteen.ITA.BooksAndRecords
