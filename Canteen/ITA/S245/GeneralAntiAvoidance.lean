import Canteen.Core.Answer
import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 245: the general anti-avoidance rule

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-245.txt`):

**245(1) "tax benefit"** a reduction, avoidance or deferral of tax (or an increase in a refund), including under a treaty,
or a change in an amount that could later have that effect. **(2)** Where a transaction is an avoidance transaction,
the tax consequences are determined as is reasonable to deny the tax benefit. **(3)** A transaction that results (alone
or in a series) in a tax benefit is an avoidance transaction, unless it may reasonably be considered that obtaining the
benefit is not one of the main purposes for it. **(4)** (2) applies only where it may reasonably be considered that the
transaction results in (a) a misuse of the provisions of the Act, Regulations, Application Rules, a treaty or another
relevant enactment, or (b) an abuse having regard to them read as a whole. **(4.1)** A transaction (or series)
significantly lacking in economic substance tends to indicate misuse or abuse; **(4.2)** factors include (a) the
taxpayer's (and non-arm's length persons') opportunity for gain and risk of loss remaining all or substantially
unchanged (circular flows, offsetting positions, timing, accommodation parties), (b) the expected tax benefit exceeding
the expected non-tax return, and (c) the entire or almost entire purpose being the tax benefit. **(5)** Deductions may
be disallowed, amounts allocated or recharacterized, and other provisions' effects ignored.

**245(5.1)** Where (2) applies to a transaction not disclosed under 237.3 or 237.4, a penalty of (A + B) × 25% − C: A the
extra tax payable, B the reduction in amounts deemed paid on account of tax, C the 163(2) gross negligence penalty
attributable to it. **(5.2)** Not where it was reasonable to conclude, relying on published guidance or court decisions
on an identical or almost identical transaction, that (2) would not apply.

Each step is a judgment call (or a fact): the tax benefit and the amounts in (5.1) are given. The (4.2) factors inform
the economic substance finding, which informs the misuse or abuse finding; neither is computed from the other.
-/

namespace Canteen.ITA.GeneralAntiAvoidance

structure Facts where
  /-- 245(1): the tax benefit that would result (nil: none). -/
  taxBenefit : Cents
  /-- (3): it may reasonably be considered that obtaining the benefit is not one of the main purposes. -/
  notMainPurpose : Answer := .fact false
  /-- (4.2)(a), (b), (c): the economic substance factors. -/
  unchangedRisk : Bool := false
  benefitExceedsReturn : Bool := false
  entirelyTaxPurpose : Bool := false
  /-- (4.1): significantly lacking in economic substance. -/
  lacksSubstance : Answer := .fact false
  /-- (4)(a), (b): a misuse or an abuse. -/
  misuseOrAbuse : Answer
  /-- (5.1): disclosed under 237.3 or 237.4; (5.2) reasonable reliance on guidance or decisions. -/
  disclosed : Bool := false
  reliance : Answer := .fact false
  /-- (5.1) A, B, C. -/
  extraTax : Cents := 0
  lostCredits : Cents := 0
  grossNegligencePenalty : Cents := 0
  deriving Repr, Inhabited

/-- 245(3): an avoidance transaction. -/
def avoidance (f : Facts) : Bool := decide (0 < f.taxBenefit) && !f.notMainPurpose.value

/-- 245(2), (4): the rule applies. -/
def applies (f : Facts) : Bool := avoidance f && f.misuseOrAbuse.value

/-- (2), (5): the tax benefit denied. -/
def denied (f : Facts) : Cents := if applies f then f.taxBenefit else 0

/-- The number of (4.2) factors present. -/
def substanceFactors (f : Facts) : Nat :=
  (if f.unchangedRisk then 1 else 0) + (if f.benefitExceedsReturn then 1 else 0) + (if f.entirelyTaxPurpose then 1 else 0)

/-- 245(5.1), (5.2): the penalty. -/
def penalty (f : Facts) : Cents :=
  if applies f && !f.disclosed && !f.reliance.value then (f.extraTax + f.lostCredits) * 25 / 100 - f.grossNegligencePenalty else 0

def judgments (f : Facts) : List String :=
  mergeIds f.notMainPurpose.judgments (mergeIds f.lacksSubstance.judgments
    (mergeIds f.misuseOrAbuse.judgments (if f.disclosed then [] else f.reliance.judgments)))

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨applies f, [
    (if f.taxBenefit = 0 then ⟨"No tax benefit.", "ITA 245(1)"⟩
     else if f.notMainPurpose.value then ⟨"Obtaining the tax benefit was not one of the main purposes.", "ITA 245(3)"⟩
     else ⟨s!"An avoidance transaction, with a tax benefit of {c f.taxBenefit}.", "ITA 245(3)"⟩),
    ⟨s!"{substanceFactors f} of the three economic substance factors present; " ++
      (if f.lacksSubstance.value then "significantly lacking in economic substance." else "not significantly lacking in it."),
      "ITA 245(4.1), (4.2)"⟩,
    (if applies f then ⟨s!"A misuse or abuse: the {c f.taxBenefit} benefit is denied; a penalty of {c (penalty f)}.", "ITA 245(2), (4), (5.1)"⟩
     else ⟨"No misuse or abuse: the rule does not apply.", "ITA 245(4)"⟩)], judgments f⟩

/-! ## Truths -/

/-- No tax benefit, no avoidance transaction. -/
theorem no_benefit (f : Facts) (h : f.taxBenefit = 0) : applies f = false := by simp [applies, avoidance, h]

/-- (4): without a misuse or abuse, nothing is denied, however artificial. -/
theorem no_abuse (f : Facts) (h : f.misuseOrAbuse.value = false) : denied f = 0 := by
  simp [denied, applies, h]

/-- (5.1): a disclosed transaction bears no penalty. -/
theorem disclosed_none (f : Facts) (h : f.disclosed = true) : penalty f = 0 := by simp [penalty, h]

/-- (5.1): the penalty is at most a quarter of the extra tax and lost credits. -/
theorem penalty_le (f : Facts) : penalty f ≤ (f.extraTax + f.lostCredits) * 25 / 100 := by
  unfold penalty; split
  · exact Nat.sub_le _ _
  · exact Nat.zero_le _

end Canteen.ITA.GeneralAntiAvoidance
