import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding
import Canteen.ITA.S152.Reassessment

/-!
# Refunds: overpayments, repayments pending objection, set-off, refund interest and carrybacks: 164(1) to (1.7), (2),
# (2.01), (3) to (5.1), (7)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-164.txt`):

**164(7)** A corporation's *overpayment* is what it paid on account of Parts I, I.3, VI and VI.1 for the year less what
is payable. **164(1)** If the return was filed within 3 years after the year-end, the Minister (a) may refund, before
assessing, a qualifying corporation's refundable investment tax credit and a qualified or eligible production
corporation's (or journalism organization's) deemed credits, and after assessing any overpayment, and (b) must refund on
written application within the 152(4) period (without (a)). **(1.1) to (1.31)** Once an objection has gone 120 days
unanswered, or an appeal is taken, the Minister must on application (absent a 225.2 jeopardy order or a judge's order
on 45 days' application and 6 clear days' notice) repay amounts paid and security beyond the amount not in controversy
plus, for a large corporation (or a tax-shelter gift), half the amount in controversy; **(1.7)** not for 116 security.
**(1.4)** Provincial refunds are the Minister's liability. **(1.5)** After assessing, the Minister may refund an
individual's overpayment within 10 years, or one from a 152(4.2), 220(3.1) or (3.4) assessment, or (within 2 years of
the other assessment) one relating to a 227(10), (10.1) withholding assessment of another. **(1.51) to (1.53)**
Instalments that will exceed the tax and cause undue hardship may be refunded, and are then treated as never paid.
**(1.6), (1.61)** A 125.7 wage or rent subsidy overpayment may be refunded at any time, to a partnership too. **(2)** A
refund may be set off against federal or provincial debts; **(2.01)** nothing is refunded, repaid or set off while a
known return under the Act, the ETA, the ATSC Act, the Excise Act, 2001, the UHTA, the SLITA or the GMTA is
outstanding. **(3)** Refund interest runs at the prescribed rate from the latest of: for a corporation, 120 days after
the year-end and (if the return was late) 30 days after filing; the day the overpayment arose; and, for a repayment of
an amount in controversy, the day the overpayment would have arisen. **(3.1), (4)** Interest paid on an overpayment or
repayment later found too large is payable back from then, with interest. **(3.2)** Interest on 152(4.2) or 220(3.1),
(3.4) refunds starts 30 days after the request. **(4.1)** After a court decision, the Minister must reassess and refund.
**(5), (5.1)** An overpayment from carrying back a later year's loss, credit, option or similar item is deemed to arise
30 days after the latest of the start of the later year, the filing of its return, the filing of an amended return and
a written request.

The prescribed rate, the amounts and dates, and what is in controversy are given. 164(1.8), (2.1) to (2.3), (6) and
(6.1) (individuals and estates) are not encoded.
-/

namespace Canteen.ITA.Refunds

open Canteen

def later (a b : Date) : Date := if a.before b then b else a

def latestOf (d : Date) (ds : List Date) : Date := ds.foldl later d

/-! ## Overpayments, 164(7) -/

/-- (7)(b): payments on account of Parts I, I.3, VI and VI.1, less the amounts payable. -/
def overpayment (paid payable : Cents) : Cents := paid - payable

/-! ## Refunds, 164(1), (1.5) -/

/-- (1): the return was filed within 3 years after the year-end. -/
def refundable (yearEnd filed : Date) : Bool := !(Reassessment.addYears yearEnd 3).before filed

/-- (1)(a)(i), (ii): the most refundable before assessment: the refundable investment tax credit and the deemed film,
production and journalism credits. -/
def beforeAssessment (claimed refundableItc deemedCredits : Cents) : Cents := min claimed (refundableItc + deemedCredits)

/-- (1)(b): the Minister must refund on application made within the 152(4) period (read without (a)). -/
def mustRefund (yearEnd filed applied normalEnd : Date) : Bool := refundable yearEnd filed && !normalEnd.before applied

inductive Late where
  /-- (1.5)(a): an individual (or graduated rate estate) filing within 10 calendar years. -/
  | individual (yearEnd filed : Date)
  /-- (b): from a 152(4.2), 220(3.1) or (3.4) assessment. -/
  | reliefAssessment
  /-- (c): relating to a 227(10) or (10.1) assessment of another, the return filed within 2 years of it. -/
  | withholding (otherAssessment filed : Date)
  deriving Repr, DecidableEq, Inhabited

/-- (1.5): a refund may be made though the return was late. -/
def Late.allowed : Late → Bool
  | .individual ye f => !(Date.mk (ye.year + 10) 12 31).before f
  | .reliefAssessment => true
  | .withholding o f => !(Reassessment.addYears o 2).before f

/-! ## Repayment pending objection or appeal, 164(1.1) to (1.31), (1.7) -/

structure Pending where
  /-- (a): days since the objection was served without a decision, or (b) an appeal to the Tax Court. -/
  objectionDays : Nat := 0
  appealed : Bool := false
  applied : Bool := true
  /-- A 225.2 jeopardy order, a 164(1.2) order or section 116 security. -/
  jeopardy : Bool := false
  section116 : Bool := false
  /-- Paid and security, the amount assessed and the part of it in controversy. -/
  paid : Cents
  security : Cents := 0
  assessed : Cents
  inControversy : Cents
  /-- A large corporation (225.1(8)), or a tax-shelter gift. -/
  largeOrShelter : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Pending.eligible (p : Pending) : Bool :=
  (decide (120 < p.objectionDays) || p.appealed) && p.applied && !p.jeopardy && !p.section116

/-- (c) over (d): the repayment (or security surrendered). -/
def Pending.repayment (p : Pending) : Cents :=
  if p.eligible then
    min (p.paid + p.security) p.assessed -
      ((p.assessed - p.inControversy) + (if p.largeOrShelter then p.inControversy / 2 else 0))
  else 0

/-- (1.2), (1.3): the Minister's application within 45 days of the request, on 6 clear days' notice. -/
def jeopardyApplicationTimely (request application hearing : Date) : Bool :=
  !(request.addDays 45).before application && decide (application.toDays + 7 ≤ hearing.toDays)

/-! ## Excess instalments, 164(1.51) to (1.53) -/

/-- (1.51), (1.52): the most refundable: instalments over the tax that will be payable, on undue hardship. -/
def excessInstalments (instalments expectedTax : Cents) (hardship : Bool) : Cents :=
  if hardship then instalments - expectedTax else 0

/-- (1.53): the instalments counted for interest and penalties after the refund. -/
def instalmentsCounted (instalments refunded : Cents) : Cents := instalments - refunded

/-! ## Set-off, 164(2), (2.01) -/

/-- (2): the refund paid out, and the part applied to other federal or provincial debts. -/
def setOff (refund otherDebts : Cents) : Cents × Cents := (refund - otherDebts, min refund otherDebts)

/-- (2.01): nothing moves while a known return is outstanding. -/
def mayRefund (outstandingReturns : Nat) : Bool := outstandingReturns == 0

/-! ## Refund interest, 164(3), (3.2), (5), (5.1) -/

structure InterestFacts where
  corporation : Bool := true
  yearEnd : Date
  /-- For an individual, the balance-due day. -/
  balanceDue : Date := ⟨1, 1, 1⟩
  filed : Date
  filingDue : Date
  /-- (d): when the overpayment arose; (e): for a repayment in controversy, when it would have. -/
  arose : Date
  deriving Repr, DecidableEq, Inhabited

/-- (3)(a) to (e): the day interest starts. -/
def InterestFacts.start (f : InterestFacts) : Date :=
  if f.corporation then
    latestOf (f.yearEnd.addDays 120) [if f.filingDue.before f.filed then f.filed.addDays 30 else f.yearEnd, f.arose]
  else latestOf (f.balanceDue.addDays 30) [f.filed.addDays 30, f.arose]

/-- (3.2): for 152(4.2) and 220(3.1), (3.4) refunds, 30 days after the request. -/
def reliefStart (request : Date) : Date := request.addDays 30

/-- (5): a carryback's overpayment arises 30 days after the latest of the start of the later year, its return's filing,
an amended return or form, and the written request. -/
def carrybackArose (laterYearStart laterReturnFiled : Date) (amended request : Option Date) : Date :=
  (latestOf laterYearStart ([laterReturnFiled] ++ amended.toList ++ request.toList)).addDays 30

/-- The days of interest from the start to the refund (or application). -/
def interestDays (start refunded : Date) : Nat := refunded.toDays - start.toDays

/-- Simple interest at a rate in basis points a year (the prescribed rate, compounded daily in practice under 248(11),
is given as a single factor here). -/
def interest (amount rateBp days : Nat) : Cents := amount * rateBp * days / (10000 * 365)

/-! ## Interest clawed back, 164(3.1), (4) -/

/-- (3.1), (4): interest paid on more than the actual overpayment (or a repayment later found payable) becomes payable
from when it was paid. -/
def interestExcess (paid onActual : Cents) : Cents := paid - onActual

private theorem sub_min (r d : Nat) : r - d + min r d = r := by omega

theorem repayment_le_assessed (p : Pending) : p.repayment ≤ p.assessed := by
  unfold Pending.repayment; split
  · exact Nat.le_trans (Nat.sub_le _ _) (Nat.min_le_right _ _)
  · exact Nat.zero_le _

theorem setOff_total (r d : Cents) : (setOff r d).1 + (setOff r d).2 = r := by
  simp only [setOff]; exact sub_min r d

theorem no_refund_outstanding (n : Nat) (h : 0 < n) : mayRefund n = false := by
  simp [mayRefund]; omega

def explain (p : Pending) : Finding :=
  ⟨p.eligible,
    [⟨if p.eligible then s!"The Minister must repay {formatCents p.repayment} pending the dispute."
        else "No repayment is required pending the dispute.", "ITA 164(1.1)"⟩], []⟩

end Canteen.ITA.Refunds
