import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Amounts withheld: the deemed trust, receivers' liability, refunds, interest and the $500 threshold: 227(1) to (7.1),
# (8.1) to (8.6), (9.1) to (16)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-227-1-7.1-8.1-8.6-9.1-16.txt`):

**227(1)** No action lies for withholding in compliance with the Act. **(2), (3)** An employee who files no TD1 is
withheld from as single without dependants. **(4), (4.1)** Amounts withheld are held in trust for the Crown, apart from
the payer's property and its secured creditors'; if unremitted, property of the payer (and of its secured creditors)
equal in value is deemed the Crown's, and its proceeds go to the Receiver General ahead of all security interests,
despite the Bankruptcy and Insolvency Act; **(4.2), (4.3)** prescribed security interests aside. **(5) to (5.2)** A
trustee, liquidator, receiver, secured creditor or similar specified person with influence over a payer that causes a
payment subject to withholding is treated as the payer and is jointly liable, with recourse against the payer. **(6),
(7)** Part XIII or XII.5 tax paid in excess is refunded on application within two years after the calendar year paid
(applied first to other debts to the Crown); **(6.1)** Part XIII tax on a 15(2) loan is refunded, on repayment not part
of a series, up to the tax on an equal dividend, on application within two years after the year of repayment;
**(6.2), (6.3)** similar refunds for foreign affiliate dumping and hybrid mismatch dividends. **(8.1)** A non-resident is
jointly liable for interest on amounts not withheld from it. **(8.2)** An unwithheld RCA contribution is payable in full.
**(8.3)** Interest on amounts not withheld under 153(1) runs from the 15th of the next month to payment (for a resident
recipient, to April 30 of the next year if earlier). **(8.4)** A payer failing to withhold from a non-resident is liable
for the whole tax, recoverable from it. **(8.5), (8.6)** No 227(8) penalty on deemed dividends under 214(16), 212.3 or
247(12) unless otherwise payable, nor for a qualifying non-resident employer after reasonable inquiry. **(9.1)** The
failure-to-remit penalty on 153(1), CPP and EI amounts due on a date applies only above $500 in total, unless knowing
or grossly negligent. **(9.2) to (9.4)** Interest on late remittances and on 116, 212(19) and 215(4) tax, and liability
for amounts withheld and not remitted. **(9.5)** Each establishment is a separate person for repeated failures. **(10)
to (10.2)** Assessments at any time. **(11) to (16)** The Crown withholds too; agreements not to withhold are void; the
Minister's receipt discharges the debtor; exempt corporations escape Parts IV, IV.1, VI and VI.1; partnerships are
persons.

Amounts, days (as day numbers), rates (percent a year) and the facts are given.
-/

namespace Canteen.ITA.WithholdingTrust

open Canteen

/-! ## The deemed trust, 227(4), (4.1) -/

/-- (4.1): the proceeds of the payer's property (including property subject to security), split between the Crown's
deemed trust and the secured creditors: (to the Receiver General, to secured creditors, left over). -/
def distribute (unremitted proceeds securedClaims : Cents) : Cents × Cents × Cents :=
  let crown := min unremitted proceeds
  let secured := min securedClaims (proceeds - crown)
  (crown, secured, proceeds - crown - secured)

/-! ## Receivers and others, 227(5), (5.1) -/

inductive Role where
  | trustee | liquidator | receiver | interimReceiver | receiverManager | trusteeInBankruptcy | assignee
  | securedCreditor | agentOfSecuredCreditor | executor
  | other
  deriving Repr, DecidableEq, Inhabited

def Role.specified : Role → Bool
  | .other => false
  | _ => true

/-- (5): the specified person is jointly liable for the payer's withholding on a payment it authorized or caused. -/
def jointlyLiable (r : Role) (influence causedPayment : Bool) : Bool := r.specified && influence && causedPayment

/-! ## Refunds, 227(6), (6.1) -/

/-- (6): the refund of Part XIII tax paid over the liability, applied first to other Crown debts, if applied for within
two years after the calendar year paid. -/
def excessRefund (paid liable otherCrownDebts : Cents) (paidYear appliedYear : Nat) : Cents :=
  if appliedYear ≤ paidYear + 2 then (paid - liable) - otherCrownDebts else 0

/-- (6.1): the refund on repaying a 15(2) loan (not part of a series): the lesser of the tax paid on the loan's repaid
part and the tax on an equal dividend, if applied for within two years after the year of repayment. -/
def loanRefund (taxPaid taxOnEqualDividend : Cents) (series : Bool) (repaidYear appliedYear : Nat) : Cents :=
  if !series && appliedYear ≤ repaidYear + 2 then min taxPaid taxOnEqualDividend else 0

/-! ## Failing to withhold, 227(2), (3), (8.3), (8.4), (8.6) -/

/-- (3): the claim amount withheld on without a TD1: the basic amount only. -/
def claimAmount (filed : Bool) (claimed basicOnly : Cents) : Cents := if filed then claimed else basicOnly

/-- (8.3)(a): the days of interest on an amount not withheld under 153(1): from the 15th of the next month to payment,
or for a resident recipient to April 30 of the next year if earlier. -/
def interestDays (residentRecipient : Bool) (fifteenthNextMonth paid april30Next : Nat) : Nat :=
  (if residentRecipient then min paid april30Next else paid) - fifteenthNextMonth

/-- Simple interest at a yearly percentage over days. -/
def interest (amount : Cents) (ratePct days : Nat) : Cents := amount * ratePct * days / 36500

/-- (8.4): the payer's liability for the tax itself: for a non-resident recipient (or one resident only by 250(1)(a)). -/
def taxLiability (nonResidentRecipient : Bool) (shouldHaveWithheld : Cents) : Cents :=
  if nonResidentRecipient then shouldHaveWithheld else 0

/-- (8.6): no 227(8) penalty for a qualifying non-resident employer that, after reasonable inquiry, had no reason to
believe the employee did not qualify. -/
def penaltyApplies (qualifyingNonResidentEmployer reasonableInquiry : Bool) : Bool :=
  !(qualifyingNonResidentEmployer && reasonableInquiry)

/-! ## Failing to remit, 227(9.1), (9.5) -/

/-- (9.1): the amount the late-remittance penalty applies to: the excess over $500 of the amounts due on the date,
unless knowing or grossly negligent. -/
def penaltyBase (dueOnDate : Cents) (knowingOrGross : Bool) : Cents := if knowingOrGross then dueOnDate else dueOnDate - 500_00

/-- (9.5): a failure is a repeat only if the same establishment failed before in the year. -/
def repeatFailure (establishment : Nat) (earlierFailures : List Nat) : Bool := earlierFailures.contains establishment

/-- (12): an agreement not to withhold is void: the withholding is due regardless. -/
def dueDespiteAgreement (required : Cents) (_agreedNotToWithhold : Bool) : Cents := required

theorem crown_first (u p s : Cents) (h : u ≤ p) : (distribute u p s).1 = u := by
  simp [distribute, Nat.min_eq_left h]

private theorem nat_split (u p s : Nat) :
    min u p + min s (p - min u p) + (p - min u p - min s (p - min u p)) = p := by omega

theorem distribute_sums (u p s : Cents) :
    (distribute u p s).1 + (distribute u p s).2.1 + (distribute u p s).2.2 = p := nat_split u p s

private theorem nat_small (d : Nat) (h : d ≤ 50000) : d - 50000 = 0 := by omega

theorem small_remittance (d : Cents) (h : d ≤ 500_00) : penaltyBase d false = 0 := by
  unfold penaltyBase; simp only [Bool.false_eq_true, ite_false]; exact nat_small d h

def explain (unremitted proceeds secured : Cents) : Finding :=
  ⟨decide (0 < (distribute unremitted proceeds secured).1),
    [⟨s!"The Receiver General takes {formatCents (distribute unremitted proceeds secured).1} ahead of secured creditors.",
      "ITA 227(4.1)"⟩], []⟩

end Canteen.ITA.WithholdingTrust
