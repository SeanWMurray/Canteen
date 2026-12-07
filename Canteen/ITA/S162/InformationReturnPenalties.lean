import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Penalties for late, missing and paper information returns, missing identifiers, SR&ED claim preparers, partnership
# returns and non-resident corporations: 162(2.1), (3) to (6), (7.01) to (8.1), (10.4), (11)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-162-2.1-6-7.01-8.1-10.4-11.txt`):

**162(2.1)** A non-resident corporation's late-filing penalty is the greater of the 162(1) or (2) amount and the greater
of $100 and $25 a day late, up to 100 days. **(3)** Failing to file a 150(3) return: $10 a day, up to $50. **(4)**
Failing to complete or deliver an ownership certificate, or cashing a coupon without one: $50. **(5)** Each failure to
provide information on a prescribed form: $100, unless a reasonable effort was made to get another's information, or
the Social Insurance Number had been applied for and not received. **(5.1)** A false statement or omission in the claim
preparer information on an SR&ED form: $1,000, for which each person or partnership that made or acquiesced in it is
jointly and severally liable with any claim preparer; **(5.2)** a claim preparer who exercised the care of a reasonably
prudent person is not; **(5.3)** a *claim preparer* agrees to accept consideration to prepare or help prepare the form
(not an employee in the course of their duties). **(6)** Failing to provide one's business, social insurance, trust
account or U.S. taxpayer number on request to a person required to report it: $100 each, unless one applies within 15
days (90 for the U.S. number) and provides it within 15 days of getting it.

**(7.01)** Failing to file prescribed information returns (other than a registered charity): the greater of $100 and,
per day up to 100, $10 (up to 50 returns), $15 (up to 500), $25 (up to 2,500), $50 (up to 10,000) or $75. **(7.02)**
Failing to file them in the prescribed (electronic) manner: $125 for 6 to 50, $250 to 250, $500 to 500, $1,500 to 2,500,
$2,500 beyond, nil for 5 or fewer. **(7.1)** A member's failure to file a partnership information return (if 162(10) sets
no penalty): the partnership pays the greater of $100 and $25 a day up to 100. **(7.2)** A corporation not filing
electronically under 150.1(2.1): $1,000. **(7.3)** A tax preparer not filing electronically under 150.1(2.3): $25 a
return of an individual, $100 of a corporation. **(7.4)** Each failure under 160.5(2): $100. **(8)** After a (7.1)
penalty, a 233 demand, and a (7.1) penalty in any of the 3 preceding fiscal periods: a further $100 a member a month or
part, up to 24. **(8.1)** Partnership penalties under (5) to (7.1), (7.3), (7.4), (8) and (10) are assessed and collected
as if the partnership were a corporation.

**(10.4)** For 162(10.1) A(f) and (10.2), a non-resident trust is a 100-share corporation, each beneficiary owning shares
in proportion to the value of their interest, each at a cost of that value divided by their shares. **(11)** The tax for a
162(1) or (2) penalty is determined before the specified future tax consequences (carrybacks do not reduce it).

Counts, days, months, values and the facts are given.
-/

namespace Canteen.ITA.InformationReturnPenalties

open Canteen

/-! ## Non-resident corporations and small returns, 162(2.1), (3), (4) -/

/-- (2.1): the non-resident corporation's late-filing penalty. -/
def nonResidentLate (computed : Cents) (daysLate : Nat) : Cents := max computed (max 100_00 (25_00 * min daysLate 100))

/-- (3): a 150(3) return not filed. -/
def representativeReturn (daysLate : Nat) : Cents := min (10_00 * daysLate) 50_00

/-- (4): an ownership certificate failure. -/
def ownershipCertificate (failed : Bool) : Cents := if failed then 50_00 else 0

/-! ## Missing information and identifiers, 162(5), (6) -/

structure Omission where
  /-- The information is about another person or partnership, and a reasonable effort was made to get it. -/
  aboutOther : Bool := false
  reasonableEffort : Bool := false
  /-- A Social Insurance Number missing from a return, applied for and not yet received. -/
  sinPending : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Omission.excused (o : Omission) : Bool := (o.aboutOther && o.reasonableEffort) || o.sinPending

/-- (5): $100 for each omission not excused. -/
def missingInformation (os : List Omission) : Cents := 100_00 * (os.filter (!·.excused)).length

structure Request where
  /-- The number requested is a U.S. federal taxpayer identifying number. -/
  usNumber : Bool := false
  /-- Days after the request that a number was applied for, and after its receipt that it was provided (none if
  never, or if the person already had one and did not give it). -/
  appliedAfter : Option Nat := none
  providedAfter : Option Nat := none
  deriving Repr, DecidableEq, Inhabited

def Request.excused (r : Request) : Bool :=
  match r.appliedAfter, r.providedAfter with
  | some a, some p => decide (a ≤ if r.usNumber then 90 else 15) && decide (p ≤ 15)
  | _, _ => false

/-- (6): $100 for each failure to provide a number on request. -/
def missingNumber (rs : List Request) : Cents := 100_00 * (rs.filter (!·.excused)).length

/-! ## SR&ED claim preparers, 162(5.1) to (5.3) -/

/-- (5.3) "claim preparer": paid to prepare or help, not an employee in the course of their duties. -/
def claimPreparer (acceptsConsideration employeeInDuties : Bool) : Bool := acceptsConsideration && !employeeInDuties

/-- (5.1): the penalty for a false statement or omission in the claim preparer information. -/
def preparerInformation (falseOrOmitted : Bool) : Cents := if falseOrOmitted then 1000_00 else 0

/-- (5.1), (5.2): who is jointly and severally liable: anyone who made or acquiesced in it, and the claim preparer
unless it exercised reasonable care. -/
inductive Party where
  | participant
  | preparer (dueDiligence : Bool)
  | other
  deriving Repr, DecidableEq, Inhabited

def Party.liable : Party → Bool
  | .participant => true
  | .preparer d => !d
  | .other => false

/-! ## Information returns, 162(7.01), (7.02), (7.1) to (7.4) -/

/-- (7.01): the daily rate by the number of returns. -/
def dailyRate (returns : Nat) : Cents :=
  if returns ≤ 50 then 10_00 else if returns ≤ 500 then 15_00 else if returns ≤ 2500 then 25_00
  else if returns ≤ 10000 then 50_00 else 75_00

/-- (7.01): late information returns (not a registered charity). -/
def lateReturns (charity : Bool) (returns days : Nat) : Cents :=
  if charity || returns = 0 then 0 else max 100_00 (dailyRate returns * min days 100)

/-- (7.02): information returns not filed in the prescribed manner. -/
def wrongManner (charity : Bool) (returns : Nat) : Cents :=
  if charity || returns ≤ 5 then 0 else if returns ≤ 50 then 125_00 else if returns ≤ 250 then 250_00
  else if returns ≤ 500 then 500_00 else if returns ≤ 2500 then 1500_00 else 2500_00

/-- (7.1): a member's partnership information return, if 162(10) sets no penalty. -/
def partnershipReturn (penaltyUnder10 : Bool) (days : Nat) : Cents :=
  if penaltyUnder10 then 0 else max 100_00 (25_00 * min days 100)

/-- (7.2): a corporation not filing electronically. -/
def corporateElectronic (failed : Bool) : Cents := if failed then 1000_00 else 0

/-- (7.3): a tax preparer not filing electronically. -/
def taxPreparer (individualReturns corporationReturns : Nat) : Cents := 25_00 * individualReturns + 100_00 * corporationReturns

/-- (7.4): each failure under 160.5(2). -/
def underSection160_5 (failures : Nat) : Cents := 100_00 * failures

/-- (8): the further penalty for a repeated partnership failure after a demand. -/
def repeatedPartnership (penalty71 demand priorIn3 : Bool) (members months : Nat) : Cents :=
  if penalty71 && demand && priorIn3 then 100_00 * members * min months 24 else 0

/-- (8.1): the partnership penalties assessed as if the partnership were a corporation. -/
inductive Subsection where
  | s5 | s6 | s7 | s7_01 | s7_02 | s7_1 | s7_3 | s7_4 | s8 | s10 | other
  deriving Repr, DecidableEq, Inhabited

def assessedAsCorporation : Subsection → Bool
  | .other => false
  | _ => true

/-! ## Trusts and carrybacks, 162(10.4), (11) -/

/-- (10.4)(c): a beneficiary's deemed shares of the trust's 100. -/
def trustShares (interestValue allValue : Cents) : Nat := if allValue = 0 then 0 else 100 * interestValue / allValue

/-- (10.4)(d): the cost amount of each deemed share. -/
def shareCost (interestValue : Cents) (shares : Nat) : Cents := if shares = 0 then 0 else interestValue / shares

/-- (11): the unpaid tax for a late-filing penalty, before the specified future tax consequences. -/
def penaltyBase (taxBeforeCarrybacks paidByDue : Cents) : Cents := taxBeforeCarrybacks - paidByDue

theorem nonResident_ge (c : Cents) (d : Nat) : c ≤ nonResidentLate c d := Nat.le_max_left _ _

theorem representative_le (d : Nat) : representativeReturn d ≤ 50_00 := Nat.min_le_right _ _

theorem wrongManner_small (c : Bool) (n : Nat) (h : n ≤ 5) : wrongManner c n = 0 := by
  simp [wrongManner, h]

theorem charity_exempt (n d : Nat) : lateReturns true n d = 0 ∧ wrongManner true n = 0 := by
  simp [lateReturns, wrongManner]

theorem lateReturns_floor (n d : Nat) (h : 0 < n) : 100_00 ≤ lateReturns false n d := by
  have : n ≠ 0 := Nat.pos_iff_ne_zero.mp h
  simp only [lateReturns, Bool.false_or, this, decide_false, Bool.false_eq_true, ite_false]
  exact Nat.le_max_left _ _

theorem repeated_le (a b c : Bool) (m k : Nat) : repeatedPartnership a b c m k ≤ 100_00 * m * 24 := by
  unfold repeatedPartnership
  split
  · exact Nat.mul_le_mul_left _ (Nat.min_le_right _ _)
  · exact Nat.zero_le _

theorem diligent_preparer : (Party.preparer true).liable = false := rfl

def explain (charity : Bool) (returns days : Nat) : Finding :=
  ⟨decide (0 < lateReturns charity returns days),
    [⟨s!"The penalty for the late information returns is {formatCents (lateReturns charity returns days)}.",
      "ITA 162(7.01)"⟩], []⟩

end Canteen.ITA.InformationReturnPenalties
