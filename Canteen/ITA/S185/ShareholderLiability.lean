import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Shareholders' liability for Part III and III.1 tax, and returns under Parts III to VI.1: 183.2, 185, 185.2, 187,
# 191.4

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-183.2-185-185.2-187-191.4.txt`):

**185(1), (2)** The Minister assesses Part III tax on an 83(2), 130.1(4) or 131(1) election; the tax is payable
forthwith, with interest from the day of the election. **(3)** 152 and the penalty and appeal rules apply. **(4)** Each
shareholder receiving the dividend is jointly liable for the corporation's Part III tax in the proportion its dividend
is of the whole, **(5)** assessable after the last day for a 184(3) election. **(6)** A shareholder's payment discharges
its own liability to that extent; the corporation's payment discharges the shareholder's only by (A − B) × C ÷ D, A
being the corporation's Part III liability before the payment plus the payment, B its whole liability under the Act
before the payment, C the shareholder's dividend and D the whole dividend.

**185.2(1)** A resident corporation paying a taxable dividend (other than a capital gains dividend) files a Part III.1
return by its filing-due date. **(3) to (5)** A non-arm's length shareholder of a CCPC (or deposit insurance
corporation) receiving an eligible dividend that is part of an excessive eligible dividend designation is jointly
liable for the Part III.1 tax in the same proportion, assessable after the last day for a 185.1(2) election, with the
same discharge formula.

**183.2(1), 187(1), 191.4(1)** A corporation liable to Part IV.1 tax, to Part IV tax on a dividend received, or to Part
VI.1 tax (or that would be but for 191.3) files that Part's return by its Part I due date; **187(2)** unpaid Part IV
tax bears interest from its due date. **183.2(2), 187(3), 191.4(2), (3)** Part I's assessment, penalty, appeal and
collection rules (and, for Part VI.1, section 27) apply.

Liabilities, dividends and the facts are given.
-/

namespace Canteen.ITA.ShareholderLiability

open Canteen

/-! ## Joint liability, 185(4), 185.2(3) -/

/-- 185(4), 185.2(3): the shareholder's share of the tax: tax × its dividend ÷ the whole dividend. -/
def shareOfTax (tax received whole : Cents) : Cents := if whole = 0 then 0 else tax * received / whole

inductive Kind where
  /-- Part III: an excessive capital (or capital gains) dividend election. -/
  | partIII
  /-- Part III.1: an excessive eligible dividend designation, by a CCPC or deposit insurance corporation, to a
  shareholder not at arm's length (or not). -/
  | partIII1 (ccpcOrDic nonArmsLength : Bool)
  deriving Repr, DecidableEq, Inhabited

/-- Whether the shareholder is jointly liable at all. -/
def Kind.liable : Kind → Bool
  | .partIII => true
  | .partIII1 c n => c && n

def liability (k : Kind) (tax received whole : Cents) : Cents :=
  if k.liable then shareOfTax tax received whole else 0

/-! ## Discharge, 185(6), 185.2(5) -/

/-- (b): the part of the shareholder's liability a corporation's payment discharges: (A − B) × C ÷ D. -/
def dischargedByCorporation (partLiability payment wholeLiability received whole : Cents) : Cents :=
  if whole = 0 then 0 else (partLiability + payment - wholeLiability) * received / whole

/-- The shareholder's liability after its own payments (a) and the corporation's (b). -/
def remaining (share ownPaid corporationDischarge : Cents) : Cents := share - ownPaid - corporationDischarge

/-! ## Returns and interest, 183.2, 185(2), 185.2(1), 187, 191.4 -/

inductive Part where
  /-- 185.2(1): a resident corporation paying a taxable dividend other than a capital gains dividend. -/
  | iii1 (residentPayingTaxableDividend capitalGainsDividendOnly : Bool)
  /-- 187(1): liable to Part IV tax on a dividend received. -/
  | iv (liable : Bool)
  /-- 183.2(1): liable to Part IV.1 tax. -/
  | iv1 (liable : Bool)
  /-- 191.4(1): liable to Part VI.1 tax, or would be but for 191.3. -/
  | vi1 (liable butFor191_3 : Bool)
  deriving Repr, DecidableEq, Inhabited

def Part.returnRequired : Part → Bool
  | .iii1 r cg => r && !cg
  | .iv l | .iv1 l => l
  | .vi1 l b => l || b

/-- Each return is due on the Part I filing-due date (or the day the Part I return is due). -/
def returnDue (p : Part) (partIDue : Date) : Option Date := if p.returnRequired then some partIDue else none

/-- 185(2), 187(2): the days interest runs on unpaid tax: from the election day (Part III) or the due date (Part IV). -/
def interestDays (from_ paid : Date) : Nat := paid.toDays - from_.toDays

/-- 185(5), 185.2(4): the shareholder may be assessed after the last day for the corrective election. -/
def mayAssessShareholder (lastElectionDay today : Date) : Bool := lastElectionDay.before today

/-! ## Truths -/

private theorem mul_div_le (t r w : Nat) (h : r ≤ w) : t * r / w ≤ t :=
  Nat.div_le_of_le_mul (by rw [Nat.mul_comm w t]; exact Nat.mul_le_mul_left t h)

theorem share_le (t r w : Cents) (h : r ≤ w) : shareOfTax t r w ≤ t := by
  unfold shareOfTax; split
  · exact Nat.zero_le _
  · exact mul_div_le t r w h

theorem arms_length_not_liable (c : Bool) (t r w : Cents) : liability (.partIII1 c false) t r w = 0 := by
  simp [liability, Kind.liable]

theorem remaining_le (s o d : Cents) : remaining s o d ≤ s :=
  Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

def explain (k : Kind) (tax received whole : Cents) : Finding :=
  ⟨decide (0 < liability k tax received whole),
    [⟨s!"The shareholder is jointly liable for {formatCents (liability k tax received whole)}.",
      "ITA 185(4), 185.2(3)"⟩], []⟩

end Canteen.ITA.ShareholderLiability
