import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S163.FalseStatements

/-!
# Third-party civil penalties: planners, valuators and preparers: 163.2

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-163.2.txt`):

**163.2(1)** *Culpable conduct* is conduct tantamount to intentional, indifferent to compliance, or in wilful, reckless
or wanton disregard of the law. A *planning activity* is organizing, or selling or promoting interests in, an
arrangement, entity, plan, property or scheme; a *valuation activity* is determining a value. *Gross entitlements* (for
planning and valuation) and *gross compensation* (for a statement) are all amounts the person or a non-arm's length
person is entitled to, absolutely or contingently. An *excluded activity* is promoting or selling a tax shelter,
flow-through share offering or tax-motivated arrangement, or taking consideration for it.

**(2), (3)** The planner penalty: a person who makes, participates in or causes a statement it knows (or but for
culpable conduct would know) is false and could be used by another for a purpose of the Act pays the greater of $1,000
and its gross entitlements (planning or valuation), otherwise $1,000. **(4), (5)** The preparer penalty: a person who
makes or assents or acquiesces in a false statement to or for another pays the greater of $1,000 and the lesser of the
other's 163(2) penalty (as if it had known) and $100,000 plus its gross compensation. **(6), (7)** An advisor relying in
good faith on the client's information is not culpable for that alone (except in an excluded activity). **(8)** False
statements in planning for one arrangement (or valuing one property) are one statement. **(9)** Clerical and
secretarial services (not bookkeeping) are not participation. **(10), (11)** A value outside the prescribed percentages
of fair market value is deemed culpably false unless shown reasonable and in good faith. **(12)** Later assessments on
greater entitlements are separate penalties, and earlier penalties come out of entitlements and compensation. **(13)**
Vacated assessments are void. **(14)** For both penalties on the same statement, the greater total. **(15)** An employee
(other than a specified employee or one in an excluded activity) of the other person is not liable, its conduct being
the employer's.

The other person's 163(2) penalty, the entitlements, the compensation and the prescribed percentages are given.
-/

namespace Canteen.ITA.ThirdPartyPenalties

open Canteen

/-! ## Liability, 163.2(1), (2), (4), (6), (7), (9), (15) -/

inductive Conduct where
  | knowing | tantamountToIntentional | indifferent | wilfulDisregard | goodFaithReliance | negligent
  deriving Repr, DecidableEq, Inhabited

/-- Knowledge, or culpable conduct: (6) good-faith reliance on the client's information is not culpable (unless in an
excluded activity, (7)). -/
def Conduct.culpable (excludedActivity : Bool) : Conduct → Bool
  | .knowing | .tantamountToIntentional | .indifferent | .wilfulDisregard => true
  | .goodFaithReliance => excludedActivity
  | .negligent => false

inductive Role where
  | maker | participant | supervisorWhoKnew
  /-- (9): clerical or secretarial services (bookkeeping is not clerical). -/
  | clerical
  /-- (15): an employee of the other person, and whether a specified employee or in an excluded activity. -/
  | clientEmployee (specifiedOrExcluded : Bool)
  deriving Repr, DecidableEq, Inhabited

def Role.liable : Role → Bool
  | .clerical => false
  | .clientEmployee s => s
  | _ => true

def liable (r : Role) (c : Conduct) (excludedActivity falseStatement usableByAnother : Bool) : Bool :=
  r.liable && c.culpable excludedActivity && falseStatement && usableByAnother

/-! ## Amounts, 163.2(3), (5), (12)(b), (c), (14) -/

/-- (3), (12)(b): the planner penalty: the greater of $1,000 and the gross entitlements (less penalties already
assessed on them) for planning or valuation; otherwise $1,000. -/
def plannerPenalty (planningOrValuation : Bool) (grossEntitlements earlierPenalties : Cents) : Cents :=
  if planningOrValuation then max 1000_00 (grossEntitlements - earlierPenalties) else 1000_00

/-- (5), (12)(c): the preparer penalty: the greater of $1,000 and the lesser of the other person's 163(2) penalty and
$100,000 plus gross compensation (less penalties already assessed). -/
def preparerPenalty (otherPenalty grossCompensation earlierPenalties : Cents) : Cents :=
  max 1000_00 (min otherPenalty (100000_00 + (grossCompensation - earlierPenalties)))

/-- (5)(b)(i): the other person's 163(2) penalty, from its understatement of tax and overclaimed credits. -/
def otherPenalty (taxAttributable overclaimed : Cents) : Cents :=
  FalseStatements.grossNegligencePenalty taxAttributable overclaimed

/-- (14): liable under both, the greater of the totals. -/
def combined (planner preparer : List Cents) : Cents := max planner.sum preparer.sum

/-- (12)(a): a later assessment on greater entitlements is a separate penalty for the increase. -/
def laterAssessment (earlierEntitlements laterEntitlements : Cents) : Option Cents :=
  if earlierEntitlements < laterEntitlements then some (laterEntitlements - earlierEntitlements) else none

/-! ## One statement, 163.2(8) -/

/-- (8): statements grouped by arrangement (or property valued): the number of planner penalties. -/
def statementCount (arrangements : List String) : Nat := arrangements.eraseDups.length

/-! ## Valuations, 163.2(10), (11) -/

/-- (10): a stated value below the low or above the high prescribed percentage of fair market value is deemed false
(unless (11) shown reasonable and in good faith). -/
def valuationDeemedFalse (stated fmv lowBp highBp : Nat) (reasonableGoodFaith : Bool) : Bool :=
  !reasonableGoodFaith && (decide (stated * 10000 < fmv * lowBp) || decide (fmv * highBp < stated * 10000))

theorem planner_floor (p : Bool) (g e : Cents) : 1000_00 ≤ plannerPenalty p g e := by
  unfold plannerPenalty; split
  · exact Nat.le_max_left _ _
  · exact Nat.le_refl _

theorem preparer_floor (o g e : Cents) : 1000_00 ≤ preparerPenalty o g e := Nat.le_max_left _ _

theorem clerical_not_liable (c : Conduct) (x f u : Bool) : liable .clerical c x f u = false := by
  simp [liable, Role.liable]

def explain (otherPen grossComp : Cents) : Finding :=
  ⟨true, [⟨s!"The preparer penalty is {formatCents (preparerPenalty otherPen grossComp 0)}.", "ITA 163.2(4), (5)"⟩], []⟩

end Canteen.ITA.ThirdPartyPenalties
