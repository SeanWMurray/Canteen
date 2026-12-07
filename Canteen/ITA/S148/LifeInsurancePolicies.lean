import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Life insurance policies: dispositions, proceeds, adjusted cost basis, non-arm's length transfers and rollovers: 148

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-148.txt`):

**148(1)** A policyholder includes the excess of the proceeds of disposing of an interest in a life insurance policy
over its adjusted cost basis, unless the policy is or is issued under a registered pension plan, RRSP, RRIF, TFSA,
PRPP, FHSA, income-averaging annuity, DPSP or a deductible or 146(21) annuity. **(1.1)** The same for a 9(e) payment
under a 1978 to 1981 life annuity. **(2)** (a) A policy dividend is a disposition for its excess over the part applied
immediately to premiums or a policy loan; (b), (c) death of the life insured (other than under an exempt policy) is a
disposition immediately before it, at the accumulating fund, which is the survivor's cost; (d) a policy ceasing to be
exempt is disposed of and reacquired at the accumulating fund; (e) a post-2016 exempt policy paying a fund value
benefit on death beyond the death benefit is a partial disposition of that excess. **(3)** Segregated fund proceeds are
excluded. **(4)** The adjusted cost basis of a part disposed of is A × B/C, where C is the cash surrender value less
policy loans (post-2016 policies) or the accumulating fund. **(4.01)** A loan reduced on a post-2016 partial surrender
is repaid. **(7)** A gift, corporate distribution, disposition by operation of law or non-arm's length disposition is
at the greatest of the interest's value, the consideration's fair market value and the adjusted cost basis (after March
21, 2016), which is the acquirer's cost; a corporation's paid-up capital is ground by (A − B × C/D) × E/A; capital
contributions and contributed surplus beyond the value do not count for 53(1)(c), (e) and 84(1). **(8)** A transfer to
a child for nothing, the life insured being a child of the policyholder or transferee, **(8.1)** a transfer to a
resident spouse (or former spouse in settlement) by a resident, and **(8.2)** a transfer on a resident's death to a
resident spouse, are at adjusted cost basis unless (8.1), (8.2) are elected out of. **(9)** *Adjusted cost basis* is
(A + B + C + D + E + F + G + G.1) − (H + … + O): costs, premiums, earlier inclusions, accruals, loan repayments (to
E.1 − E.2), mortality gains, less proceeds, 20(19) and 60(a) deductions, the net cost of pure insurance, non-death
charges, benefits that reduce the cash surrender value and the share for a terminated coverage. *Proceeds* on surrender
or maturity are (A − B) − C: the cash surrender value less the segregated fund part, less loan reductions (on a
post-2016 partial surrender, only premium-financing loans), unpaid premiums and amounts applied to premiums; on a
policy loan, the lesser of the loan not applied to premiums and the cash surrender value less loans outstanding.
*Disposition* excludes collateral assignments, lapses reinstated within 60 days of the year-end, disability and
accidental death benefits, annuity payments, death benefits under exempt and pre-December 2, 1982 policies, and
annuitizing an exempt policy on total disability. **(10)** A policy held since issue is acquired when it came into
force or the application was filed, if later; exercising a policy provision (other than conversion to an annuity) is
not a disposition. **(11)** A pre-2017 policy is issued after 2016 from the first post-2016 term conversion or medical
underwriting of a new rate schedule.

The accumulating fund, net cost of pure insurance, mortality gains and the O amount are given (Regulations 307, 308,
1401). The adjusted cost basis is floored at nil. 148(5) (2013 10/8 policies), 148(6) (pre-1983 annuitization) and
148(7)(f) (pre-March 22, 2016 transfers) are not encoded.
-/

namespace Canteen.ITA.LifeInsurancePolicies

open Canteen

/-! ## The income inclusion, 148(1), (1.1) -/

/-- 148(1)(a) to (e): the plans whose policies are excluded. -/
inductive Plan where
  | registeredPension | rrsp | rrif | tfsa | prpp | fhsa | incomeAveraging | dpsp | deductibleAnnuity
  | none
  deriving Repr, DecidableEq, Inhabited

def Plan.excluded : Plan → Bool
  | .none => false
  | _ => true

/-- 148(1): the income on a disposition. -/
def income (plan : Plan) (proceeds adjustedCostBasis : Cents) : Cents :=
  if plan.excluded then 0 else proceeds - adjustedCostBasis

/-! ## Dispositions, 148(9) "disposition", (2), (10)(d) -/

inductive Event where
  | surrender | policyLoan | maturity | byOperationOfLaw | annuityPayment1978to1981
  | sale
  /-- (f): an assignment to secure a debt other than a policy loan. -/
  | collateralAssignment
  /-- (g): a lapse, and the days after the year-end within which it was reinstated (if it was). -/
  | lapse (reinstatedWithinDays : Option Nat)
  | disabilityOrAccidentalDeathBenefit
  | annuityPayment
  /-- (j): a death benefit, and whether the policy is exempt or last acquired before December 2, 1982. -/
  | deathBenefit (exemptOrPre1983 : Bool)
  /-- (k): annuitizing an exempt policy on the life insured's total and permanent disability. -/
  | annuitizeOnDisability
  /-- 148(10)(d): exercising a policy provision, and whether it converts the policy to an annuity. -/
  | exerciseProvision (toAnnuity : Bool)
  deriving Repr, DecidableEq, Inhabited

def Event.disposition : Event → Bool
  | .collateralAssignment | .disabilityOrAccidentalDeathBenefit | .annuityPayment | .annuitizeOnDisability => false
  | .lapse r => match r with
    | some d => decide (60 < d)
    | none => true
  | .deathBenefit exempt => !exempt
  | .exerciseProvision toAnnuity => toAnnuity
  | _ => true

/-- 148(2)(b): death of the life insured is a disposition immediately before it, unless the policy is exempt (or an
excluded annuity). -/
def deathDisposition (exemptOrExcludedAnnuity : Bool) : Bool := !exemptOrExcludedAnnuity

/-- 148(2)(a): the proceeds of a policy dividend: the part not applied immediately to premiums or a policy loan. -/
def dividendProceeds (dividend applied : Cents) : Cents := dividend - applied

/-- 148(2)(c), (d): proceeds and the new cost at the accumulating fund (death, or ceasing to be exempt). -/
def atAccumulatingFund (fund : Cents) : Cents × Cents := (fund, fund)

/-! ## Proceeds, 148(9) "proceeds of the disposition", (3), (4.01) -/

structure Surrender where
  cashSurrenderValue : Cents
  /-- B: the part for the segregated fund trust (138.1(1)(e); also 148(3)). -/
  segregatedPart : Cents := 0
  /-- C(i): the reduction of policy loans, and of that the part of loans that financed premiums. -/
  loanReduction : Cents := 0
  premiumLoanReduction : Cents := 0
  /-- C(ii), (iii): premiums due and unpaid, and amounts applied immediately to premiums. -/
  unpaidPremiums : Cents := 0
  appliedToPremiums : Cents := 0
  /-- A partial surrender of a policy issued after 2016. -/
  partialPost2016 : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- C(i): the loan reduction counted (on a post-2016 partial surrender, only the premium-financing part). -/
def Surrender.loanCounted (s : Surrender) : Cents :=
  if s.partialPost2016 then min s.loanReduction s.premiumLoanReduction else s.loanReduction

/-- (a): (A − B) − C. -/
def Surrender.proceeds (s : Surrender) : Cents :=
  (s.cashSurrenderValue - s.segregatedPart) - (s.loanCounted + s.unpaidPremiums + s.appliedToPremiums)

/-- 148(4.01): the rest of a loan reduced on a post-2016 partial surrender is deemed repaid. -/
def Surrender.deemedRepayment (s : Surrender) : Cents :=
  if s.partialPost2016 then s.loanReduction - s.loanCounted else 0

/-- (b): a policy loan's proceeds: the lesser of the loan not applied to premiums and the cash surrender value over the
loans outstanding before it. -/
def loanProceeds (loan appliedToPremiums cashSurrenderValue outstanding : Cents) : Cents :=
  min (loan - appliedToPremiums) (cashSurrenderValue - outstanding)

/-! ## A partial disposition, 148(4) -/

/-- C: the cash surrender value less loans (a policy issued after 2016) or the accumulating fund. -/
def partBase (post2016 : Bool) (cashSurrenderValue loans accumulatingFund : Cents) : Cents :=
  if post2016 then cashSurrenderValue - loans else accumulatingFund

/-- A × B/C, at most the whole adjusted cost basis. -/
def partCostBasis (adjustedCostBasis proceeds base : Cents) : Cents :=
  if base = 0 then adjustedCostBasis else min adjustedCostBasis (adjustedCostBasis * proceeds / base)

/-! ## Adjusted cost basis, 148(9) -/

structure Basis where
  /-- A: costs of acquiring interests; B: premiums. -/
  cost : Cents := 0
  premiums : Cents := 0
  /-- C: amounts included on earlier dispositions; D: 12(3), 12.2 and 212(1)(o) amounts. -/
  earlierInclusions : Cents := 0
  accruals : Cents := 0
  /-- E: loan repayments, each limited to E.1 − E.2 for its loan (given as (repayment, E.1, E.2)). -/
  repayments : List (Cents × Cents × Cents) := []
  /-- F (1977 cash surrender value excess), G and G.1 (mortality gains). -/
  transitional : Cents := 0
  mortalityGains : Cents := 0
  /-- H: proceeds; I: 20(19) deductions; J: the March 31, 1978 loan; K: 60(a) amounts. -/
  proceeds : Cents := 0
  deducted20_19 : Cents := 0
  loan1978 : Cents := 0
  deducted60a : Cents := 0
  /-- L: net cost of pure insurance (or annuity payments, or mortality losses). -/
  netCostOfPureInsurance : Cents := 0
  /-- M: premiums and charges for benefits other than death (post-2016 policies). -/
  nonDeathCharges : Cents := 0
  /-- N: death and disability benefits reducing the cash surrender value without ending a coverage. -/
  benefitsPaid : Cents := 0
  /-- O: the amounts for coverages ended by a death benefit. -/
  terminatedCoverages : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- E: a repayment counts up to E.1 − E.2. -/
def repaymentCounted (r : Cents × Cents × Cents) : Cents := min r.1 (r.2.1 - r.2.2)

def Basis.additions (b : Basis) : Cents :=
  b.cost + b.premiums + b.earlierInclusions + b.accruals + (b.repayments.map repaymentCounted).sum + b.transitional +
    b.mortalityGains

def Basis.subtractions (b : Basis) : Cents :=
  b.proceeds + b.deducted20_19 + b.loan1978 + b.deducted60a + b.netCostOfPureInsurance + b.nonDeathCharges +
    b.benefitsPaid + b.terminatedCoverages

def Basis.amount (b : Basis) : Cents := b.additions - b.subtractions

/-- O: [P × (Q + R + S)/T] − U for one terminated coverage. -/
def terminatedCoverage (p q r s t u : Cents) : Cents := if t = 0 then 0 else p * (q + r + s) / t - u

/-! ## Non-arm's length transfers, 148(7) -/

/-- (a): the proceeds (and (b) the acquirer's cost): the greatest of the value, and (after March 21, 2016) the
consideration's fair market value and the adjusted cost basis. -/
def transferProceeds (date : Date) (value consideration adjustedCostBasis : Cents) : Cents :=
  if date.before ⟨2016, 3, 22⟩ then value else max value (max consideration adjustedCostBasis)

/-- (c): the paid-up capital deduction for a class: (A − B × C/D) × E/A, with C = D = 1 if there is no consideration. -/
def pucGrind (increaseAll proceeds sharesConsideration totalConsideration increaseClass : Cents) : Cents :=
  if increaseAll = 0 then 0 else
    let boot := if totalConsideration = 0 then proceeds else proceeds * sharesConsideration / totalConsideration
    (increaseAll - boot) * increaseClass / increaseAll

/-- (d), (e): the part of a capital contribution or contributed surplus that counts: up to the interest's value. -/
def countedContribution (contribution value : Cents) : Cents := min contribution value

/-! ## Rollovers, 148(8), (8.1), (8.2) -/

inductive Transfer where
  /-- (8): to the policyholder's child for nothing, and whether the life insured is a child of either. -/
  | toChild (noConsideration lifeInsuredIsChild : Bool)
  /-- (8.1): to a spouse (or former spouse in settlement), both resident. -/
  | toSpouse (bothResident electedOut : Bool)
  /-- (8.2): on the policyholder's death to the spouse, both resident. -/
  | onDeathToSpouse (bothResident electedOut : Bool)
  deriving Repr, DecidableEq, Inhabited

/-- Whether the transfer is at adjusted cost basis (the annuity and registered-plan exclusions given). -/
def Transfer.rollover (excludedPolicy : Bool) : Transfer → Bool
  | .toChild n c => !excludedPolicy && n && c
  | .toSpouse r e | .onDeathToSpouse r e => !excludedPolicy && r && !e

/-- The proceeds (and the transferee's cost) on a transfer: the adjusted cost basis on a rollover, otherwise 148(7). -/
def transferAmount (t : Transfer) (excludedPolicy : Bool) (date : Date) (value consideration acb : Cents) : Cents :=
  if t.rollover excludedPolicy then acb else transferProceeds date value consideration acb

/-! ## Acquisition date and post-2016 status, 148(10)(c), (11) -/

/-- (10)(c): the later of coming into force and the filing of the signed application. -/
def acquiredOn (inForce applicationFiled : Date) : Date := if inForce.before applicationFiled then applicationFiled else inForce

/-- (11): a pre-2017 policy is treated as issued after 2016 from a post-2016 term conversion or new medical
underwriting (not for a rating reduction, dividends or reinstatement). -/
def treatedPost2016 (issuedAfter2016 convertedAfter2016 underwrittenAfter2016 : Bool) : Bool :=
  issuedAfter2016 || convertedAfter2016 || underwrittenAfter2016

theorem excluded_no_income (p : Plan) (pr a : Cents) (h : p.excluded = true) : income p pr a = 0 := by
  simp [income, h]

theorem part_le (a p c : Cents) : partCostBasis a p c ≤ a := by
  unfold partCostBasis; split
  · exact Nat.le_refl _
  · exact Nat.min_le_left _ _

theorem transfer_ge_value (d : Date) (v c a : Cents) : v ≤ transferProceeds d v c a := by
  unfold transferProceeds; split
  · exact Nat.le_refl _
  · exact Nat.le_max_left _ _

theorem counted_le (c v : Cents) : countedContribution c v ≤ v := Nat.min_le_right _ _

def explain (plan : Plan) (proceeds acb : Cents) : Finding :=
  ⟨decide (0 < income plan proceeds acb),
    [⟨s!"The policyholder includes {formatCents (income plan proceeds acb)} on the disposition.", "ITA 148(1)"⟩], []⟩

end Canteen.ITA.LifeInsurancePolicies
