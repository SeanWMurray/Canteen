import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Section 15 and 80.4, the rest: connected persons, pertinent loans, partnerships, the trust and employee ownership trust
# exceptions, income bonds, and the deemed interest benefit: 15(2.1), (2.11), (2.14), (2.31), (2.5), (2.51), (2.7), (3),
# (4), 80.4(1), (1.1), (4), (6) to (8)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-15-2.1-4-80.4-1-8.txt`):

**15(2.1), 80.4(8)** A person or partnership is *connected* with a shareholder if it does not deal at arm's length with,
or is affiliated with, the shareholder, unless it is a foreign affiliate of the corporation or of a non-arm's length
Canadian resident. **15(2.11)** A *pertinent loan or indebtedness* is an amount a non-resident corporation (or its
partnership) owes to a Canadian corporation (the CRIC) or its qualifying Canadian partnership, to which 15(2) would
apply, owing after March 28, 2012, while the CRIC is controlled by the debtor or a non-resident not at arm's length with
it, for which the CRIC (or the partnership's members) and its controlling non-resident jointly elect by the CRIC's
filing-due date. **(2.14)** A *qualifying Canadian partnership* has only the CRIC and Canadian corporations related to it
as members; members of upper-tier partnerships are members of lower ones. **(2.31)** For (2.3), a borrower deals at arm's
length with a lender only if they do and, with partnerships, every member does.

**15(2.5)** 15(2) does not apply to a private corporation's loan to a trust of which it is settlor and sole beneficiary,
solely to buy and sell its (or a related corporation's) shares at value from and to employees other than specified
employees, with bona fide repayment arrangements. **(2.51)** Nor to a qualifying business's loan to the employee ownership
trust controlling it after a qualifying business transfer, solely to facilitate it, with arrangements to repay within 15
years. **(2.7)** A partnership employee is a specified employee if a specified shareholder of corporations entitled in
total to at least 10% of its income or loss.

**15(3), (4)** Interest or a dividend on an income bond or debenture is a dividend unless the Canadian payer may deduct
it, or the non-resident payer could deduct it under its country's tax.

**80.4(1)** A person who receives a loan because of an individual's office or employment, or a personal services
business corporation's services, has a benefit of the prescribed-rate interest on it for the year, plus interest paid by
the employer (or a related person, or the services' recipient), less the interest paid within 30 days after the year
and the employer's payments reimbursed then. **(1.1)** A loan is because of the employment or services if, but for them,
its terms would have differed or it would not have been made. **(4)** On a home purchase or relocation loan, the rate is
at most the prescribed rate when it was received; **(6)** a home loan with a term over five years is deemed received anew
every five years. **(7)** A *home purchase loan* is the part used to acquire (or refinance) a dwelling (or a cooperative
housing share) for the employee, specified shareholder, or a related person; the *specified interest amount* of a deemed
15(2.17) loan is A × B/C.

Relationships, purposes, rates (basis points a year) and amounts are given; interest is on a 365-day year, rounded down.
80.4(5) (housing loans to 1983) is obsolete.
-/

namespace Canteen.ITA.LoanBenefitRules

open Canteen

/-! ## Connected persons, 15(2.1), 80.4(8) -/

def connected (nonArms affiliated foreignAffiliate : Bool) : Bool := (nonArms || affiliated) && !foreignAffiliate

/-! ## Pertinent loans and qualifying Canadian partnerships, 15(2.11), (2.14) -/

/-- (2.14)(a): every member is the CRIC or a Canadian corporation related to it. -/
def qualifyingCanadianPartnership (membersQualify : List Bool) : Bool := !membersQualify.isEmpty && membersQualify.all id

structure PertinentLoan where
  /-- (a): 15(2) would otherwise apply. -/
  wouldApply : Bool := true
  /-- (b): the day it became owing. -/
  owing : Date
  /-- (c): the CRIC is controlled by the debtor or a non-resident not at arm's length with it. -/
  controlledByGroup : Bool := true
  /-- (d): the joint election's filing date and the CRIC's filing-due date. -/
  elected : Option Date := none
  filingDue : Date
  deriving Repr, DecidableEq, Inhabited

def PertinentLoan.qualifies (p : PertinentLoan) : Bool :=
  p.wouldApply && (⟨2012, 3, 28⟩ : Date).before p.owing && p.controlledByGroup &&
    match p.elected with
    | some d => !p.filingDue.before d
    | none => false

/-! ## Arm's length lending, 15(2.31) -/

/-- (2.31)(b): at arm's length only if every relevant pair (the parties, and each partnership member) is. -/
def armsLengthLending (pairs : List Bool) : Bool := pairs.all id

/-! ## Exceptions, 15(2.5), (2.51), (2.7) -/

def employeeShareTrust (privateLender settlorSoleBeneficiary solelyEmployeeShares repaymentArranged : Bool) : Bool :=
  privateLender && settlorSoleBeneficiary && solelyEmployeeShares && repaymentArranged

def employeeOwnershipTrust (qualifyingBusiness eotControls solelyForTransfer : Bool) (repaymentYears : Nat) : Bool :=
  qualifyingBusiness && eotControls && solelyForTransfer && decide (repaymentYears ≤ 15)

/-- (2.7): the corporations of which the employee is a specified shareholder share at least 10% (basis points). -/
def partnershipSpecifiedEmployee (sharesBp : List Nat) : Bool := decide (1000 ≤ sharesBp.sum)

/-! ## Income bonds, 15(3), (4) -/

/-- (3), (4): a payment on an income bond or debenture is a dividend unless deductible to the payer (for a non-resident,
under its country's tax). -/
def incomeBondDividend (payment : Cents) (deductibleToPayer : Bool) : Cents := if deductibleToPayer then 0 else payment

/-! ## The deemed interest benefit, 80.4 -/

/-- (1.1): because of the employment or services. -/
def becauseOfEmployment (termsDifferent wouldNotExist : Bool) : Bool := termsDifferent || wouldNotExist

/-- A period of the year with the loan's principal, its days and the prescribed rate then. -/
structure Period where
  principal : Cents
  days : Nat
  rateBp : Nat
  /-- (4), (6): for a home loan, the prescribed rate when it was received (or last deemed received). -/
  rateAtReceiptBp : Option Nat := none
  deriving Repr, DecidableEq, Inhabited

/-- (4): the rate used. -/
def Period.rate (p : Period) : Nat := match p.rateAtReceiptBp with
  | some r => min p.rateBp r
  | none => p.rateBp

def Period.interest (p : Period) : Cents := p.principal * p.rate * p.days / 3650000

/-- (6): the anniversary (in whole years from receipt) when a home loan is last deemed received anew. -/
def deemedReceivedYear (receivedYears : Nat) (termOver5 : Bool) : Nat :=
  if termOver5 then receivedYears / 5 * 5 else 0

/-- (1): the benefit: (a) + (b) − ((c) + (d)). -/
def benefit (periods : List Period) (paidByEmployer paidWithin30 reimbursed : Cents) : Cents :=
  ((periods.map (·.interest)).sum + paidByEmployer) - (paidWithin30 + reimbursed)

/-- (7) "home purchase loan": the part used for a dwelling for the employee, specified shareholder or a related person. -/
def homePurchasePart (loan usedForDwelling : Cents) (forQualifyingPerson : Bool) : Cents :=
  if forQualifyingPerson then min loan usedForDwelling else 0

/-- (7) "specified interest amount": A × B / C. -/
def specifiedInterest (a b c : Cents) : Cents := if c = 0 then 0 else a * b / c

/-! ## Results -/

theorem fa_not_connected (n a : Bool) : connected n a true = false := by simp [connected]

theorem rate_capped (p : Period) (r : Nat) (h : p.rateAtReceiptBp = some r) : p.rate ≤ r := by
  simp [Period.rate, h, Nat.min_le_right]

theorem benefit_le (ps : List Period) (e w r : Cents) : benefit ps e w r ≤ (ps.map (·.interest)).sum + e := Nat.sub_le _ _

theorem no_election (p : PertinentLoan) (h : p.elected = none) : p.qualifies = false := by
  simp [PertinentLoan.qualifies, h]

def explain (periods : List Period) (paidByEmployer paidWithin30 reimbursed : Cents) : Finding :=
  ⟨decide (0 < benefit periods paidByEmployer paidWithin30 reimbursed),
    [⟨s!"Deemed interest benefit: {formatCents (benefit periods paidByEmployer paidWithin30 reimbursed)}.",
      "ITA 80.4(1)"⟩], []⟩

end Canteen.ITA.LoanBenefitRules
