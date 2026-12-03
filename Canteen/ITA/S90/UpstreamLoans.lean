import Canteen.Core.Answer
import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 90(6) to (15): upstream loans from foreign affiliates

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-90-6-15.txt`):

**90(6)** Unless 15(2) applies, when a foreign affiliate of a Canadian taxpayer (a *creditor affiliate*), or a
partnership of which one is a member (a *creditor partnership*), lends to or becomes a creditor of a *specified debtor*,
the *specified amount* is included in the taxpayer's income. **90(15) "specified amount"** A × (B − C): the loan, times
the taxpayer's surplus entitlement percentage in the creditor (for a partnership, the members' percentages weighted by
their interests' value), less its percentage in the debtor if the debtor is another foreign affiliate (or a partnership
of them, so weighted). **"specified debtor"** the taxpayer; a non-arm's length person other than a controlled foreign
affiliate or a foreign affiliate owned only by Canadians, arm's length non-residents and the like; a partnership with such
a member.

**90(7)** A loan made because of another loan (back-to-back) is deemed made by the initial lender, to the lesser of the
two amounts, and the two loans not made to that extent.

**90(8)** Not for a loan repaid within two years (not as part of a series of loans and repayments); a debt in the
ordinary course of the creditor's business, or a loan in its ordinary money-lending business (at least 90% of whose loans
are owed by arm's length borrowers), with bona fide arrangements for repayment in a reasonable time; certain life
insurance loans; or an upstream deposit owing to an eligible bank affiliate.

**90(9)** A Canadian corporation may deduct, for the year of inclusion, what a dividend of the specified amount, paid at
the time of the loan, could reasonably have been deducted under 113(1)(a) (exempt surplus), 113(1)(a.1) (hybrid surplus,
if no more than [A × (B − 0.5)] + C × 0.5: hybrid underlying tax by the relevant tax factor less a half, plus half the
hybrid surplus), 113(1)(b) (taxable surplus), 113(1)(d) (pre-acquisition surplus, to the shares' adjusted cost base) and
91(5), the last two not if the debtor is a non-arm's length non-resident (or a partnership with one as a member); that
surplus being then unavailable for other loans and dividends while the loan is outstanding. **(12)** The deduction is
added back the next year, **(13)** and none for what has been deducted under (14). **(14)** A deduction of the specified
amount × the portion of the loan repaid in the year (not as part of a series) / the loan.

Percentages are in basis points. The surplus balances, the 113(1)(b) deduction and the facts are given; whether a
repayment is part of a series, and the bona fide repayment arrangements, are often judgment calls. Amounts are rounded
down to the cent.
-/

namespace Canteen.ITA.UpstreamLoans

/-! ## The specified amount, 90(15) -/

/-- A member's surplus entitlement percentage (basis points), weighted by the value of its interest. -/
structure Member where
  entitlementBp : Nat
  interestValue : Cents
  deriving Repr, DecidableEq, Inhabited

/-- The percentage for a partnership: the total of D × E / F (or G × H / I), in basis points. -/
def weighted (members : List Member) (totalValue : Cents) : Nat :=
  (members.map fun m => if totalValue = 0 then 0 else m.entitlementBp * m.interestValue / totalValue).sum

/-- 90(15) "specified amount": A × (B − C). -/
def specifiedAmount (loan : Cents) (creditorBp debtorBp : Nat) : Cents := loan * (creditorBp - debtorBp) / 10000

/-! ## The specified debtor, 90(15) -/

inductive Debtor where
  /-- (a). -/
  | taxpayer
  /-- (b): a non-arm's length person; whether it is a controlled foreign affiliate, or a foreign affiliate every share of
  which is held by the taxpayer, Canadian residents, arm's length non-residents and the like. -/
  | nonArmsLength (controlledForeignAffiliate qualifyingAffiliate : Bool)
  /-- (c): a partnership; whether a member is a specified debtor. -/
  | partnership (specifiedMember : Bool)
  /-- Anyone else (an arm's length person). -/
  | other
  deriving Repr, DecidableEq, Inhabited

def Debtor.specified : Debtor → Bool
  | .taxpayer => true
  | .nonArmsLength cfa qualifying => !cfa && !qualifying
  | .partnership m => m
  | .other => false

/-! ## The exceptions, 90(8) -/

structure Exceptions where
  /-- (a): repaid within two years, not as part of a series of loans and repayments. -/
  repaidWithinTwoYears : Answer := .fact false
  /-- (b): a debt in the ordinary course of the creditor's business, with bona fide repayment arrangements. -/
  ordinaryCourse : Answer := .fact false
  /-- (b): a loan in the ordinary course of a money-lending business with bona fide arrangements, and the lowest share
  (basis points) of its loans owed by arm's length borrowers while the loan is outstanding. -/
  lendingBusiness : Answer := .fact false
  armsLengthLoansBp : Nat := 10000
  /-- (c): a life insurance loan as described; (d): an upstream deposit owing to an eligible bank affiliate. -/
  lifeInsurance : Bool := false
  upstreamDeposit : Bool := false
  deriving Repr, Inhabited

def Exceptions.applies (e : Exceptions) : Bool :=
  e.repaidWithinTwoYears.value || e.ordinaryCourse.value || (e.lendingBusiness.value && decide (9000 ≤ e.armsLengthLoansBp))
    || e.lifeInsurance || e.upstreamDeposit

/-! ## The inclusion, 90(6) -/

structure Loan where
  amount : Cents
  /-- B: the taxpayer's surplus entitlement percentage in the creditor (`weighted` for a creditor partnership). -/
  creditorBp : Nat
  /-- C: in the debtor, if another foreign affiliate (or a partnership of them); nil otherwise. -/
  debtorBp : Nat := 0
  debtor : Debtor
  exceptions : Exceptions := {}
  /-- 15(2) applies to the loan instead. -/
  shareholderLoan : Bool := false
  deriving Repr, Inhabited

def Loan.specifiedAmount (l : Loan) : Cents := UpstreamLoans.specifiedAmount l.amount l.creditorBp l.debtorBp

/-- 90(6): the amount included. -/
def Loan.inclusion (l : Loan) : Cents :=
  if l.shareholderLoan || !l.debtor.specified || l.exceptions.applies then 0 else l.specifiedAmount

def Loan.judgments (l : Loan) : List String :=
  mergeIds l.exceptions.repaidWithinTwoYears.judgments
    (mergeIds l.exceptions.ordinaryCourse.judgments l.exceptions.lendingBusiness.judgments)

/-! ## Back-to-back loans, 90(7) -/

/-- 90(7): the initial lender's loan to the intermediate lender and the intermediate lender's loan to the intended
borrower: the loan deemed made by the initial lender to the borrower, and what is left of each. -/
def backToBack (initial intermediate : Cents) : Cents × Cents × Cents :=
  let deemed := min initial intermediate
  (deemed, initial - deemed, intermediate - deemed)

/-! ## The surplus deduction, 90(9), (12), (13) -/

/-- The creditor's surplus at the lending time (90(11)), in respect of the corporation. -/
structure Surplus where
  exempt : Cents := 0
  hybrid : Cents := 0
  hybridUnderlyingTax : Cents := 0
  /-- The relevant tax factor, in tenths. -/
  rtfTenths : Nat := 0
  /-- What 113(1)(b) would deduct on a dividend from taxable surplus. -/
  taxableDeductible : Cents := 0
  preAcquisition : Cents := 0
  /-- The adjusted cost base of the shares of the affiliate (the 113(1)(d) limit). -/
  shareAcb : Cents := 0
  /-- What 91(5) would deduct. -/
  previouslyTaxed : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 90(9)(a)(i)(B): hybrid surplus counts only if no more than [A × (B − 0.5)] + C × 0.5, C being the hybrid surplus
itself; so half of it may not exceed the underlying tax by the tax factor less a half. -/
def Surplus.hybridCounts (s : Surplus) : Bool :=
  decide (5 * s.hybrid ≤ s.hybridUnderlyingTax * (s.rtfTenths - 5))

/-- 90(9)(a): the surplus that could shelter the specified amount; pre-acquisition surplus and 91(5) not where the debtor
is a non-arm's length non-resident (or a partnership with one as a member). -/
def Surplus.shelter (s : Surplus) (nonResidentNonArmsLength : Bool) : Cents :=
  s.exempt + (if s.hybridCounts then s.hybrid else 0) + s.taxableDeductible +
    (if nonResidentNonArmsLength then 0 else min s.preAcquisition s.shareAcb + s.previouslyTaxed)

/-- 90(9), (13): the deduction for the year: the shelter, up to the specified amount included less what (14) has
deducted. -/
def reserve (included repaidDeducted : Cents) (s : Surplus) (nonResidentNonArmsLength : Bool) : Cents :=
  min (s.shelter nonResidentNonArmsLength) (included - repaidDeducted)

/-! ## Repayment, 90(14) -/

/-- 90(14): A × B / C. -/
def repaymentDeduction (specified repaid loan : Cents) (notSeries : Answer := .fact true) : Cents :=
  if notSeries.value && loan ≠ 0 then specified * repaid / loan else 0

/-! ## Over the years -/

/-- One year with the loan outstanding: the repayment (and whether it is part of a series), and the surplus at the
lending time still available. -/
structure Year where
  repaid : Cents := 0
  notSeries : Answer := .fact true
  deriving Repr, Inhabited

/-- The net income effect of each year, from the year of the loan: the inclusion and the (12) add-back, less the (9)
reserve and the (14) deduction. The (9) reserve is claimed each year in full on the surplus given. -/
def schedule (l : Loan) (s : Surplus) (nrNal : Bool) : List Year → List Int :=
  go l.inclusion 0 0 true
where
  go (included repaidDeducted prevReserve : Cents) (first : Bool) : List Year → List Int
    | [] => []
    | y :: ys =>
      let fourteen := if first then 0 else repaymentDeduction l.specifiedAmount y.repaid l.amount y.notSeries
      let deducted := repaidDeducted + fourteen
      let r := reserve included deducted s nrNal
      ((if first then (included : Int) else 0) + prevReserve - r - fourteen) :: go included deducted r false ys

def explain (l : Loan) : Finding :=
  let c := formatCents
  ⟨l.inclusion > 0, [⟨if l.inclusion > 0 then
      s!"A loan of {c l.amount} to a specified debtor: the specified amount {c l.specifiedAmount} is included."
    else "No inclusion: 15(2) applies, the debtor is not a specified debtor, or a 90(8) exception applies.",
    "ITA 90(6), (8), (15)"⟩], l.judgments⟩

/-! ## Truths -/

/-- The specified amount never exceeds the loan. -/
theorem specified_le (loan : Cents) (b c : Nat) (hb : b ≤ 10000) : specifiedAmount loan b c ≤ loan := by
  unfold specifiedAmount
  exact Nat.div_le_of_le_mul (Nat.le_trans (Nat.mul_le_mul_left _ (Nat.le_trans (Nat.sub_le _ _) hb)) (Nat.le_of_eq (Nat.mul_comm _ _)))

/-- A loan between sister affiliates in which the taxpayer has the same entitlement gives nothing. -/
theorem same_entitlement (loan : Cents) (b : Nat) : specifiedAmount loan b b = 0 := by
  simp [specifiedAmount]

/-- An arm's length debtor never triggers 90(6). -/
theorem arms_length (l : Loan) (h : l.debtor = .other) : l.inclusion = 0 := by
  simp [Loan.inclusion, Debtor.specified, h]

/-- A loan repaid within two years outside a series is never included. -/
theorem two_years (l : Loan) (h : l.exceptions.repaidWithinTwoYears.value = true) : l.inclusion = 0 := by
  simp [Loan.inclusion, Exceptions.applies, h]

/-- 90(9): the reserve never exceeds the amount included. -/
theorem reserve_le (i d : Cents) (s : Surplus) (n : Bool) : reserve i d s n ≤ i :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.sub_le _ _)

private theorem cancel (a b : Nat) : min a b + (a - min a b) = a ∧ min a b + (b - min a b) = b := by omega

/-- 90(7): the deemed loan and the remainders add back to each loan. -/
theorem back_to_back (a b : Cents) :
    (backToBack a b).1 + (backToBack a b).2.1 = a ∧ (backToBack a b).1 + (backToBack a b).2.2 = b := by
  simp only [backToBack]; exact cancel a b

/-- 90(14): repaying the whole loan, outside a series, deducts the whole specified amount. -/
theorem full_repayment (s loan : Cents) (h : loan ≠ 0) : repaymentDeduction s loan loan = s := by
  simp [repaymentDeduction, h, Answer.value, Nat.mul_div_cancel _ (Nat.pos_of_ne_zero h)]

end Canteen.ITA.UpstreamLoans
