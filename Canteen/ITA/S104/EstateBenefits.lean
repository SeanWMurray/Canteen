import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Pension, DPSP and death benefits flowing through an estate, and limits on the trust deduction (104(7.02) to (7.2), (27) to (28))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-104-7.02-7.2-27-28.txt`):

**104(27)** When a resident graduated rate estate receives a pension or foreign retirement benefit and designates a
beneficiary's share of it (included in the beneficiary's income under 104(13), not designated to another): (c) a life
annuity pension payment shared with a surviving spouse is pension income for the 118(3) credit; (d) a lump sum (not
surplus) from an RPP because of the death to a surviving spouse, or an amount that would have been an eligible amount
under 60(j), is an eligible amount for 60(j) (rollover to an RRSP); (e) a lump sum from an RPP is, for 60(l), a refund of
premiums-like amount of (i) a dependent infirm child or grandchild, or (ii) a child or grandchild under 18.
**(27.1)** The lump-sum DPSP amount an estate receives on an employee's death, included in a surviving spouse's income
and designated, is an eligible amount for 60(j). **(28)** A death benefit received by the estate for the deceased's
service, to the extent payable to a beneficiary, is the beneficiary's (for the $10,000 exclusion) and not the estate's.
**104(7.02)** An estate deducts nothing under 104(6) for a payment that is a gift credited to the deceased under 118.1.
**(7.1)** A non-personal trust whose terms aim to give a beneficiary a larger share of capital than of income deducts
nothing under 104(6)(b). **(7.2)** Disposing of a right or interest acquired mainly to avoid (7.1) includes the
proceeds over its cost amount in income.

104(7.01) (trusts deemed resident by 94(3)) is not encoded. Who the beneficiary is, the kind of benefit and the purposes
are facts.
-/

namespace Canteen.ITA.EstateBenefits

open Canteen

inductive Benefit where
  /-- A life annuity payment from a pension plan (118(7) pension income (a)(i)). -/
  | pensionAnnuity
  /-- A single amount from an RPP because of the death, without surplus. -/
  | rppLumpSum
  /-- A lump sum from a DPSP because of the death of an employee member. -/
  | dpspLumpSum
  /-- A death benefit for the deceased's service. -/
  | deathBenefit
  | other
  deriving Repr, DecidableEq, Inhabited

inductive Beneficiary where
  | spouse | dependentInfirmChild | minorChild | other
  deriving Repr, DecidableEq, Inhabited

/-- What the designated share becomes in the beneficiary's hands. -/
inductive Treatment where
  | pensionIncomeCredit
  | rrspRollover60j
  | rollover60l
  | minorAnnuity60l
  | deathBenefitExclusion
  | ordinary
  deriving Repr, DecidableEq, Inhabited

/-- 104(27), (27.1), (28): the treatment of the designated share (resident graduated rate estate, designated). -/
def treatment (b : Benefit) (who : Beneficiary) : Treatment :=
  match b, who with
  | .pensionAnnuity, .spouse => .pensionIncomeCredit
  | .rppLumpSum, .spouse => .rrspRollover60j
  | .rppLumpSum, .dependentInfirmChild => .rollover60l
  | .rppLumpSum, .minorChild => .minorAnnuity60l
  | .dpspLumpSum, .spouse => .rrspRollover60j
  | .deathBenefit, _ => .deathBenefitExclusion
  | _, _ => .ordinary

/-- The rules apply only to a resident graduated rate estate that designates the share. -/
def applies (residentGre designated : Bool) (b : Benefit) (who : Beneficiary) : Treatment :=
  if (residentGre && designated) || b = .deathBenefit then treatment b who else .ordinary

/-- 104(7.02): the 104(6) deduction after removing payments that are gifts credited to the deceased. -/
def deduction7_02 (otherwise giftsCredited : Cents) : Cents := otherwise - giftsCredited

/-- 104(7.1): the 104(6)(b) deduction of a trust. -/
def deduction7_1 (personalTrust disproportionatePurpose : Bool) (otherwise : Cents) : Cents :=
  if !personalTrust && disproportionatePurpose then 0 else otherwise

/-- 104(7.2): the inclusion on disposing of an interest acquired to avoid (7.1). -/
def inclusion7_2 (avoidancePurpose exercised : Bool) (proceeds costAmount : Cents) : Cents :=
  if avoidancePurpose && !exercised then proceeds - costAmount else 0

def explain (gre designated : Bool) (b : Benefit) (who : Beneficiary) : Finding :=
  ⟨applies gre designated b who ≠ .ordinary,
    [⟨s!"Treatment of the beneficiary's share: {repr (applies gre designated b who)}.", "ITA 104(27), (27.1), (28)"⟩],
    ["the kind of benefit", "the beneficiary's relationship and dependency", "the estate's designation"]⟩

/-! ## Truths -/

/-- A spouse's share of an RPP lump sum can be rolled into an RRSP. -/
theorem spouse_rollover : applies true true .rppLumpSum .spouse = .rrspRollover60j := rfl

/-- Without the designation, only a death benefit flows through. -/
theorem undesignated (b : Benefit) (who : Beneficiary) (h : b ≠ .deathBenefit) :
    applies true false b who = .ordinary := by simp [applies, h]

/-- A death benefit flows to the beneficiary regardless. -/
theorem death_benefit (g d : Bool) (who : Beneficiary) : applies g d .deathBenefit who = .deathBenefitExclusion := by
  simp [applies, treatment]

/-- A personal trust is never caught by 104(7.1). -/
theorem personal_trust (p : Bool) (x : Cents) : deduction7_1 true p x = x := by simp [deduction7_1]

/-- Gifts credited to the deceased only reduce the estate's deduction. -/
theorem gifts_reduce (x g : Cents) : deduction7_02 x g ≤ x := Nat.sub_le _ _

/-- `explain` concludes a special treatment exactly when there is one. -/
theorem explain_sound (g d : Bool) (b : Benefit) (who : Beneficiary) :
    (explain g d b who).conclusion = decide (applies g d b who ≠ .ordinary) := rfl

end Canteen.ITA.EstateBenefits
