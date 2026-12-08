import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Debt forgiveness: the residual balance and directed persons' tax attributes, partnership members' deduction, the
# Minister's designations, partnership capital property, SIFT subsidiary trust debts, and assessing transfers:
# 80(14), (14.1), (15), (16), (18), 80.01(5.1), 80.04(12) to (14)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-80-14-18-80.01-5.1-80.04-12-14.txt`):

**80(14.1)** The *gross tax attributes of directed persons* are what 80(3) to (10) and (12) would apply if each directed
person settled a notional obligation, at that time, with a forgiven amount equal to the debtor's forgiven amounts in
the year so far, designating to the maximum under (5), (8), (9) and (10) and nothing under (11). **(14)** The *residual
balance* is that less (b) A for this settlement, (c) earlier A (net of C), and amounts moved to directed persons or
specified in 80.04 agreements, and (d) earlier B amounts used.

**80(15)** A partnership member may deduct up to the 80(13) amount it would include from a partnership settlement (the
partnership designating to the maximum); it is then treated as having settled its own obligation for that forgiven
amount at the end of the partnership's fiscal period (issued when and as the partnership's was, after any loss
restriction event the member had before joining). **(16)** If a debtor claims 61.2 or 61.3 without designating to the
maximum, the Minister may designate for it. **(18)** A partnership's (9) to (11) designation for a capital property is
capped at the excess of its adjusted cost base over its value.

**80.01(5.1)** A SIFT wind-up entity's debt from its subsidiary trust, settled for less on a wind-up distribution, is on
election settled for the debt's adjusted cost base (with unpaid interest included and not written off), just before
the distribution.

**80.04(12) to (14)** After an 80.04 agreement, the Minister may assess the debtor (or a partnership debtor's members,
for the transferee's years from the settlement or from when they joined, through tiers) at any time for the 80.04(10)
liability, as if under 152.

Balances, designations and amounts are given.
-/

namespace Canteen.ITA.ForgivenessRemnants

open Canteen

/-! ## Directed persons' attributes and the residual balance, 80(14), (14.1) -/

/-- (14.1): each directed person's attributes that (3) to (10) and (12) would apply against a notional forgiven amount
equal to the debtor's forgiven amounts in the year. -/
def grossTaxAttributes (forgivenInYear : Cents) (directedAttributes : List Cents) : Cents :=
  directedAttributes.foldl (fun a x => a + min forgivenInYear x) 0

/-- (14): the residual balance. -/
def residualBalance (gross aNow earlierNet transferred earlierB : Cents) : Cents :=
  gross - (aNow + earlierNet + transferred + earlierB)

/-! ## Partnership members, 80(15), (18) -/

/-- (15)(a): the member's deduction, at most the relevant limit. -/
def memberDeduction (claimed relevantLimit : Cents) : Cents := min claimed relevantLimit

/-- (15)(c)(ii): the member's own forgiven amount, at the end of the partnership's fiscal period. -/
def memberForgiven (deducted : Cents) : Cents := deducted

/-- (18): a partnership's designation against a capital property's adjusted cost base. -/
def partnershipCapitalDesignation (wanted acb value : Cents) : Cents := min wanted (acb - value)

/-! ## The Minister's designations, 80(16) -/

/-- (16): the designations used: the debtor's, or the maximum where it claims 61.2 or 61.3 short of the maximum. -/
def designations (debtors maximum : Cents) (claims61 : Bool) : Cents :=
  if claims61 && debtors < maximum then maximum else debtors

/-! ## SIFT subsidiary trust debts, 80.01(5.1) -/

/-- (5.1): the amount treated as paid on the subsidiary trust's debt. -/
def siftDebtPayment (paid acb unpaidInterestIncluded : Cents) (elected : Bool) : Cents :=
  if elected && paid < acb then acb + unpaidInterestIncluded else paid

/-! ## Assessing transfers, 80.04(12) to (14) -/

/-- (12)(b): whether a partnership member can be assessed for a transferee's year ending at `yearEnd` (days):
those ending at or after the settlement, or after the member joined if later. -/
def memberAssessable (yearEnd settlement joined : Int) : Bool := decide (max settlement joined ≤ yearEnd)

theorem gross_le (f : Cents) (xs : List Cents) : grossTaxAttributes f xs ≤ f * xs.length := by
  unfold grossTaxAttributes
  suffices h : ∀ a, xs.foldl (fun a x => a + min f x) a ≤ a + f * xs.length by simpa using h 0
  induction xs with
  | nil => intro a; simp
  | cons x xs ih =>
    intro a
    simp only [List.foldl, List.length_cons]
    refine Nat.le_trans (ih _) ?_
    rw [Nat.mul_succ, Nat.add_assoc, Nat.add_comm (f * xs.length) f]
    exact Nat.add_le_add_left (Nat.add_le_add_right (Nat.min_le_left _ _) _) _

theorem member_le (c l : Cents) : memberDeduction c l ≤ l := Nat.min_le_right _ _

theorem capital_le (w a v : Cents) : partnershipCapitalDesignation w a v ≤ a - v := Nat.min_le_right _ _

theorem minister_max (d m : Cents) (h : d < m) : designations d m true = m := by simp [designations, h]

def explain (gross aNow earlierNet transferred earlierB : Cents) : Finding :=
  ⟨decide (0 < residualBalance gross aNow earlierNet transferred earlierB),
    [⟨s!"Residual balance: {formatCents (residualBalance gross aNow earlierNet transferred earlierB)}.", "ITA 80(14), (14.1)"⟩],
    []⟩

end Canteen.ITA.ForgivenessRemnants
