import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Employer arrangements, tax and interest under the Act, lending assets, political contributions and the hybrid
# mismatch reversal: 18(1)(n), (o.1) to (o.3), (s), (t); 20(1)(r), (s), (u), (nn), (oo), (pp), (yy); 12(1)(n.1) to
# (n.3), (z.3)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-18-1-20-1-12-1-employer-arrangements.txt`):

**18(1)** No deduction is made for (n) a political contribution; (o.1) an outlay or expense under a salary deferral
arrangement for another person (other than one primarily for non-resident employees' services outside Canada), except
as 20(1)(oo) and (pp) permit; (o.2) contributions to a retirement compensation arrangement, except as 20(1)(r) permits;
(o.3) contributions to an employee life and health trust, except as 20(1)(s) permits; (s) a loss, depreciation or
reduction in value of a loan or lending asset made or acquired in an insurance or money-lending business and not
disposed of in the year, except as Part I expressly permits; (t) an amount paid or payable under this Act (other than
Part XII.2 or Part XII.6 tax), or as interest under Part IX of the Excise Tax Act, the Air Travellers Security Charge
Act, the Underused Housing Tax Act, the Select Luxury Items Tax Act or the Global Minimum Tax Act.

**20(1)** A taxpayer deducts (r) its contributions to a retirement compensation arrangement for an employee's or former
employee's services, unless part of a series of payments and refunds; (s) employer contributions to an employee life and
health trust as 144.1(4) to (7) permit; (u) patronage payments as section 135 permits; (nn) Part XII.6 tax paid in, or
payable for, the year; (oo) a deferred amount under a salary deferral arrangement for another person included in that
person's income under 6(1)(a) for its year ending in the taxpayer's year, for services to the taxpayer; (pp) the same for
amounts included under 6(1)(i) (other than an arrangement primarily for non-resident employees' services outside
Canada); and (yy) where 18.4(4) denied a deduction for a payment under a hybrid mismatch arrangement, and foreign
ordinary income in respect of it is shown for a foreign year ending within 12 months after the year end, the lesser of
the denial not yet reversed and that income.

**12(1)** A taxpayer includes (n.1) what it receives out of an employee benefit plan to which it contributed as an
employer (other than 12(1)(m) amounts), less the excess of its contributions and earlier (n.1) inclusions over its
deductions for its contributions and its earlier receipts; (n.2) where it deducted deferred amounts under 20(1)(oo),
what the other person may deduct under 8(1)(o) for a year ending in the taxpayer's year; (n.3) what it receives in the
course of a business out of a retirement compensation arrangement to which it (or a business predecessor, or a person
not at arm's length) contributed a 20(1)(r) deductible amount; and (z.3) amounts required by 80(13) or (17) (see
`DebtForgiveness`).

Kinds of outlay, amounts, years and the arrangements' terms are given.
-/

namespace Canteen.ITA.EmployerArrangements

open Canteen

/-! ## What 18(1) denies -/

inductive Outlay where
  | ordinary
  | politicalContribution
  /-- Under a salary deferral arrangement for another person; `nonResidentAbroad`: primarily for non-resident
  employees' services outside Canada. -/
  | salaryDeferral (nonResidentAbroad : Bool)
  | rcaContribution
  | ehltContribution
  /-- A write-down of an unsold loan or lending asset of an insurance or money-lending business. -/
  | lendingAssetWritedown
  /-- Tax, interest or penalties under this Act; `partXII2or6`: Part XII.2 or XII.6 tax. -/
  | underThisAct (partXII2or6 : Bool)
  /-- Interest under the Excise Tax Act Part IX, the Air Travellers Security Charge Act, the Underused Housing Tax Act,
  the Select Luxury Items Tax Act or the Global Minimum Tax Act. -/
  | otherActInterest
  deriving Repr, DecidableEq, Inhabited

/-- The 18(1) paragraph denying the outlay, if one does (the 20(1) deductions are then the only route). -/
def denial : Outlay → Option String
  | .politicalContribution => some "ITA 18(1)(n)"
  | .salaryDeferral false => some "ITA 18(1)(o.1)"
  | .rcaContribution => some "ITA 18(1)(o.2)"
  | .ehltContribution => some "ITA 18(1)(o.3)"
  | .lendingAssetWritedown => some "ITA 18(1)(s)"
  | .underThisAct false => some "ITA 18(1)(t)"
  | .otherActInterest => some "ITA 18(1)(t)"
  | _ => none

/-! ## Employer deductions, 20(1)(r), (oo), (pp), (nn) -/

/-- 20(1)(r): retirement compensation arrangement contributions, unless part of a series of payments and refunds. -/
def rcaDeduction (contributed : Cents) (seriesOfRefunds : Bool) : Cents := if seriesOfRefunds then 0 else contributed

structure Deferral where
  /-- The deferred amount included in the other person's income under 6(1)(a) ((oo)) or 6(1)(i) ((pp)) for its year
  ending in the taxpayer's year. -/
  included6_1a : Cents := 0
  included6_1i : Cents := 0
  forServicesToTaxpayer : Bool := true
  nonResidentAbroad : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 20(1)(oo) and (pp). -/
def deferralDeduction (d : Deferral) : Cents :=
  if !d.forServicesToTaxpayer then 0 else d.included6_1a + (if d.nonResidentAbroad then 0 else d.included6_1i)

/-! ## The hybrid mismatch reversal, 20(1)(yy) -/

structure Reversal where
  /-- The deduction 18.4(4) denied for the payment, and what (yy) has already deducted for it. -/
  denied : Cents
  alreadyReversed : Cents := 0
  /-- Foreign ordinary income in respect of the payment, not already counted, for a foreign year ending at most 12 months
  after the year end. -/
  foreignOrdinaryIncome : Cents
  withinTwelveMonths : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- 20(1)(yy)(i): the lesser of the denial not yet reversed and the foreign ordinary income. -/
def Reversal.deduction (r : Reversal) : Cents :=
  if r.withinTwelveMonths then min (r.denied - r.alreadyReversed) r.foreignOrdinaryIncome else 0

/-! ## Employer inclusions, 12(1)(n.1) to (n.3) -/

structure BenefitPlan where
  /-- Received in the year out of the plan (other than 12(1)(m) amounts). -/
  received : Cents
  /-- (i), (ii): contributions and earlier (n.1) inclusions. -/
  contributed : Cents
  priorInclusions : Cents := 0
  /-- (iii), (iv): deductions for contributions, and earlier receipts. -/
  deducted : Cents := 0
  priorReceipts : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 12(1)(n.1): the receipts over the employer's unrecovered contributions. -/
def BenefitPlan.inclusion (p : BenefitPlan) : Cents :=
  p.received - ((p.contributed + p.priorInclusions) - (p.deducted + p.priorReceipts))

/-- 12(1)(n.2): what the other person may deduct under 8(1)(o), where the deferred amounts were deducted under (oo). -/
def forfeitedDeferral (deductedUnderOO : Bool) (deductible8_1o : Cents) : Cents :=
  if deductedUnderOO then deductible8_1o else 0

/-- 12(1)(n.3): receipts in the course of a business from a retirement compensation arrangement to which a 20(1)(r)
amount was contributed by it, a predecessor business or a non-arm's length person. -/
def rcaReceipt (received : Cents) (deductibleContribution : Bool) : Cents :=
  if deductibleContribution then received else 0

def explain (o : Outlay) (amount : Cents) : Finding :=
  ⟨(denial o).isSome, [
    match denial o with
    | some c => ⟨s!"The {formatCents amount} is not deductible in computing business income.", c⟩
    | none => ⟨s!"No paragraph of 18(1) listed here denies the {formatCents amount}.", "ITA 18(1)"⟩], []⟩

/-! ## Truths -/

/-- Part XII.6 tax is not denied by (t), and 20(1)(nn) deducts it; other tax under the Act is denied. -/
theorem partXII6 : denial (.underThisAct true) = none ∧ denial (.underThisAct false) = some "ITA 18(1)(t)" := by decide

/-- A salary deferral arrangement for non-residents abroad is outside (o.1). -/
theorem abroad_outside : denial (.salaryDeferral true) = none := rfl

/-- The (yy) reversal never exceeds what remains denied, nor the foreign ordinary income. -/
theorem reversal_le (r : Reversal) :
    r.deduction ≤ r.denied - r.alreadyReversed ∧ r.deduction ≤ r.foreignOrdinaryIncome := by
  unfold Reversal.deduction; split
  · exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩
  · exact ⟨Nat.zero_le _, Nat.zero_le _⟩

/-- Fully reversed: nothing more. -/
theorem fully_reversed (r : Reversal) (h : r.denied ≤ r.alreadyReversed) : r.deduction = 0 := by
  simp [Reversal.deduction, Nat.sub_eq_zero_of_le h]

/-- 12(1)(n.1) never includes more than was received. -/
theorem inclusion_le (p : BenefitPlan) : p.inclusion ≤ p.received := Nat.sub_le _ _

/-- A series of payments and refunds: no 20(1)(r) deduction. -/
theorem series_nothing (c : Cents) : rcaDeduction c true = 0 := rfl

/-- `explain` concludes whether 18(1) denies the outlay. -/
theorem explain_sound (o : Outlay) (a : Cents) : (explain o a).conclusion = (denial o).isSome := rfl

end Canteen.ITA.EmployerArrangements
