import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The rest of section 89: capital dividend account resets, life insurance grandfathering, simultaneous dividends, the
2006 opening general rate income pool, revoking the 89(11) election, late designations, and deposit insurance
corporations

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-89-1.01-3-7-12-15.txt`):

**89(1.01)** The 138(12) definitions apply to the section. **(1.1)** A corporation that was a private corporation
controlled by non-residents and becomes a CCPC after March 31, 1977 (other than by a shareholder's change of residence)
deducts, at and after that time, its capital dividend account immediately before. **(1.2)** A corporation that ceases to
be exempt from Part I tax after November 26, 1987 deducts, at and after that time, its capital dividend account
(computed without (1.2)) immediately after. **(2)** (a) A corporation that was a beneficiary under a life insurance policy on
June 28, 1982 is deemed not to have been one then if, after December 1, 1982, a prescribed premium was paid or a
prescribed increase made in a death benefit; (b) a corporation that becomes a beneficiary on an 87(1) amalgamation or 88(1)
winding-up is deemed a beneficiary throughout its predecessor's or subsidiary's period. **(3)** Dividends that become
payable at the same time on more than one class are deemed, for 83, 84 and 88, payable at different times in the order
designated by the corporation by its filing-due date for the year, or otherwise by the Minister.

**89(7)** A corporation that was (or, but for an 89(11) election, would have been) a CCPC throughout its first taxation
year including any part of January 1, 2006 has a general rate income pool at the end of the preceding year of the
greater of nil and A − B: A is (a) 63% of its full rate taxable income for years ending after 2000 and before 2004, (b) 63%
of its full rate taxable income (read without 123.4(1)(a)(i) and (ii)) for years ending after 2003 and before 2006, both
before specified future tax consequences, and (c) its 112(1) deductions for those years on dividends from connected
corporations reasonably attributable to such amounts of the payer; B is the taxable dividends it paid in those years.

**89(12)** A notice in prescribed form filed by the filing-due date for a year revokes an 89(11) election as of the end of
the year. **(13)** After a revocation, a later election or revocation is invalid unless the Minister consents in writing and
the corporation complies with the Minister's conditions. **(14.1)** If the Minister considers it just and equitable, an
89(14) designation made within three years after it was due is deemed made on time; **(14.2)** within six years, where the
need arises from (a)(iii) of "eligible refundable dividend tax on hand" in 129(4). **(15)** For 87(2)(vv) and (ww) (and 88(1)(e.2))
and the account rules, a corporation is a deposit insurance corporation if it would be under 137.1(5) read without its
paragraph (b) and without 137.1(5.1).

Control, residence, exemption, the prescribed premium or increase, the designated order, full rate taxable income,
the attributable 112(1) deductions, the Minister's consent and opinion, and the deposit insurance test are given;
63% is rounded down. (1.01) is recorded in the doc only.
-/

namespace Canteen.ITA.AccountResets

/-- (1.1), (1.2): what triggers a reset of the capital dividend account. -/
inductive Reset where
  /-- (1.1): a formerly non-resident-controlled private corporation becoming a CCPC, not by a shareholder's move. -/
  | becomesCcpc (shareholderMoved : Bool)
  /-- (1.2): ceasing to be exempt from Part I tax. -/
  | ceasesExempt
  deriving Repr, DecidableEq

/-- (1.1), (1.2): the capital dividend account just after the time, given the balance immediately before and the
additions at the time itself (which (1.2) counts in the amount deducted). -/
def afterReset (r : Reset) (before atTime : Cents) : Cents :=
  match r with
  | .becomesCcpc true => before + atTime
  | .becomesCcpc false => atTime
  | .ceasesExempt => 0

/-- (2)(a): whether a policy held on June 28, 1982 keeps its grandfathered status. -/
def grandfathered (heldJune1982 prescribedPremiumOrIncreaseAfter : Bool) : Bool :=
  heldJune1982 && !prescribedPremiumOrIncreaseAfter

/-- (2)(b): the start of a successor's period as beneficiary (days from a fixed origin): the predecessor's or
subsidiary's start, if the successor became one on an 87(1) amalgamation or 88(1) winding-up. -/
def beneficiarySince (own : Nat) (predecessor : Option Nat) : Nat := predecessor.getD own

/-- (3): the order dividends payable at the same time are deemed payable in: the corporation's designation if made by
the filing-due date, otherwise the Minister's. -/
def payableOrder (designated : Option (List String)) (designatedOn due : Nat) (minister : List String) : List String :=
  match designated with
  | some o => if designatedOn ≤ due then o else minister
  | none => minister

/-- (7): the figures for the 2006 opening pool. -/
structure Opening2006 where
  /-- A CCPC (or would have been, but for 89(11)) throughout the first year including any part of January 1, 2006. -/
  ccpcThroughout : Bool
  /-- (a): full rate taxable income for years ending after 2000 and before 2004. -/
  fullRate01to03 : Cents
  /-- (b): full rate taxable income (without 123.4(1)(a)(i) and (ii)) for years ending after 2003 and before 2006. -/
  fullRate04to05 : Cents
  /-- (c): 112(1) deductions on connected dividends attributable to such amounts. -/
  connected : Cents
  /-- B: taxable dividends paid in those years. -/
  dividendsPaid : Cents
  deriving Repr, DecidableEq

/-- (7): A. -/
def Opening2006.a (o : Opening2006) : Cents := o.fullRate01to03 * 63 / 100 + o.fullRate04to05 * 63 / 100 + o.connected

/-- (7): the opening general rate income pool, or `none` where (7) does not apply. -/
def Opening2006.pool (o : Opening2006) : Option Cents :=
  if o.ccpcThroughout then some (o.a - o.dividendsPaid) else none

/-- (12), (13): an election or revocation event, in order. -/
structure Change where
  /-- A revocation (otherwise an election). -/
  revocation : Bool
  filedOn : Nat
  dueDate : Nat
  ministerConsents : Bool := false
  conditionsMet : Bool := false
  deriving Repr, DecidableEq

/-- (12), (13): whether each change is valid, given whether an earlier valid revocation exists. A revocation must be
filed by the filing-due date. -/
def validity : Bool → List Change → List Bool
  | _, [] => []
  | revoked, c :: cs =>
    let ok := (!c.revocation || c.filedOn ≤ c.dueDate) && (!revoked || (c.ministerConsents && c.conditionsMet))
    ok :: validity (revoked || (ok && c.revocation)) cs

/-- (14.1), (14.2): whether a late 89(14) designation is deemed made on time. -/
def lateDesignationOk (daysLate : Nat) (justAndEquitable fromErdtohA3 : Bool) : Bool :=
  daysLate = 0 || (justAndEquitable && daysLate < (if fromErdtohA3 then 6 else 3) * 365)

/-- (15): the deposit insurance test as (15) reads it: 137.1(5) without paragraph (b), and without 137.1(5.1). -/
def depositInsurance (meetsWithoutParaB : Bool) : Bool := meetsWithoutParaB

/-- (1.1): a CCPC by a shareholder's move keeps its balance; otherwise only additions at the time remain. -/
theorem ccpc_reset (before atTime : Cents) : afterReset (.becomesCcpc false) before atTime = atTime := rfl

/-- (1.2): the account is nil just after ceasing to be exempt. -/
theorem exempt_nil (before atTime : Cents) : afterReset .ceasesExempt before atTime = 0 := rfl

/-- (7): the opening pool never exceeds A. -/
theorem pool_le_a (o : Opening2006) (x : Cents) (h : o.pool = some x) : x ≤ o.a := by
  unfold Opening2006.pool at h; split at h
  · cases h; exact Nat.sub_le _ _
  · cases h

/-- (13): after a valid revocation, a change without the Minister's consent is invalid. -/
theorem no_consent_invalid (c : Change) (cs : List Change) (h : c.ministerConsents = false) :
    (validity true (c :: cs)).head? = some false := by
  simp [validity, h]

/-- (12): a late revocation is never valid. -/
theorem late_revocation (r : Bool) (c : Change) (cs : List Change) (h1 : c.revocation = true) (h2 : c.dueDate < c.filedOn) :
    (validity r (c :: cs)).head? = some false := by
  have : ¬ c.filedOn ≤ c.dueDate := by omega
  simp [validity, h1, this]

/-- (14.1): three years or more late is never deemed on time outside (14.2). -/
theorem three_years (d : Nat) (j : Bool) (h : 3 * 365 ≤ d) : lateDesignationOk d j false = false := by
  unfold lateDesignationOk
  have h1 : (d = 0) = False := by simp; omega
  have h2 : ¬ d < 3 * 365 := by omega
  simp [h1, h2]

def explain (o : Opening2006) : Finding :=
  ⟨o.ccpcThroughout,
    [⟨s!"63% of 2001-2003 full rate taxable income: {o.fullRate01to03 * 63 / 100}.", "ITA 89(7) A(a)"⟩,
     ⟨s!"63% of 2004-2005 full rate taxable income: {o.fullRate04to05 * 63 / 100}.", "ITA 89(7) A(b)"⟩,
     ⟨s!"Connected 112(1) deductions: {o.connected}.", "ITA 89(7) A(c)"⟩,
     ⟨s!"Less taxable dividends paid: {o.dividendsPaid}.", "ITA 89(7) B"⟩,
     ⟨s!"Opening general rate income pool: {o.pool.getD 0}.", "ITA 89(7)"⟩], []⟩

end Canteen.ITA.AccountResets
