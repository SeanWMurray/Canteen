import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Reassessment periods: the normal period, the extended periods, waivers, carrybacks and consequential reassessments:
# 152(3.1) to (6.3)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-152-3.1-6.3.txt`):

**152(3.1)** The *normal reassessment period* ends four years (mutual fund trusts and corporations other than CCPCs) or
three years (everyone else) after the earlier of the original notice of assessment and the original nil notification.
**(4)** After it, the Minister may reassess only if: (a) there was a misrepresentation from neglect, carelessness or wilful
default, or fraud, or a waiver was filed within the period; (b) within three more years, for carrybacks under (6) or
(6.1), consequences of another taxpayer's reassessment, transactions with non-arm's length non-residents or foreign
affiliates, a non-resident's allocations to its Canadian business, foreign tax paid or refunded, reduced flow-through
renunciations or critical mineral expenditures, 118.1(15), (16), sections 94 to 94.2, or undisclosed GAAR transactions;
(b.1) within three years after a late tax shelter return is filed; (b.2) within three more years if a T1135 was not filed
and foreign income was unreported; (b.3) an unreported disposition of real property (of a corporation or partnership,
capital property), at any time unless and until three years after an amending form; (b.4) within six more years if a
carried-back loss was reduced by a reassessment on a non-arm's length non-resident transaction; (b.5) to (b.8) within
four (or three) years after a late reportable or notifiable transaction, uncertain tax treatment or 18.2 return; (b.9)
three more years for 84.1(2.31) and ten for (2.32) transfers; (b.91) to (b.95) the investment tax credit returns, four
(three) years after filing, and 36 more months for employee ownership trust and other 110.61, 110.62 dispositions; (c),
(c.1) a waiver within the three more years; (d) within a year after a provincial reallocation. **(4.01)** Only to the
extent related to the ground. **(4.1)** A waiver ends six months after its revocation. **(4.3)** A changed balance allows
consequential reassessment of later years until the later of their normal periods and a year after appeals end.
**(4.31)** Part IV on a dividend that gave a dividend refund: one more year. **(5)** No new income after the period except
on those grounds. **(6), (6.1), (6.3)** Carrybacks claimed by an amending form filed by the later year's filing-due date
oblige the Minister to reassess.

Dates are given; 152(4.2) (individuals' refunds) is not encoded, and the (b.91) to (b.95) matters are
`lateDisclosure` or `threeMore`.
-/

namespace Canteen.ITA.Reassessment

open Canteen

/-- The same day `n` years later (February 29 becoming February 28). -/
def addYears (d : Date) (n : Nat) : Date :=
  if d.month = 2 && d.day = 29 && !Date.isLeapYear (d.year + n) then ⟨d.year + n, 2, 28⟩ else ⟨d.year + n, d.month, d.day⟩

/-- The same day `n` months later (clamped to the month's last day). -/
def addMonths (d : Date) (n : Nat) : Date :=
  let m0 := d.month - 1 + n
  let y := d.year + m0 / 12
  let m := m0 % 12 + 1
  ⟨y, m, min d.day (Date.daysInMonth y m)⟩

/-! ## The normal reassessment period, 152(3.1) -/

/-- (3.1)(a): a mutual fund trust or a corporation other than a CCPC at the year's end. -/
def fourYear (mutualFundTrust corporation ccpc : Bool) : Bool := mutualFundTrust || (corporation && !ccpc)

/-- (3.1): the end of the normal reassessment period. -/
def normalEnd (four : Bool) (originalNotice : Date) : Date := addYears originalNotice (if four then 4 else 3)

/-! ## The grounds, 152(4) -/

inductive Ground where
  /-- (a)(i). -/
  | misrepresentation
  /-- (a)(ii), (c), (c.1): a waiver, filed in time, and the day a revocation was filed (if any). -/
  | waiver (revokedOn : Option Date)
  /-- (b)(i) to (viii), (b.2): three years after the normal period. -/
  | threeMore
  /-- (b.4): a carried-back loss reduced on a non-arm's length non-resident transaction. -/
  | sixMore
  /-- (b.9)(ii): an 84.1(2.32) transfer. -/
  | tenMore
  /-- (b.1): a late tax shelter return, filed on the day given. -/
  | lateShelterReturn (filed : Date)
  /-- (b.3): an unreported real property disposition, and the day an amending form was filed. -/
  | unreportedRealProperty (amended : Option Date)
  /-- (b.5) to (b.8), (b.91) to (b.93), (b.95): a late return, filed on the day given (four years for (3.1)(a) taxpayers,
  three otherwise). -/
  | lateDisclosure (filed : Date)
  /-- (d): a provincial reallocation: the day the Minister was advised, and the day of the provincial notice. -/
  | provincial (advised notice : Date)
  deriving Repr, DecidableEq, Inhabited

/-- (4): the last day for reassessing on the ground (none if unlimited). -/
def Ground.deadline (four : Bool) (normal : Date) : Ground → Option Date
  | .misrepresentation => none
  | .waiver none => none
  | .waiver (some r) => some (addMonths r 6)
  | .threeMore => some (addYears normal 3)
  | .sixMore => some (addYears normal 6)
  | .tenMore => some (addYears normal 10)
  | .lateShelterReturn f => some (addYears f 3)
  | .unreportedRealProperty none => none
  | .unreportedRealProperty (some a) => some (addYears a 3)
  | .lateDisclosure f => some (addYears f (if four then 4 else 3))
  | .provincial a n =>
    let later := if a.toDays < (n.addDays 90).toDays then n.addDays 90 else a
    some (addYears later 1)

/-- (4), (4.01): a reassessment on the day given is allowed: within the normal period, or, for a matter related to a
ground, by its deadline. -/
def allowed (four : Bool) (originalNotice day : Date) (ground : Option Ground) (relatedToGround : Bool) : Bool :=
  let normal := normalEnd four originalNotice
  if day.toDays ≤ normal.toDays then true
  else match ground with
    | some g => relatedToGround && match g.deadline four normal with
      | none => true
      | some d => decide (day.toDays < d.toDays)
    | none => false

/-! ## Consequential and carryback reassessments, 152(4.3), (4.31), (6) -/

/-- (4.3): the last day to reassess a later year for a changed balance. -/
def consequentialDeadline (laterYearNormalEnd appealsEnd : Date) : Date :=
  let a := addYears appealsEnd 1
  if laterYearNormalEnd.toDays < a.toDays then a else laterYearNormalEnd

/-- (4.31): Part IV on a dividend that gave the payer a dividend refund: one year after the normal period. -/
def partIVDeadline (normal : Date) : Date := addYears normal 1

/-- (6), (6.1), (6.3): the Minister must reassess for a carryback claimed by an amending form filed by the later year's
filing-due date. -/
def carrybackRequired (formFiled laterYearDue : Date) : Bool := decide (formFiled.toDays ≤ laterYearDue.toDays)

theorem within_normal (f : Bool) (o d : Date) (g : Option Ground) (r : Bool)
    (h : d.toDays ≤ (normalEnd f o).toDays) : allowed f o d g r = true := by
  simp [allowed, h]

theorem unrelated_barred (f : Bool) (o d : Date) (g : Option Ground)
    (h : (normalEnd f o).toDays < d.toDays) : allowed f o d g false = false := by
  have : ¬ d.toDays ≤ (normalEnd f o).toDays := Nat.not_le.mpr h
  simp only [allowed, this, ite_false]
  cases g <;> rfl

theorem fraud_unlimited (f : Bool) (n : Date) : Ground.misrepresentation.deadline f n = none := rfl

def explain (four : Bool) (originalNotice day : Date) (g : Option Ground) : Finding :=
  ⟨allowed four originalNotice day g true,
    [⟨if allowed four originalNotice day g true then "The Minister may reassess the year on that day."
      else s!"The year is statute-barred: the normal reassessment period ended {normalEnd four originalNotice}.",
      "ITA 152(3.1), (4)"⟩], []⟩

end Canteen.ITA.Reassessment
