import Canteen.Core.Money
import Canteen.ITA.S152.Reassessment

/-!
# Objections and the restrictions on collection while disputed, with the large-corporation rules: 165, 225.1

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-165-225.1.txt`):

**165(1)** A notice of objection is due 90 days after the notice of assessment (an individual or graduated rate estate:
the later of that and a year after the filing-due date). **(1.1)** To an assessment under listed provisions (carrybacks,
consequential and court-ordered reassessments and the like), within 90 days and only as to the matters giving rise to
it. **(1.11)** A *large corporation* must describe each issue, the relief sought (as a change in a balance) and its facts
and reasons; **(1.12)** missing relief or facts may be supplied within 60 days after a written request. **(1.13)** It may
object to the resulting reassessment only on issues so described, and only up to the relief sought; **(1.14)** except
issues new in that reassessment. **(1.15)** A partnership determination is objected to only by the designated or
authorized member. **(1.2)** No objection to 118.1(11), 152(4.2), 169(3) or 220(3.1) assessments, or waived issues.
**(3), (5), (7)** The Minister reconsiders without the 152(4) limits, and a later reassessment may be appealed directly.

**225.1(1), (1.1)** The Minister may not take collection action until the *collection-commencement day*: 90 days after the
notice (a year for charity revocation tax and 188.1 penalties). **(2), (3), (4)** Nor, for the amount in controversy,
until 90 days after the objection is decided, while an appeal or reference is pending. **(5)** Unless the taxpayer agreed
to await a lead case that has been decided. **(6)** Not for withholdings, 116 tax, Part VIII and 281 amounts, and
penalties and interest on them. **(7)** A large corporation (and tax shelter gifts) may have half the assessment collected
within the 90 days and, after, all but half the amount in controversy. **(8)** A *large corporation* has (with related
corporations) more than $10 million of taxable capital employed in Canada.

Dates, amounts and the facts are given.
-/

namespace Canteen.ITA.Objections

open Canteen Canteen.ITA.Reassessment

/-! ## The objection, 165 -/

/-- (1): the last day to object. -/
def objectionDue (individual : Bool) (filingDue notice : Date) : Date :=
  let n := notice.addDays 90
  if individual then (let y := addYears filingDue 1; if n.toDays < y.toDays then y else n) else n

/-- (1.2): an assessment under 118.1(11), 152(4.2), 169(3) or 220(3.1) cannot be objected to. -/
def objectable (underListedProvision : Bool) : Bool := !underListedProvision

structure Issue where
  described : Bool := true
  /-- The relief sought (a change in a balance), if specified, and facts and reasons. -/
  relief : Option Cents
  factsAndReasons : Bool := true
  /-- (1.12): days after the Minister's request the missing information was supplied. -/
  suppliedAfter : Option Nat := none
  waived : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (1.11), (1.12): the issue complies. -/
def Issue.complies (i : Issue) : Bool :=
  i.described && !i.waived &&
    ((i.relief.isSome && i.factsAndReasons) || (i.suppliedAfter.map (decide <| · ≤ 60)).getD false)

/-- (1.13), (1.14): the relief a large corporation may still seek on an issue when objecting to the reassessment. -/
def furtherRelief (largeCorporation : Bool) (i : Issue) (newInReassessment : Bool) (sought : Cents) : Cents :=
  if !largeCorporation || newInReassessment then sought
  else if i.complies then min sought (i.relief.getD sought) else 0

/-- (1.15): who may object to a partnership determination. -/
def partnershipObjector (designated authorized : Bool) : Bool := designated || authorized

/-! ## Collection, 225.1 -/

/-- (8): a large corporation (not exempt under 181.1(3)). -/
def largeCorporation (exempt : Bool) (ownCapital : Cents) (relatedCapital : List Cents) : Bool :=
  !exempt && decide (1000000000 < ownCapital + relatedCapital.sum)

inductive Amount where
  /-- (6): withholdings, 116 tax, Part VIII and 281 amounts, and their penalties and interest. -/
  | excluded
  /-- (1.1)(a), (b): charity revocation tax and 188.1 penalties. -/
  | charity
  | ordinary
  deriving Repr, DecidableEq, Inhabited

/-- (1.1): the collection-commencement day. -/
def commencement (a : Amount) (notice : Date) : Date :=
  match a with
  | .charity => addYears notice 1
  | _ => notice.addDays 90

inductive Dispute where
  | none
  /-- (2): an objection, and the day the confirmation or variation was sent (if decided). -/
  | objection (decided : Option Date)
  /-- (3), (4): an appeal or reference, and the day of the decision or discontinuance (if any). -/
  | appeal (decided : Option Date)
  /-- (5): awaiting a lead case, and whether its decision has been notified. -/
  | leadCase (notified : Bool)
  deriving Repr, DecidableEq, Inhabited

/-- (1) to (5): ordinary collection action on the day. -/
def mayCollect (a : Amount) (notice day : Date) (d : Dispute) : Bool :=
  match a with
  | .excluded => true
  | _ =>
    decide ((commencement a notice).toDays < day.toDays) && match d with
      | .none => true
      | .objection none => false
      | .objection (some c) => decide ((c.addDays 90).toDays < day.toDays)
      | .appeal none => false
      | .appeal (some c) => decide (c.toDays ≤ day.toDays)
      | .leadCase n => n

/-- (7): the amount a large corporation may have collected by then, whatever the dispute (before (1) to (4) allow
more): half the assessment within 90 days, then all but half the amount in controversy. -/
def largeCollectible (assessed inControversy : Cents) (notice day : Date) : Cents :=
  if day.toDays ≤ (notice.addDays 90).toDays then assessed / 2 else assessed - inControversy / 2

theorem excluded_always (n d : Date) (x : Dispute) : mayCollect .excluded n d x = true := rfl

theorem small_not_large (e : Bool) (c : Cents) (h : c ≤ 1000000000) : largeCorporation e c [] = false := by
  simp [largeCorporation, Nat.not_lt.mpr h]

theorem pending_objection (a : Amount) (n d : Date) (h : a ≠ .excluded) : mayCollect a n d (.objection none) = false := by
  cases a with
  | excluded => exact absurd rfl h
  | charity => simp [mayCollect]
  | ordinary => simp [mayCollect]

theorem further_le (i : Issue) (s : Cents) : furtherRelief true i false s ≤ s := by
  unfold furtherRelief
  simp only [Bool.not_true, Bool.false_or, Bool.false_eq_true, ite_false]
  split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

def explain (large : Bool) (assessed inControversy : Cents) (notice day : Date) : Finding :=
  ⟨large,
    [⟨if large then s!"As a large corporation, up to {formatCents (largeCollectible assessed inControversy notice day)} may be collected despite the dispute."
      else "Collection waits for the collection-commencement day and the dispute.", "ITA 225.1(7), (8)"⟩], []⟩

end Canteen.ITA.Objections
