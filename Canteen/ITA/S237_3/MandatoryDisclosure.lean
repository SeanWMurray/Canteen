import Canteen.Core.Answer
import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S245.GeneralAntiAvoidance

/-!
# Sections 237.3, 237.4 and 237.5: mandatory disclosure

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-237.3-237.4-237.5.txt`):

**237.3(1) "reportable transaction"** an avoidance transaction (one of whose main purposes, alone or in its series, is a
tax benefit) where (a) an advisor or promoter (or a non-arm's length person) is entitled to a fee based on the benefit,
contingent on it or refundable if it fails, or based on the number of participants; (b) an advisor or promoter obtains
confidential protection of the tax treatment; or (c) the taxpayer, or an advisor or promoter, has contractual protection
(insurance, indemnity or the like). **(2), (5)** The taxpayer, a person who entered into it for the taxpayer, and the
advisors and promoters with such fees, must file within 90 days of entering into (or committing to) it. **(8)** The
penalty for failing: (a) for the taxpayer or one who entered into it for the taxpayer, a corporation with $50 million or
more of assets: $2,000 a week, up to the greater of $100,000 and 25% of the tax benefit; anyone else: $500 a week, up to
the greater of $25,000 and 25% of it; (b) for an advisor or promoter (or a non-arm's length person): its fees, plus
$10,000, plus $1,000 a day up to $100,000; **(8.1)** for one in both (2)(b) and (d), the greater. **(11)** Not with due
diligence. **(15)** Less the tax shelter or flow-through share penalty for the same transaction. **(6)** While the
return is unfiled and the penalty unpaid, section 245 applies without its subsection (4): the benefit is denied without
a misuse or abuse.

**237.4** A *notifiable transaction* (one the same as or substantially similar to a transaction the Minister designates)
must be reported likewise, with the same penalties (**(12), (13)**).

**237.5** A *reporting corporation* (with audited financial statements, $50 million or more of assets at year end, and
a return to file) must report each *reportable uncertain tax treatment* (one whose uncertainty its financial statements
reflect); **(5)** failing, $2,000 a week, up to $100,000 for each; **(6)** not with due diligence.

The roles, weeks and days late, fees, assets and tax benefits are given. Amounts are in cents.
-/

namespace Canteen.ITA.MandatoryDisclosure

/-- 237.3(1) "reportable transaction": an avoidance transaction with a hallmark. -/
structure Hallmarks where
  /-- One of the main purposes is a tax benefit. Often a judgment call. -/
  mainPurpose : Answer
  /-- (a) a contingent or participant-based fee; (b) confidential protection; (c) contractual protection. -/
  contingentFee : Bool := false
  confidentialProtection : Bool := false
  contractualProtection : Bool := false
  deriving Repr, Inhabited

def Hallmarks.reportable (h : Hallmarks) : Bool :=
  h.mainPurpose.value && (h.contingentFee || h.confidentialProtection || h.contractualProtection)

inductive Role where
  /-- 237.3(2)(a), (b): the taxpayer, or one who entered into the transaction for it. -/
  | taxpayer
  /-- (2)(c), (d): an advisor or promoter, or a person not at arm's length with one. -/
  | advisor
  /-- (8.1): both (2)(b) and (d). -/
  | both
  deriving Repr, DecidableEq, Inhabited

structure Failure where
  role : Role
  /-- (8)(a)(i): a corporation with $50 million or more of assets (carrying value) at its last year end. -/
  largeCorporation : Bool := false
  weeksLate : Nat := 0
  daysLate : Nat := 0
  taxBenefit : Cents := 0
  fees : Cents := 0
  /-- (11): due diligence. -/
  dueDiligence : Bool := false
  /-- (15): the 237.1(7.4) or 66(12.74) penalty for the same transaction. -/
  otherPenalty : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (8)(a): the taxpayer's penalty. -/
def taxpayerPenalty (f : Failure) : Cents :=
  if f.largeCorporation then min (200000 * f.weeksLate) (max 10000000 (f.taxBenefit / 4))
  else min (50000 * f.weeksLate) (max 2500000 (f.taxBenefit / 4))

/-- (8)(b): the advisor's penalty. -/
def advisorPenalty (f : Failure) : Cents := f.fees + 1000000 + min (100000 * f.daysLate) 10000000

/-- 237.3(8), (8.1), (11), (15); 237.4(12), (13). -/
def penalty (f : Failure) : Cents :=
  if f.dueDiligence then 0 else
    (match f.role with
      | .taxpayer => taxpayerPenalty f
      | .advisor => advisorPenalty f
      | .both => max (taxpayerPenalty f) (advisorPenalty f)) - f.otherPenalty

/-- 237.3(6): with the return unfiled and the penalty unpaid, 245 applies without (4): no misuse or abuse needed. -/
def withoutAbuseTest (g : GeneralAntiAvoidance.Facts) (unfiledUnpaid : Bool) : GeneralAntiAvoidance.Facts :=
  if unfiledUnpaid then { g with misuseOrAbuse := .fact true } else g

/-- 237.5: a reporting corporation. -/
def reportingCorporation (financialStatements : Bool) (assets : Cents) (filesReturn : Bool) : Bool :=
  financialStatements && decide (5000000000 ≤ assets) && filesReturn

/-- 237.5(5), (6): the penalty for each uncertain tax treatment not reported. -/
def uncertainPenalty (weeksLate : Nat) (dueDiligence : Bool) : Cents :=
  if dueDiligence then 0 else min (200000 * weeksLate) 10000000

def explain (f : Failure) : Finding :=
  ⟨penalty f > 0, [⟨s!"Late {f.weeksLate} weeks ({f.daysLate} days): a penalty of {formatCents (penalty f)}.",
    "ITA 237.3(8), (8.1), (11), (15); 237.4(12), (13)"⟩], []⟩

/-! ## Truths -/

/-- (8)(a)(i): a large corporation's penalty never exceeds the greater of $100,000 and a quarter of the benefit. -/
theorem large_cap (f : Failure) (h : f.largeCorporation = true) : taxpayerPenalty f ≤ max 10000000 (f.taxBenefit / 4) := by
  simp only [taxpayerPenalty, h, ite_true]; exact Nat.min_le_right _ _

/-- (11): due diligence, no penalty. -/
theorem diligent (f : Failure) (h : f.dueDiligence = true) : penalty f = 0 := by simp [penalty, h]

/-- (8)(b)(iii): the daily part of an advisor's penalty is at most $100,000. -/
theorem advisor_le (f : Failure) : advisorPenalty f ≤ f.fees + 1000000 + 10000000 :=
  Nat.add_le_add_left (Nat.min_le_right _ _) _

/-- 237.3(6): an unfiled, unpaid reportable transaction loses the misuse or abuse test: an avoidance transaction is
enough for 245 to apply. -/
theorem no_abuse_test (g : GeneralAntiAvoidance.Facts) (h : GeneralAntiAvoidance.avoidance g = true) :
    GeneralAntiAvoidance.applies (withoutAbuseTest g true) = true := by
  simp [withoutAbuseTest, GeneralAntiAvoidance.applies, GeneralAntiAvoidance.avoidance] at h ⊢
  exact h

/-- 237.5(5): at most $100,000 for each treatment. -/
theorem uncertain_le (w : Nat) (d : Bool) : uncertainPenalty w d ≤ 10000000 := by
  unfold uncertainPenalty; split
  · exact Nat.zero_le _
  · exact Nat.min_le_right _ _

end Canteen.ITA.MandatoryDisclosure
