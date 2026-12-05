import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 212.3, the rest: what an investment is, cross-border classes and the dividend time, pertinent loans,
reinstating paid-up capital, the exceptions and their limits, and the partnership and trust look-throughs

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-212.3-4-15-18.1-26.txt`):

**212.3(10)** An investment by a CRIC in a subject corporation is (a) an acquisition of its shares; (b) a contribution of
capital (including conferring a benefit); (c) an amount becoming owing by it to the CRIC, other than (i) in the
ordinary course and repaid within 180 days (not as part of a series of loans and repayments), (ii) a pertinent loan or
indebtedness, or (iii) a declared, unpaid dividend; (d) an acquisition of its debt from a person, other than (i) in the
ordinary course from an arm's length person, or (ii) a pertinent loan; (e) extending the maturity of its debt (not a
pertinent loan) or the redemption date of its shares; (f) an indirect acquisition through shares of a Canadian
corporation whose foreign affiliate shares are worth more than 75% of all its property (ignoring debt of Canadian
corporations it has an interest in); (g) an option or interest in any of those. **(14)** (f)'s test is met if, as part of
the series, other property is disposed of and the test would then be met; property is counted once. **(5)** For (e), the
CRIC is deemed to transfer property worth the debt owing (or the shares' value) immediately after. **(5.1)** A (10)(f)
second investment's A is reduced by the A of a first (10)(a) or (b) investment by another Canadian corporation that the
parent did not control then but came to control in the series because of the second.

**212.3(11)** A pertinent loan or indebtedness is an amount owing by the subject corporation that became owing after
March 28, 2012 (or was extended after then), is not an ordinary course (c)(i) or (d)(i) amount, and for which the CRIC
and each parent jointly elect by the CRIC's filing-due date for the year it arose (or was extended). **(12)** A late (3) or
(11)(c) election within three years is on time if the penalty is paid with it; **(13)** the penalty is $100 for each month
or part-month late.

**212.3(4)** A cross-border class is a class of the CRIC (or a qualifying substitute corporation) of which, immediately
after the dividend time, a parent or a non-resident not at arm's length with it owns a share, and Canadian residents not
at arm's length with a parent own no more than 30%. The dividend time is the investment time if a parent (or group)
then controls the CRIC; otherwise the earlier of when one does and one year after the day of the investment. A
qualifying substitute corporation is a Canadian corporation controlled by a parent, group of parents or non-arm's length
non-resident, with an equity percentage in the CRIC, and shares owned by a parent or a non-arm's length non-resident.
**(6)** A class is not cross-border where a non-arm's length Canadian corporation acquired its shares, or had its paid-up
capital increased with funding from a parent (not matched beforehand by an equal increase in a cross-border class), in
the series, one main reason being to increase the (7)(b) or (c) reduction. **(7.1)** (7) does not apply to an investment from
March 29, 2012 to August 15, 2013 where every share not owned by the parent was owned by persons not at arm's length with
it and the CRIC elected before 2017.

**212.3(8)** Paid-up capital is increased by the lesser of (a) the extra 84(3), (4) or (4.1) dividends the (2)(b) and (7)
grinds caused and (b) those grinds less (9) reinstatements. **(9)** On a later return of the subject's shares or a receipt
of proceeds, returns of capital, dividends, repayments or interest from the investment (other than through investments
under (16) or (18)), paid-up capital is reinstated by the lesser of (a) the grinds not yet reinstated and (b) the class's
share of what came back (for a distribution of the shares, A/B with B the qualifying substitute corporation's equity
percentage; otherwise A × B/C across the classes). **(9.1)** A debt exchanged for shares under (18)(b)(i) or (d) carries its
grinds to the shares. **(9.2)** On a 51, 85, 85.1, 86 or 87 exchange, new shares continue the old.

**212.3(15)** For control, an intermediate non-resident's controller is ignored unless no non-resident would control, a
non-resident controlled by an uncontrolled Canadian corporation does not control, and a group member that is one only
by controlling another member is left out. **(18.1)** (18) does not apply to property received as repayment or settlement
of a pertinent loan. **(19)** Shares that cannot reasonably be considered to participate fully in profits and appreciation
bring in (1)(b)(ii) and take away (16), (18)(b) and (d), unless the subject would be wholly owned by the CRIC's group
throughout the series. **(20)** For (18)(b)(v) to (vii) acquisitions, (2) applies to the lesser of debts assumed and the
shares' value. **(21)** Relationships or control engineered mainly to bring in (18) are ignored. **(22)** 87(11) amalgamations
and 88(1) wind-ups continue the corporations. **(23)** (16) and (24) do not protect property the subject uses in the series in
a transaction that would be dumping had the CRIC done it. **(24)** (2) does not apply if every property received is used,
from within 30 days after and thereafter, to earn 95(2)(a)(i) active business income related to a controlled foreign
affiliate's business, or to lend to it (95(2)(a)(ii)), the affiliate qualifying under (16) throughout the series.
**(25)** Partnerships are looked through by members' value shares, a member's increased share being an acquisition and a
transfer of property of equal value; **(26)** a trust is a corporation with 100 voting shares held by beneficiaries by value
(each discretionary beneficiary counted as owning all, unless a Canadian trust whose discretion is not mainly to avoid
these rules), and a Canadian trust's shares are its beneficiaries'.

The facts of each transaction and relationship, the values, and the purposes are given; percentages are in basis
points and amounts are rounded down.
-/

namespace Canteen.ITA.DumpingRules

/-- (10): a transaction by the CRIC with the subject corporation. -/
inductive Transaction where
  | sharesAcquired
  | capitalContribution
  /-- (c): an amount becoming owing. -/
  | owing (ordinaryCourseRepaidIn180 pertinent dividendDeclared : Bool)
  /-- (d): a debt obligation acquired from a person. -/
  | debtBought (ordinaryCourseArmsLength pertinent : Bool)
  /-- (e): an extension of a debt (pertinent or not) or of a share redemption date. -/
  | extension (pertinentDebt : Bool)
  /-- (f): shares of a Canadian corporation: its foreign affiliate shares' value and all its property's value (without
  Canadian corporations' debt), and whether (14) other property is disposed of in the series to meet the test. -/
  | indirect (faShares allProperty : Cents) (series14 : Bool)
  /-- (g): an option or interest in any of those (not in excluded debts). -/
  | optionOrInterest (excludedDebt : Bool)
  deriving Repr, DecidableEq

/-- (10), (14): whether the transaction is an investment. -/
def Transaction.isInvestment : Transaction → Bool
  | .sharesAcquired | .capitalContribution => true
  | .owing a b c => !a && !b && !c
  | .debtBought a b => !a && !b
  | .extension p => !p
  | .indirect fa all s => s || decide (all * 3 < fa * 4)
  | .optionOrInterest e => !e

/-- (11): a pertinent loan or indebtedness. -/
structure Pertinent where
  /-- Became owing after March 28, 2012, or was extended after then. -/
  afterMarch2012 : Bool
  ordinaryCourse : Bool := false
  /-- Months late the joint election was made (0 if on time); `none` if never. -/
  electionMonthsLate : Option Nat
  penaltyPaid : Bool := false
  deriving Repr, DecidableEq

/-- (12): whether a late election is deemed on time (within three years, penalty paid). -/
def lateElectionOk (monthsLate : Nat) (penaltyPaid : Bool) : Bool :=
  monthsLate = 0 || (monthsLate ≤ 36 && penaltyPaid)

/-- (13): the late election penalty. -/
def electionPenalty (monthsLate : Nat) : Cents := 100_00 * monthsLate

def Pertinent.holds (p : Pertinent) : Bool :=
  p.afterMarch2012 && !p.ordinaryCourse &&
    match p.electionMonthsLate with
    | some m => lateElectionOk m p.penaltyPaid
    | none => false

/-- (5): the property deemed transferred on an extension: the debt owing, or the shares' value, immediately after. -/
def extensionAmount (owingOrValue : Cents) : Cents := owingOrValue

/-- (5.1): the second investment's A after the reduction. -/
def secondInvestmentA (a firstA : Cents) (firstAppliedAB notControlledThen controlledBecauseOfSecond : Bool) : Cents :=
  if firstAppliedAB && notControlledThen && controlledBecauseOfSecond then a - firstA else a

/-- (4): the dividend time (days from a fixed origin). -/
def dividendTime (investmentTime : Nat) (controlledThen : Bool) (laterControl : Option Nat) : Nat :=
  if controlledThen then investmentTime else
  match laterControl with
  | some t => min t (investmentTime + 365)
  | none => investmentTime + 365

/-- (4), (6): a class of shares of the CRIC or a qualifying substitute corporation. -/
structure ShareClass where
  /-- A parent or a non-resident not at arm's length with it owns a share. -/
  parentSideOwns : Bool
  /-- The part owned by Canadian residents not at arm's length with a parent, in basis points. -/
  canadianNonArmsBp : Nat
  /-- (6): a non-arm's length Canadian corporation acquired shares, or had paid-up capital increased with unmatched
  parent funding, in the series, mainly to increase the (7)(b) or (c) reduction. -/
  stuffed : Bool := false
  deriving Repr, DecidableEq

def ShareClass.crossBorder (c : ShareClass) : Bool := c.parentSideOwns && c.canadianNonArmsBp ≤ 3000 && !c.stuffed

/-- (4): a qualifying substitute corporation. -/
def qualifyingSubstitute (controlledByParentSide : Bool) (equityPctBp : Nat) (parentSideOwnsShares : Bool) : Bool :=
  controlledByParentSide && 0 < equityPctBp && parentSideOwnsShares

/-- (7.1): whether (7) is switched off for an investment. -/
def sevenOff (inWindow allNonParentSharesNonArms electedBefore2017 : Bool) : Bool :=
  inWindow && allNonParentSharesNonArms && electedBefore2017

/-- (8): the paid-up capital added for the extra deemed dividends the grinds caused. -/
def reinstate8 (extraDividends grinds reinstated9 : Cents) : Cents := min extraDividends (grinds - reinstated9)

/-- (9): the paid-up capital reinstated on a later return, given the class's share of what came back (A/B, or
A × B/C, computed by the caller with `shareOfReturn`). -/
def reinstate9 (grinds reinstatedBefore classShare : Cents) : Cents := min (grinds - reinstatedBefore) classShare

/-- (9)(b)(i): A/B, B the equity percentage in basis points (10000 if not a qualifying substitute corporation). -/
def distributionShare (a : Cents) (equityBp : Nat) : Cents := if equityBp = 0 then 0 else a * 10000 / equityBp

/-- (9)(b)(ii): A × B/C. -/
def shareOfReturn (a classGrind allGrinds : Cents) : Cents := if allGrinds = 0 then 0 else a * classGrind / allGrinds

/-- (18.1), (19), (21), (23), (24): what remains of the exceptions. -/
structure Exceptions where
  /-- (16) would apply. -/
  closelyConnected : Bool := false
  /-- (18) would apply. -/
  reorganization : Bool := false
  /-- (18.1): property received as repayment or settlement of a pertinent loan. -/
  pertinentRepayment : Bool := false
  /-- (19): shares not fully participating, the subject not wholly owned by the group throughout. -/
  notFullyParticipating : Bool := false
  /-- (19): the reorganization exception relied on is (18)(b) or (d). -/
  reorg18bOrD : Bool := false
  /-- (21): relationships or control engineered mainly to bring in (18). -/
  engineered : Bool := false
  /-- (24): all property used within 30 days and thereafter in a controlled foreign affiliate's active business (or
  lent to it), the affiliate qualifying under (16) throughout. -/
  cfaFunding : Bool := false
  deriving Repr, DecidableEq

/-- Whether (16) still protects. -/
def Exceptions.sixteen (e : Exceptions) : Bool := e.closelyConnected && !e.notFullyParticipating

/-- Whether (18) still protects. -/
def Exceptions.eighteen (e : Exceptions) : Bool :=
  e.reorganization && !e.pertinentRepayment && !e.engineered && !(e.notFullyParticipating && e.reorg18bOrD)

/-- (2) applies, as to the amount: none if fully protected; the investment, or under (23) the part used in dumping. -/
def dumpedAmount (e : Exceptions) (investment usedInDumping : Cents) : Cents :=
  if e.eighteen then 0
  else if e.sixteen || e.cfaFunding then min usedInDumping investment
  else investment

/-- (20): the amount for (18)(b)(v) to (vii) acquisitions. -/
def assumedDebtAmount (debtsAssumed sharesValue : Cents) : Cents := min debtsAssumed sharesValue

/-- (25): a member's share, by the value of its direct and indirect interest. -/
def memberShare (amount memberValue allValue : Cents) : Cents := if allValue = 0 then 0 else amount * memberValue / allValue

/-- (26)(a): a trust beneficiary's notional voting shares out of 100 (100 for a discretionary beneficiary, unless a
Canadian trust whose discretion is not mainly for avoidance). -/
def trustShares (interestValue allValue : Cents) (discretionary residentAndInnocent : Bool) : Nat :=
  if discretionary && !residentAndInnocent then 100
  else if allValue = 0 then 0 else interestValue * 100 / allValue

/-- (10)(c)(i): an ordinary course amount repaid in 180 days is not an investment. -/
theorem ordinary_course_out (p d : Bool) : (Transaction.owing true p d).isInvestment = false := by
  simp [Transaction.isInvestment]

/-- (10)(f): at most 75% in foreign affiliate shares, absent (14), is not an investment. -/
theorem below_75 (fa all : Cents) (h : fa * 4 ≤ all * 3) : (Transaction.indirect fa all false).isInvestment = false := by
  simp only [Transaction.isInvestment, Bool.false_or, decide_eq_false_iff_not, Nat.not_lt]
  exact h

/-- (12): more than three years late is never saved. -/
theorem too_late (m : Nat) (p : Bool) (h : 36 < m) : lateElectionOk m p = false := by
  have h1 : (m = 0) = False := by simp; omega
  have h2 : ¬ m ≤ 36 := by omega
  simp [lateElectionOk, h1, h2]

/-- (8): never more than the grinds not reinstated. -/
theorem reinstate8_le (x g r : Cents) : reinstate8 x g r ≤ g - r := Nat.min_le_right _ _

/-- (9): never more than the grinds not reinstated. -/
theorem reinstate9_le (g r s : Cents) : reinstate9 g r s ≤ g - r := Nat.min_le_left _ _

/-- (18.1): repaying a pertinent loan with property removes (18). -/
theorem repayment_no18 (e : Exceptions) (h : e.pertinentRepayment = true) : e.eighteen = false := by
  simp [Exceptions.eighteen, h]

/-- (23): the protected investment is caught only to the extent used in dumping. -/
theorem caught_le (e : Exceptions) (i u : Cents) : dumpedAmount e i u ≤ i := by
  unfold dumpedAmount; split
  · exact Nat.zero_le _
  · split
    · exact Nat.min_le_right _ _
    · exact Nat.le_refl _

/-- (4): a class 31% held by Canadian non-arm's length shareholders is not cross-border. -/
theorem over_30 (c : ShareClass) (h : 3000 < c.canadianNonArmsBp) : c.crossBorder = false := by
  have : ¬ c.canadianNonArmsBp ≤ 3000 := by omega
  simp [ShareClass.crossBorder, this]

def explain (t : Transaction) (e : Exceptions) (investment usedInDumping : Cents) : Finding :=
  ⟨t.isInvestment && dumpedAmount e investment usedInDumping > 0,
    [⟨s!"An investment: {t.isInvestment}.", "ITA 212.3(10)"⟩,
     ⟨s!"(16) protects: {e.sixteen}; (18) protects: {e.eighteen}; (24) protects: {e.cfaFunding}.",
      "ITA 212.3(16), (18), (18.1), (19), (21), (24)"⟩,
     ⟨s!"Amount to which (2) applies: {dumpedAmount e investment usedInDumping}.", "ITA 212.3(2), (23)"⟩], []⟩

end Canteen.ITA.DumpingRules
