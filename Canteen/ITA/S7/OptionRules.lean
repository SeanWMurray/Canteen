import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding
import Canteen.ITA.S152.Reassessment

/-!
# Stock options: the $200,000 vesting limit, the employer's deduction, cash-outs, exchanges and ordering: 7(1.11), (1.3)
# to (7), 110(0.1), (1)(e), (1.1) to (1.9), (2.1)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-7-1.11-7-110-0.1-1.1-1.9-2.1.txt`):

**110(0.1)** A *specified person* is a qualifying person (corporation or mutual fund trust, 7(7)) that is not a CCPC and
whose consolidated group revenue (or, outside a group, its own gross revenue) in its last statements exceeds $500
million. The *vesting year* of a security is the calendar year the right first becomes exercisable under the agreement,
or else the year it would if identical rights vested pro rata from the agreement until the earlier of 60 months later and
the last vesting day. **110(1.3), (1.31)** For an employee of a specified person (or a non-arm's length one), the part
A/B of each vesting year's securities is non-qualified, where B (= C) is the grant-date value vesting that year under
the agreement and A is C + D − $200,000, D being the lesser of $200,000 and the value vesting that year under earlier
agreements (other than designated, exchanged, repriced or lapsed ones); **(1.42)** simultaneous agreements may be
ordered. **(1.4)** The employer may designate securities non-qualified (and may then not elect under (1.1)). **(1.41)**
A security that could be qualified is. **(1.9)** The employer notifies the employee within 30 days and the Minister by
its filing-due date. **110(1)(e)** The employer deducts the 7(1) benefit on non-qualified securities of its employee, if
the employee would otherwise have had the (d) deduction, no other qualifying person claims it, a non-resident's benefit
was taxed in Canada, and it notified. **110(1.1), (1.2)** If the employer elects to deduct nothing (other than
designated hedging payments to arm's-length non-employees) for cashing out a right, the employee's (d) deduction does not
require acquisition; **(1.43), (1.44)** for qualified securities under the vesting limit regime, that result is
automatic. **(1.5), (1.6)** The price test ignores later foreign currency changes and assumes splits, consolidations,
reorganizations and stock dividends happened at grant. **(1.7), (1.8)** A price reduction that restores the (d)
deduction is a disposition of the old rights for new. **(2.1)** Proceeds of an exercise donated through the employer's
broker give a (d.01) deduction for the donated part.

**7(1.11)** A mutual fund trust deals non-arm's length with a corporation only if it controls it or the corporation
holds half its votes. **(1.3)** Identical securities are disposed of first in first out, other securities being deemed
acquired before option securities, and same-time option securities in the order of the agreements; **(1.31)** an option
security sold within 30 days may be identified as the one sold. **(1.4)** An option exchanged only for another whose
in-the-money amount is no greater is a continuation; **(1.5)** so are option shares exchanged only for shares (of the
issuer, a non-arm's length or amalgamated successor, or a 132.2 trust) worth no more. **(1.6)** Emigration is not a
disposition. **(1.7)** Payments on a right ceasing to be exercisable are proceeds of a disposition, the cost reduced by
earlier such payments. **(2), (6)** Securities held by a trustee are acquired when the trust holds them for the employee
(an employee share purchase trust being an agreement). **(3)** The employee has no other benefit, and the employer's
income is not reduced. **(4)** Former employees remain subject. **(5)** Benefits not from employment are excluded.

Values, revenues and the facts are given.
-/

namespace Canteen.ITA.OptionRules

open Canteen

/-! ## Specified persons and vesting years, 110(0.1) -/

/-- "specified person": not a CCPC, with group (or else own) revenue over $500 million. -/
def specifiedPerson (ccpc : Bool) (groupRevenue : Option Cents) (ownRevenue : Cents) : Bool :=
  !ccpc && decide (500000000_00 < groupRevenue.getD ownRevenue)

/-- "vesting year" (b): the k-th of n identical rights (1-based) vests pro rata over the period to the earlier of 60
months after the agreement and the last possible vesting day. -/
def proRataVestingYear (agreement lastVesting : Date) (n k : Nat) : Nat :=
  let cap := Reassessment.addMonths agreement 60
  let finish := if lastVesting.before cap then lastVesting else cap
  let days := finish.toDays - agreement.toDays
  (agreement.addDays (if n = 0 then 0 else (days * k + n - 1) / n)).year

/-! ## The $200,000 limit, 110(1.3), (1.31), (1.42) -/

/-- (1.31): the non-qualified value (A) of an agreement's securities vesting in a year, given their grant-date value (C)
and the value already vesting that year under earlier agreements (D before the $200,000 cap). -/
def nonQualifiedValue (c earlier : Cents) : Cents := c + min 200000_00 earlier - 200000_00

/-- The non-qualified number of `n` securities: n × A/B. -/
def nonQualifiedCount (n : Nat) (c earlier : Cents) : Nat := if c = 0 then 0 else n * nonQualifiedValue c earlier / c

/-- Agreements in order (with (1.42) designation for simultaneous ones), each giving its grant-date value vesting in the
year: the non-qualified value of each. -/
def split : List Cents → Cents → List Cents
  | [], _ => []
  | c :: cs, earlier => nonQualifiedValue c earlier :: split cs (earlier + c)

/-- (1.3): the regime applies to an employee of a specified person (issuer, non-arm's length issuer or employer). -/
def limitApplies (issuerSpecified otherSpecified employerSpecified employee : Bool) : Bool :=
  employee && (issuerSpecified || otherSpecified || employerSpecified)

/-! ## The employer's deduction, 110(1)(e), (1.4), (1.9) -/

/-- (1.9): notified the employee within 30 days and the Minister by the filing-due date. -/
def notified (agreement employeeNotice : Date) (ministerNotice filingDue : Date) : Bool :=
  !(agreement.addDays 30).before employeeNotice && !filingDue.before ministerNotice

structure EmployerClaim where
  benefit : Cents
  nonQualified : Bool
  /-- (ii): the individual was its employee at the agreement; (iii) no other qualifying person claims it. -/
  employee : Bool := true
  claimedByOther : Bool := false
  /-- (iv): the employee would have had the (d) deduction were the security qualified. -/
  wouldQualifyForD : Bool := true
  /-- (v): for a non-resident, the benefit was in taxable income earned in Canada. -/
  nonResidentUntaxed : Bool := false
  notified : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- 110(1)(e): the employer's deduction. -/
def EmployerClaim.deduction (e : EmployerClaim) : Cents :=
  if e.nonQualified && e.employee && !e.claimedByOther && e.wouldQualifyForD && !e.nonResidentUntaxed && e.notified
  then e.benefit else 0

/-- 110(1)(d) for the employee: half the benefit, on qualified securities only. -/
def employeeDeduction (benefit : Cents) (nonQualified otherwiseQualifies : Bool) : Cents :=
  if !nonQualified && otherwiseQualifies then benefit / 2 else 0

/-- (1.41): exercising securities that could be either: qualified first. Returns (qualified, non-qualified). -/
def exerciseOrder (qualifiedLeft nonQualifiedLeft exercised : Nat) : Nat × Nat :=
  let q := min qualifiedLeft exercised
  (q, min nonQualifiedLeft (exercised - q))

/-! ## Cash-outs, 110(1.1), (1.2), (1.43), (1.44) -/

/-- The employer's deduction for a cash-out payment: nil if it elected (1.1) or (1.44) applies, except designated
hedging amounts (1.2) payable at arm's length to non-employees. -/
def cashOutDeduction (elected limitRegimeQualified : Bool) (payment designatedHedge : Cents) : Cents :=
  if elected || limitRegimeQualified then designatedHedge else payment + designatedHedge

/-- The employee's (d) deduction on a cash-out: available (without acquisition) only on an election or under (1.44). -/
def cashOutEmployeeDeduction (elected limitRegimeQualified : Bool) (benefit : Cents) : Cents :=
  if elected || limitRegimeQualified then benefit / 2 else 0

/-! ## Price tests, 110(1.5) to (1.8) -/

/-- (1.5)(b), (1.6): the grant-date value adjusted for later splits or consolidations (new shares per old, as a ratio). -/
def adjustedGrantValue (valuePerShare : Cents) (newPerOld oldUnits : Nat) : Cents :=
  if newPerOld = 0 then valuePerShare else valuePerShare * oldUnits / newPerOld

/-- (1.7), (1.8): a price reduction is a new grant if the reduced price fails the test against the original grant
value but would pass as a new grant at the value then. -/
def repricedAsNewGrant (newPrice valueAtGrant valueAtReduction : Cents) : Bool :=
  decide (newPrice < valueAtGrant) && decide (valueAtReduction ≤ newPrice)

/-- (2.1): the (d.01) deduction for proceeds donated through the employer's broker: A × B/C. -/
def donatedDeduction (otherwise payment proceeds : Cents) : Cents :=
  if proceeds = 0 then 0 else otherwise * min payment proceeds / proceeds

/-! ## Exchanges and ordering, 7(1.11), (1.3) to (1.7) -/

/-- 7(1.4): an option exchange is a continuation if the new in-the-money amount is no greater. -/
def optionExchangeRollover (newValue newPrice oldValue oldPrice : Cents) (onlyNewOption : Bool) : Bool :=
  onlyNewOption && decide (newValue - newPrice ≤ oldValue - oldPrice)

/-- 7(1.5): a share exchange is a continuation if only eligible new securities are received, worth no more. -/
def shareExchangeRollover (onlyEligibleSecurities : Bool) (newValue oldValue : Cents) : Bool :=
  onlyEligibleSecurities && decide (newValue ≤ oldValue)

/-- 7(1.11): a mutual fund trust and a corporation are not at arm's length only on control or 50% of the votes. -/
def mftNonArmsLength (trustControls : Bool) (corporationVotesBp : Nat) : Bool :=
  trustControls || decide (5000 ≤ corporationVotesBp)

inductive Lot where
  /-- Securities not from options (deemed acquired before any option securities). -/
  | ordinary
  /-- Option securities, by agreement date (days). -/
  | option (agreementDay : Nat)
  deriving Repr, DecidableEq, Inhabited

def Lot.rank : Lot → Nat
  | .ordinary => 0
  | .option d => d + 1

/-- 7(1.3): the order of disposition of identical securities: ordinary ones first, then option lots by agreement
(an insertion sort on the rank, stable). -/
def dispositionOrder : List Lot → List Lot
  | [] => []
  | l :: ls => insert l (dispositionOrder ls)
where
  insert (l : Lot) : List Lot → List Lot
    | [] => [l]
    | m :: ms => if l.rank ≤ m.rank then l :: m :: ms else m :: insert l ms

/-- 7(1.31): an option security sold within 30 days, nothing identical bought or sold between, identified in the return. -/
def identified (acquired sold : Date) (otherTrades identifiedInReturn usedBefore : Bool) : Bool :=
  !(acquired.addDays 30).before sold && !otherTrades && identifiedInReturn && !usedBefore

/-- 7(1.7): a cancellation payment's benefit: the payment less the cost reduced by earlier cancellation payments. -/
def cancellationBenefit (payment cost earlierPayments : Cents) : Cents := payment - (cost - earlierPayments)

/-! ## Scope, 7(2) to (6) -/

/-- 7(3), (5): section 7 governs (and nothing else) only for a benefit from employment. -/
def section7Applies (fromEmployment : Bool) : Bool := fromEmployment

/-- 7(3)(b): the employer's income is not reduced by the benefit conferred. -/
def employerIncome (income _benefit : Cents) : Cents := income

private theorem nq_le (c e : Nat) : c + min 20000000 e - 20000000 ≤ c := by omega

private theorem nq_zero (c e : Nat) (h : c + e ≤ 20000000) : c + min 20000000 e - 20000000 = 0 := by omega

theorem nonQualified_le (c e : Cents) : nonQualifiedValue c e ≤ c := nq_le c e

theorem under_limit (c e : Cents) (h : c + e ≤ 200000_00) : nonQualifiedValue c e = 0 := nq_zero c e h

theorem employer_only_nq (e : EmployerClaim) (h : e.nonQualified = false) : e.deduction = 0 := by
  simp [EmployerClaim.deduction, h]

def explain (c earlier : Cents) : Finding :=
  ⟨decide (0 < nonQualifiedValue c earlier),
    [⟨s!"{formatCents (nonQualifiedValue c earlier)} of the grant's value vesting in the year is non-qualified.",
      "ITA 110(1.31)"⟩], []⟩

end Canteen.ITA.OptionRules
