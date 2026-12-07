import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding
import Canteen.ITA.S152.Reassessment

/-!
# Collection: the limitation period, garnishment and the super-priority for withholdings: 222, 224

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-222-224.txt`):

**222(1) to (3)** A *tax debt* (any amount payable under the Act) is a debt to the Crown; no *action* to collect it (a
court proceeding, a 129(2), 131(3), 132(2) or 164(2) set-off, a 203 or Part XV step) may begin after the limitation
period ends. **(4)** The period begins 90 days after the last notice of assessment (or 226(1) notice) sent after March
3, 2004 (else on March 4, 2004) and ends 10 years later. **(5)** It restarts for another 10 years, before it would end,
when the taxpayer acknowledges the debt, the Minister begins an action, or the Minister assesses another person for it
under 159(3), 160(2) or 227(10)(a). **(6), (7)** An acknowledgement is a written promise to pay, a written
acknowledgement (even refusing to pay), or a payment (even by a dishonoured cheque), by the taxpayer or its agent or
legal representative. **(8)** The end is pushed back by the days on which collection is stayed under 225.1, security is
held, a taxpayer resident when the period began is non-resident, or bankruptcy, CCAA or farm debt mediation law
restricts collection. **(9), (10)** Transitional (2004).

**224(1)** The Minister may require anyone who owes, or within a year will owe, a tax debtor to pay the Receiver General
instead; **(3)** for interest, rent, remuneration, dividends, annuities and other periodic payments, the stipulated
amount out of each payment until the debt is paid. **(1.1)** Within 90 days, a bank or similar lender that will lend to
or pay for a debtor that gave it security, or a person that will lend to or pay for its employee, supplier or (if a
corporation) a non-arm's length debtor, may be required to pay the Receiver General instead (deemed lent to the debtor).
**(1.2), (1.3)** For withholdings assessed under 227(10.1) (or a similar provincial provision), the money payable to the
debtor or its secured creditor becomes the Crown's property, and is paid in priority to any security interest (subject
to the BIA and CCAA stays). **(1.4)** The Crown is bound. **(2)** The receipt discharges the payer. **(4), (4.1)** A person
who fails to comply owes the amount required (under (1.1), the lesser of that and what it lent or paid). **(5), (6)**
A requirement may be addressed to a trade name or partnership name, and served on an adult employee (or a partner).

Amounts and dates are given. Section 223 (certificates and memorials) is not encoded.
-/

namespace Canteen.ITA.Collections

open Canteen

/-! ## The limitation period, 222(4) to (8) -/

/-- (4)(a): the start: 90 days after the last notice (after March 3, 2004), else March 4, 2004. -/
def start (lastNotice : Option Date) : Date :=
  match lastNotice with
  | some n => n.addDays 90
  | none => ⟨2004, 3, 4⟩

inductive Restart where
  /-- (5)(a), (6): an acknowledgement by the taxpayer (or its agent or legal representative). -/
  | writtenPromise | writtenAcknowledgement | payment (dishonoured : Bool)
  /-- An oral acknowledgement: not one. -/
  | oral
  /-- (5)(b): the Minister begins an action (including a set-off or garnishment). -/
  | action
  /-- (5)(c): a 159(3), 160(2) or 227(10)(a) assessment of another person for the debt. -/
  | derivativeAssessment
  deriving Repr, DecidableEq, Inhabited

def Restart.restarts : Restart → Bool
  | .oral => false
  | _ => true

/-- (4)(b), (5), (8): the end of the period, given the restarting events in order and the suspended days (taken as a
total added to the running period). -/
def periodEnd (begins : Date) (events : List (Date × Restart)) (suspendedDays : Nat := 0) : Date :=
  let finish (b : Date) := (Reassessment.addYears b 10).addDays suspendedDays
  let b := events.foldl (fun b (d, e) => if e.restarts && !(finish b).before d then d else b) begins
  finish b

/-- (3): an action may begin on a day no later than the end. -/
def mayCommence (begins : Date) (events : List (Date × Restart)) (suspendedDays : Nat) (day : Date) : Bool :=
  !(periodEnd begins events suspendedDays).before day

/-! ## Garnishment, 224(1), (1.1), (3) -/

/-- (1): the payer owes, or will owe within one year. -/
def garnishable (payableOn requirement : Date) : Bool := !(Reassessment.addYears requirement 1).before payableOn

inductive Lender where
  /-- (1.1)(a): a bank, credit union or trust company, and whether the debtor gave it security. -/
  | institution (secured : Bool)
  /-- (b): another person lending to or paying for its employee or supplier, or (a corporation) a non-arm's length
  debtor. -/
  | other (employeeOrSupplier nonArmsLengthToCorporation : Bool)
  deriving Repr, DecidableEq, Inhabited

/-- (1.1): the advance within 90 days may be redirected. -/
def advanceGarnishable (l : Lender) (requirement advance : Date) : Bool :=
  !(requirement.addDays 90).before advance && match l with
    | .institution s => s
    | .other e n => e || n

/-- (3): a continuing requirement on periodic payments: the stipulated amount out of each, until the debt is paid. -/
def periodic (debt stipulated : Cents) : List Cents → List Cents
  | [] => []
  | p :: ps =>
    let take := min (min p stipulated) debt
    take :: periodic (debt - take) stipulated ps

/-! ## The super-priority, 224(1.2) -/

/-- (1.2): on a requirement for a 227(10.1) (or similar provincial) withholding debt, the money owed to the debtor or its
secured creditor goes first to the Crown, ahead of the security interest: (to the Crown, to the secured creditor). -/
def superPriority (payable withholdingDebt : Cents) (stayed : Bool) : Cents × Cents :=
  if stayed then (0, payable) else (min payable withholdingDebt, payable - withholdingDebt)

/-! ## Failure to comply, 224(2), (4), (4.1) -/

/-- (4): the amount required; (4.1): for a lender, the lesser of what it lent or paid and the amount required. -/
def failureLiability (lender : Bool) (required advanced : Cents) : Cents :=
  if lender then min advanced required else required

/-- (2): the receipt discharges the payer's debt to the tax debtor to the extent paid. -/
def remainingOwed (owedToDebtor paidToCrown : Cents) : Cents := owedToDebtor - paidToCrown

/-- (5), (6): personal service at the place of business: on an adult employee, or (a partnership) a partner. -/
def validService (adultEmployee partner : Bool) : Bool := adultEmployee || partner

theorem oral_no_restart (b d : Date) (s : Nat) : periodEnd b [(d, .oral)] s = periodEnd b [] s := by
  simp [periodEnd, Restart.restarts]

theorem superPriority_le (p w : Cents) (s : Bool) : (superPriority p w s).1 ≤ p := by
  unfold superPriority; split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

theorem failure_le (l : Bool) (r a : Cents) : failureLiability l r a ≤ r := by
  unfold failureLiability; split
  · exact Nat.min_le_right _ _
  · exact Nat.le_refl _

def explain (begins : Date) (events : List (Date × Restart)) (suspendedDays : Nat) (day : Date) : Finding :=
  ⟨mayCommence begins events suspendedDays day,
    [⟨s!"The limitation period for collection ends {periodEnd begins events suspendedDays}.", "ITA 222(4), (5), (8)"⟩], []⟩

end Canteen.ITA.Collections
