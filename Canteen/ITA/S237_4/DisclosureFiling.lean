import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Mandatory disclosure: who files, when, exclusions and voluntary filing; GAAR assessments of others: 237.3(3), (4),
# (7), (8.2), (12) to (14), (16), (17), 237.4(2) to (11), (15) to (18), 237.5(2) to (4), (7) to (9), 245(5.3) to (8)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-237.3-237.4-237.5-rest-245-5.3-8.txt`):

**237.4(2)** *Substantially similar* includes a transaction or series expected to give the same or similar types of
tax consequences that is factually similar or based on the same or a similar strategy, read broadly in favour of
disclosure; **(3)** the Minister designates. **(4)** A notifiable transaction is reported by (a) each person expecting
a tax benefit from it or its series, (b) one entering into it for that person, (c) each advisor or promoter, and (d)
each non-arm's length person entitled to a fee. **(5)** An employer's or partnership's (c) or (d) return counts for its
employees or partners. **(6)** (a) and (b) persons who exercised a reasonably prudent person's care in deciding whether
it was notifiable are excused; **(7)** (c) and (d) persons only file if they knew or should have known it was. **(8)**,
**237.3(4)** Clerical or secretarial services alone do not oblige. **(9)** (a) and (b) persons file within 90 days of
the earliest of becoming contractually obliged, entering into it, and (for an (a) person) its entry by a (b) person;
(c) and (d) persons by the earliest such day for any (a) or (b) person. **(10)**, **237.3(3)** One return reporting
each transaction of a series satisfies them all. **237.3(14), (16)** A transaction including a tax shelter or a
flow-through share already reported is not reportable unless acquired or issued mainly to avoid the section. **(17)**,
**237.4(18)** Privileged information need not be disclosed. **237.3(12)**, **237.4(16)**, **237.5(7)** Filing is no
admission. **237.3(12.1), (12.2)** A taxpayer not obliged may file voluntarily by its filing-due date for the year, or
up to a year late (the 3-year extended reassessment period becoming 1 year), and is then deemed to have filed for
245(5.1). **237.5(2), (3)** A reporting corporation files each reportable uncertain tax treatment by its filing-due
date. **237.3(7), (8.2), 237.4(11), (15), 237.5(4), (9)** Penalty assessments are not time-barred; carrying values are
determined under 181(3)(a), (b). **237.3(13), 237.4(17), 237.5(8)** Audit powers apply before a return is filed.

**245(5.3)** Assessment provisions apply to the GAAR penalty. **(6)** When a person is assessed under 245(2), any other
person may within 180 days ask the Minister to assess it applying 245(2) to the same transaction; **(7)** GAAR
consequences arise only by assessment or determination; **(8)** the Minister must so assess, despite the normal
reassessment period, but only as the assessment relates to the transaction.

Roles, knowledge, care, dates (as day numbers) and amounts are given.
-/

namespace Canteen.ITA.DisclosureFiling

open Canteen

/-! ## Who files, 237.4(4) to (8), 237.3(4) -/

inductive Role where
  /-- (4)(a): expecting a tax benefit. -/
  | beneficiary
  /-- (4)(b): entered into it for a beneficiary. -/
  | enteredFor
  /-- (4)(c). -/
  | advisorOrPromoter
  /-- (4)(d): not at arm's length with an advisor or promoter, and entitled to a fee. -/
  | feeRelated
  /-- Clerical or secretarial services only. -/
  | clerical
  deriving Repr, DecidableEq, Inhabited

structure Person where
  role : Role
  /-- (6): exercised a reasonably prudent person's care in deciding whether it was notifiable. -/
  prudent : Bool := false
  /-- (7): knew or should reasonably have known it was notifiable. -/
  knew : Bool := true
  /-- (5): an employee or partner of an employer or partnership that filed its (c) or (d) return. -/
  coveredByEmployerOrPartnership : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (4) to (8): whether the person must still file. -/
def Person.mustFile (p : Person) : Bool :=
  match p.role with
  | .beneficiary | .enteredFor => !p.prudent
  | .advisorOrPromoter | .feeRelated => p.knew && !p.coveredByEmployerOrPartnership
  | .clerical => false

/-! ## When, 237.4(9) -/

/-- For an (a) or (b) person: the days it became contractually obliged, it entered into the transaction, and (for a
beneficiary) a (b) person entered into it for it. -/
structure Dates where
  obliged : Option Nat := none
  entered : Option Nat := none
  enteredForIt : Option Nat := none
  deriving Repr, DecidableEq, Inhabited

def earliest : List (Option Nat) → Option Nat
  | [] => none
  | none :: rest => earliest rest
  | some d :: rest => match earliest rest with
    | some e => some (min d e)
    | none => some d

def Dates.first (d : Dates) : Option Nat := earliest [d.obliged, d.entered, d.enteredForIt]

/-- (9)(a): the deadline for an (a) or (b) person. -/
def deadlineAB (d : Dates) : Option Nat := d.first.map (· + 90)

/-- (9)(b): the deadline for a (c) or (d) person: the earliest (a) or (b) deadline. -/
def deadlineCD (parties : List Dates) : Option Nat := earliest (parties.map deadlineAB)

/-! ## What is reportable, 237.3(14), (16), 237.4(2) -/

/-- 237.4(2): substantially similar. -/
def substantiallySimilar (sameTypeOfConsequences factuallySimilar sameStrategy : Bool) : Bool :=
  sameTypeOfConsequences && (factuallySimilar || sameStrategy)

/-- 237.3(14), (16): a transaction with hallmarks remains reportable unless its series includes a reported tax shelter
or flow-through share not acquired or issued mainly to avoid the section. -/
def stillReportable (hallmarks reportedShelterOrFts mainlyToAvoid : Bool) : Bool :=
  hallmarks && (!reportedShelterOrFts || mainlyToAvoid)

/-- 237.3(3), 237.4(10): one return covers the transactions of a series it reports. -/
def covered (reported : List Nat) (transaction : Nat) : Bool := reported.contains transaction

/-! ## Voluntary filing, 237.3(12.1), (12.2) -/

/-- The result of a voluntary return: (deemed filed in time for 245(5.1), the "3 years" of 152(4)(b) as read for the
transaction under 152(4)(b)(viii) and (4.01)(b)(xi)). A return more than a year late is not a 12.1 return. -/
def voluntary (filed filingDue : Nat) : Bool × Nat :=
  if filed ≤ filingDue then (true, 3)
  else if filed ≤ filingDue + 365 then (true, 1)
  else (false, 3)

/-! ## Uncertain tax treatments, 237.5(2), (3) -/

/-- 237.5(2), (3): the returns due by the filing-due date: one for each reportable uncertain tax treatment. -/
def uncertainReturns (reportingCorporation : Bool) (treatments : Nat) : Nat := if reportingCorporation then treatments else 0

/-! ## Assessments of others under GAAR, 245(6) to (8) -/

/-- 245(6): a third party's request is valid within 180 days of the notice to another person. -/
def requestValid (assessedPerson : Bool) (noticeDay requestDay : Nat) : Bool :=
  !assessedPerson && decide (noticeDay ≤ requestDay) && decide (requestDay ≤ noticeDay + 180)

/-- 245(8): the adjustments the Minister may make on a valid request: those relating to the transaction, whatever the
normal reassessment period. -/
def permittedAdjustments (valid : Bool) (adjustments : List (Bool × Cents)) : Cents :=
  if valid then ((adjustments.filter (·.1)).map (·.2)).sum else 0

theorem clerical_never (p : Person) (h : p.role = .clerical) : p.mustFile = false := by
  simp [Person.mustFile, h]

theorem earliest_le (d : Nat) (rest : List (Option Nat)) (e : Nat) (h : earliest (some d :: rest) = some e) : e ≤ d := by
  simp only [earliest] at h
  split at h <;> (injection h with h; omega)

theorem deadlineCD_none : deadlineCD [] = none := rfl

def explain (p : Person) (d : Dates) : Finding :=
  ⟨p.mustFile,
    [⟨if p.mustFile then
        match deadlineAB d with
        | some x => s!"Must report the notifiable transaction by day {x}."
        | none => "Must report the notifiable transaction."
      else "Need not report the notifiable transaction.", "ITA 237.4(4), (9)"⟩], []⟩

end Canteen.ITA.DisclosureFiling
