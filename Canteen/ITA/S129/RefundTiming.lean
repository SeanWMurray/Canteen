import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The rest of section 129: applying a dividend refund to other debts, interest on it, the 1981 non-CCPC relief, the
first year of the eligible and non-eligible refundable dividend tax accounts, and capital gains dividends

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-129-2-3.1-5-8.txt`):

**129(2)** Instead of refunding, the Minister may apply the dividend refund to another amount the corporation owes or
is about to owe under the Act, and notify it. **(2.1)** Interest at the prescribed rate is paid on a dividend refund
paid or applied, from the later of (a) 120 days after the end of the year and (b) 30 days after the return was filed,
unless it was filed on time, to the day the refund is paid or applied. **(2.2)** If the refund is later found to have
been less, the interest paid in excess of the interest on the right refund is an amount payable by the corporation as
of the time it was paid, which bears interest at the prescribed rate until paid and may be assessed at any time.

**129(3.1)** A private corporation other than a CCPC throughout a year beginning after November 12, 1981, that last
became a private corporation on or before that day, and that includes in income an amount for property disposed of
before November 13, 1981, under a written agreement made before then, or deemed disposed of later by 44(2) because of
an event in (b) to (d) of "proceeds of disposition" relating to a disposition before then, computes its refundable
amount as if it were a CCPC throughout the year, capped at what it would be if the disposition were its only income.

**129(5)** For the first year to which "eligible refundable dividend tax on hand" applies: (a) a corporation that was a
CCPC throughout the year and the preceding year, with no 89(11) election for either, starts with an eligible balance of
the lesser of (A) A − B, its refundable dividend tax on hand at the end of the preceding year less that year's dividend
refund, and (B) (C − D) × 38⅓%, C its general rate income pool at that time and D the eligible dividends paid in the
preceding year less excessive eligible dividend designations made in it; its non-eligible balance starts at (A) − (B)
(of the two clauses' amounts); (b) any other corporation starts with an eligible balance of A − B. **(5.1)** (5) applies,
with the necessary changes, for 87(2)(aa) to a predecessor in an amalgamation that has refundable dividend tax on hand
at the end of the year ended by 87(2)(a), where the new corporation's first year is one to which the eligible account
applies.

**129(7)** A capital gains dividend (131(1)) is not a taxable dividend for the section. **(8)** Expressions take their
section 125 meanings.

The Minister's choice under (2), the filing and due dates, the refund amounts, the prescribed rate and the
interest computed on a refund are given; 38⅓% is 115/300, rounded down. In (5)(a)(ii) the "amount determined under
clause (a)(i)(B)" is read as the lesser of the two clauses, so the two opening balances add up to A − B; the statute's
literal wording would subtract (C − D) × 38⅓% even where it exceeds A − B, which would give a nil non-eligible balance
(both readings agree whenever (B) ≤ (A)). (8) is recorded in the doc only.
-/

namespace Canteen.ITA.RefundTiming

/-- (2): of the refund, the part the Minister applies to another liability (never more than either). -/
def applied (refund liability : Cents) (ministerApplies : Bool) : Cents :=
  if ministerApplies then min refund liability else 0

/-- (2): the part actually paid out. -/
def paidOut (refund liability : Cents) (ministerApplies : Bool) : Cents :=
  refund - applied refund liability ministerApplies

/-- (2.1): the day interest starts, counting days from a fixed origin: 120 days after the year end, or, for a late
return, 30 days after filing if later. -/
def interestStart (yearEnd filed due : Nat) : Nat :=
  if filed ≤ due then yearEnd + 120 else max (yearEnd + 120) (filed + 30)

/-- (2.1): the number of days of interest up to the day the refund is paid or applied. -/
def interestDays (yearEnd filed due paidOn : Nat) : Nat :=
  paidOn - interestStart yearEnd filed due

/-- (2.2)(a): interest paid on a refund later found to be smaller, beyond the interest on the right refund; an amount
payable by the corporation from the day the interest was paid. -/
def interestOverpaid (interestPaid interestOnCorrect : Cents) : Cents := interestPaid - interestOnCorrect

/-- (3.1): the facts that bring a private non-CCPC into the relief. -/
structure Transitional where
  /-- The year begins after November 12, 1981. -/
  beginsAfter : Bool
  /-- It last became a private corporation on or before November 12, 1981. -/
  privateBefore : Bool
  /-- A private corporation other than a CCPC throughout the year. -/
  privateNotCcpc : Bool
  /-- The amount included is for property (a) disposed of before November 13, 1981, (b) under a written agreement made
  before then, or (c) deemed disposed of by 44(2) because of an event in (b) to (d) of "proceeds of disposition"
  relating to a disposition before then. -/
  oldDisposition : Bool
  deriving Repr, DecidableEq

/-- (3.1): whether the relief applies. -/
def Transitional.applies (t : Transitional) : Bool :=
  t.beginsAfter && t.privateBefore && t.privateNotCcpc && t.oldDisposition

/-- (3.1): the refundable amount: as a CCPC, capped at what it would be with the disposition as the only income;
otherwise the amount computed as a non-CCPC. -/
def refundable (t : Transitional) (asNonCcpc asCcpc onlyDisposition : Cents) : Cents :=
  if t.applies then min asCcpc onlyDisposition else asNonCcpc

/-- (5): the corporation's figures at the end of the year before the first year of the new accounts. -/
structure Prior where
  /-- A: refundable dividend tax on hand at the end of the preceding year. -/
  rdtoh : Cents
  /-- B: the dividend refund for the preceding year. -/
  refund : Cents
  /-- C: the general rate income pool at the end of the preceding year. -/
  grip : Cents
  /-- Eligible dividends paid in the preceding year. -/
  eligiblePaid : Cents
  /-- Excessive eligible dividend designations made in the preceding year. -/
  excessive : Cents
  /-- A CCPC throughout the year and the preceding year. -/
  ccpcThroughout : Bool
  /-- An 89(11) election applies to the year or the preceding year. -/
  election8911 : Bool
  deriving Repr, DecidableEq

/-- (5)(a)(i)(A): A − B. -/
def Prior.clauseA (p : Prior) : Cents := p.rdtoh - p.refund

/-- (5)(a)(i)(B): (C − D) × 38⅓%, D the eligible dividends less excessive designations. -/
def Prior.clauseB (p : Prior) : Cents := (p.grip - (p.eligiblePaid - p.excessive)) * 115 / 300

/-- Whether (5)(a) applies, rather than (5)(b). -/
def Prior.paraA (p : Prior) : Bool := p.ccpcThroughout && !p.election8911

/-- (5): the opening eligible refundable dividend tax on hand. -/
def openingEligible (p : Prior) : Cents := if p.paraA then min p.clauseA p.clauseB else p.clauseA

/-- (5)(a)(ii): the opening non-eligible refundable dividend tax on hand; (5)(b) sets none, so the ordinary
definition applies (`none`). -/
def openingNonEligible (p : Prior) : Option Cents :=
  if p.paraA then some (p.clauseA - min p.clauseA p.clauseB) else none

/-- (5.1): whether (5) applies to a predecessor's year ended by 87(2)(a). -/
def amalgamationApplies (predecessor hasRdtoh newFirstYearUnderNewRules : Bool) : Bool :=
  predecessor && hasRdtoh && newFirstYearUnderNewRules

/-- A dividend paid, for (7). -/
structure Dividend where
  amount : Cents
  taxable : Bool := true
  /-- A capital gains dividend within 131(1). -/
  capitalGains : Bool := false
  deriving Repr, DecidableEq

/-- (7): the taxable dividends counted for section 129. -/
def counted (ds : List Dividend) : Cents :=
  ((ds.filter (fun d => d.taxable && !d.capitalGains)).map (·.amount)).sum

private theorem minSub (a b : Nat) : min a b + (a - min a b) = a := by omega

/-- (2): what is applied and what is paid out add up to the refund. -/
theorem applied_add_paid (r l : Cents) (m : Bool) : applied r l m + paidOut r l m = r := by
  unfold paidOut applied; cases m <;> simp
  exact minSub r l

/-- (2.1): interest never starts before 120 days after the year end. -/
theorem start_after_120 (yearEnd filed due : Nat) : yearEnd + 120 ≤ interestStart yearEnd filed due := by
  unfold interestStart; split <;> omega

/-- (2.1): a return filed on time starts interest at 120 days, however late within the deadline. -/
theorem on_time_120 (yearEnd filed due : Nat) (h : filed ≤ due) : interestStart yearEnd filed due = yearEnd + 120 := by
  simp [interestStart, h]

/-- (5)(a): the two opening balances add up to A − B. -/
theorem opening_split (p : Prior) (h : p.paraA = true) :
    openingEligible p + (openingNonEligible p).getD 0 = p.clauseA := by
  simp only [openingEligible, openingNonEligible, h, ↓reduceIte, Option.getD_some]
  exact minSub p.clauseA p.clauseB

/-- (5): the opening eligible balance never exceeds A − B. -/
theorem eligible_le (p : Prior) : openingEligible p ≤ p.clauseA := by
  unfold openingEligible; split
  · exact Nat.min_le_left _ _
  · exact Nat.le_refl _

/-- (3.1): the relief never gives more than the disposition alone would. -/
theorem relief_capped (t : Transitional) (a b c : Cents) (h : t.applies = true) : refundable t a b c ≤ c := by
  simp only [refundable, h, ↓reduceIte]; exact Nat.min_le_right _ _

/-- (7): a capital gains dividend adds nothing. -/
theorem capital_gains_nil (d : Dividend) (ds : List Dividend) (h : d.capitalGains = true) :
    counted (d :: ds) = counted ds := by
  simp [counted, h]

def explain (p : Prior) : Finding :=
  ⟨p.paraA,
    [⟨s!"A − B, refundable dividend tax on hand less the dividend refund: {p.clauseA}.", "ITA 129(5)(a)(i)(A)"⟩,
     ⟨s!"(C − D) × 38⅓%: {p.clauseB}.", "ITA 129(5)(a)(i)(B)"⟩,
     ⟨s!"Opening eligible refundable dividend tax on hand: {openingEligible p}.", "ITA 129(5)"⟩,
     ⟨s!"Opening non-eligible refundable dividend tax on hand: {(openingNonEligible p).getD 0}.", "ITA 129(5)(a)(ii)"⟩], []⟩

end Canteen.ITA.RefundTiming
