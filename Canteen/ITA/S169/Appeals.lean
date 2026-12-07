import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S152.Reassessment

/-!
# Extensions of time to object and appeal, and appeals to the Tax Court: 166.1, 166.2, 167, 169(1), (2) to (4)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-166.1-166.2-167-169.txt`):

**166.1(1) to (5)** A taxpayer who missed the time to object (or to request a 245(6) adjustment) may apply to the
Minister, giving reasons, with a copy of the objection. **(6)** If granted, the objection is served on the day the
decision is sent. **(7)** Only if the application is within one year after the deadline, and the taxpayer shows it was
unable to act or intended to object within the time, that granting it is just and equitable, and that it applied as soon
as circumstances permitted. **166.2(1)** After a refusal, or 90 days without a decision, the taxpayer may apply to the
Tax Court, but not more than 90 days after the decision was mailed; **(4), (5)** on the same conditions, the Court may
grant it on terms or deem the objection served on the date of its order.

**169(1)** After objecting, a taxpayer may appeal once the Minister confirms or reassesses, or 90 days pass without a
decision, but not more than 90 days after the confirmation or reassessment is sent. **167(1), (5)** The Court may extend
that time if the application is within a year after it ended and, besides the 166.1(7) conditions, there are reasonable
grounds for the appeal. **169(2)** An appeal from a consequential, court-ordered or late-permitted reassessment is
limited to the matters giving rise to it. **(2.1)** A large corporation may appeal only issues it described in its
objection (up to the relief it specified there) or new issues under 165(1.14). **(2.2)** Waived issues cannot be
appealed. **(3), (4)** To dispose of an appeal, the Minister may reassess at any time with the taxpayer's written
consent.

Dates, the grounds shown and the facts are given.
-/

namespace Canteen.ITA.Appeals

open Canteen Canteen.ITA.Reassessment

/-! ## Extensions, 166.1, 166.2, 167 -/

/-- What the taxpayer shows. -/
structure Grounds where
  /-- Within the time, unable to act or to instruct another, or intended to object (or appeal). -/
  unableOrIntended : Bool := true
  justAndEquitable : Bool := true
  asSoonAsPermitted : Bool := true
  /-- 167(5)(b)(iv): reasonable grounds for the appeal. -/
  reasonableGrounds : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- 166.1(7)(a), 166.2(5)(a), 167(5)(a): the last day to apply: one year after the time ran out. -/
def lastApplicationDay (deadline : Date) : Date := addYears deadline 1

def withinYear (deadline applied : Date) : Bool := !(lastApplicationDay deadline).before applied

/-- 166.1(7), 166.2(5): an objection extension may be granted. -/
def objectionExtension (objectionDue applied : Date) (g : Grounds) : Bool :=
  withinYear objectionDue applied && g.unableOrIntended && g.justAndEquitable && g.asSoonAsPermitted

/-- 166.1(6): the objection is served when the decision granting it is sent. -/
def servedOn (decisionSent : Date) : Date := decisionSent

/-- 166.2(1): the taxpayer may apply to the Court on a day: after a refusal (within 90 days of it), or after 90 days
without a decision. -/
def mayApplyToCourt (applied : Date) (refusal : Option Date) (day : Date) : Bool :=
  match refusal with
  | some r => !day.before r && !(r.addDays 90).before day
  | none => !day.before (applied.addDays 90)

/-- 167(5): the Court may extend the time to appeal. -/
def appealExtension (appealDue applied : Date) (g : Grounds) : Bool :=
  withinYear appealDue applied && g.unableOrIntended && g.justAndEquitable && g.asSoonAsPermitted &&
    g.reasonableGrounds

/-! ## Appeals, 169 -/

/-- 169(1): the last day to appeal once the Minister has decided. -/
def appealDue (decisionSent : Date) : Date := decisionSent.addDays 90

/-- 169(1): the taxpayer may appeal on a day. -/
def mayAppeal (objectionServed : Date) (decision : Option Date) (day : Date) : Bool :=
  match decision with
  | some d => !day.before d && !(appealDue d).before day
  | none => !day.before (objectionServed.addDays 90)

/-- 169(2), (2.2): an issue may be appealed. -/
def issueAppealable (limitedReassessment relatesToMatter waived : Bool) : Bool :=
  !waived && (!limitedReassessment || relatesToMatter)

/-- 169(2.1): a large corporation's relief on an issue: up to what it specified for a described issue, any for a new
issue, otherwise none. -/
def largeRelief (described newIssue : Bool) (specified claimed : Cents) : Cents :=
  if newIssue then claimed else if described then min claimed specified else 0

/-- 169(3): a reassessment to dispose of an appeal, at any time, with written consent. -/
def consentReassessment (writtenConsent : Bool) : Bool := writtenConsent

theorem relief_le (d n : Bool) (s c : Cents) : largeRelief d n s c ≤ c := by
  unfold largeRelief; split
  · exact Nat.le_refl _
  · split
    · exact Nat.min_le_left _ _
    · exact Nat.zero_le _

theorem waived_never (l r : Bool) : issueAppealable l r true = false := by simp [issueAppealable]

theorem no_grounds (d a : Date) (g : Grounds) (h : g.justAndEquitable = false) : objectionExtension d a g = false := by
  simp [objectionExtension, h]

def explain (served : Date) (decision : Option Date) (day : Date) : Finding :=
  ⟨mayAppeal served decision day,
    [⟨if mayAppeal served decision day then "The taxpayer may appeal to the Tax Court."
        else "No appeal may be instituted on that day.", "ITA 169(1)"⟩], []⟩

end Canteen.ITA.Appeals
