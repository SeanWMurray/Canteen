import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Pooled registered pension plans: contributions, distributions, death and transfers (147.5(8), (10), (11), (13) to (22))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-147.5-tax.txt`):

**147.5(8)** A PRPP trust pays no Part I tax except on business income. **(10)** An employer deducts contributions for
its employees made in the year or within 120 days after it, under the plan as registered, for periods before the year
end, not deducted before. **(11)** A member's contribution is deemed an RRSP premium (for 60(j), (j.1), (l), 146 other
than (8.3) to (8.7), the Home Buyers' and Lifelong Learning Plans, and Parts X.1 and X.5). **(13)** A member includes
distributions from their account (other than transfers under (22) and distributions after death); an employer includes
returns of its contributions. **(14)** On death without a successor member, the account's value at death less the
distributions to a qualifying survivor is deemed distributed to the member immediately before death. **(15)** A
successor member takes over the account as their own. **(16)** A qualifying survivor includes what is distributed to
them, except transfers under (22). **(18)** Anyone else includes a distribution on death less an amount the
administrator designates, up to the distribution and the value at death not already designated or paid to qualifying
survivors. **(19)** The deceased may deduct, once the account is paid out, the amounts taxed on account of the death
less the distributions after death (a post-death loss). **(21)**, **(22)** A single amount transferred directly for the
member, a spouse on breakdown, or a surviving spouse to their PRPP account, another PRPP, an RPP, RRSP or RRIF, or for a
qualifying annuity or an ALDA, is not income and not deductible.

Registration, revocation and the exempt-income contribution rules ((2) to (7), (9), (12), (20), (23) to (35)) are not
encoded. Values and who is a qualifying survivor or successor member are facts.
-/

namespace Canteen.ITA.PooledPension

open Canteen

/-- 147.5(10). -/
def employerDeduction (paid : Cents) (conforming deductedBefore : Bool) : Cents :=
  if conforming && !deductedBefore then paid else 0

/-- 147.5(11): a member's contribution counts as an RRSP premium. -/
def rrspPremium (memberContribution : Cents) : Cents := memberContribution

/-- 147.5(14): the deemed distribution on death without a successor member. -/
def deemedOnDeath (successor : Bool) (fmvAtDeath toSurvivors : Cents) : Cents :=
  if successor then 0 else fmvAtDeath - toSurvivors

/-- 147.5(18): the most the administrator may designate on a distribution to a non-survivor. -/
def maxDesignation (distribution fmvAtDeath priorDesignated toSurvivors : Cents) : Cents :=
  min distribution (fmvAtDeath - (priorDesignated + toSurvivors))

/-- 147.5(18): the non-survivor's inclusion, A − B. -/
def nonSurvivorInclusion (distribution designated : Cents) : Cents := distribution - designated

/-- 147.5(19): the post-death deduction, A − B. -/
def postDeathDeduction (taxedOnDeath distributedAfter : Cents) : Cents := taxedOnDeath - distributedAfter

inductive Recipient where
  | member | spouseOnBreakdown | survivingSpouse | other
  deriving Repr, DecidableEq, Inhabited

inductive Dest where
  | prpp | rpp | rrsp | rrif | qualifyingAnnuity | alda | cash
  deriving Repr, DecidableEq, Inhabited

/-- 147.5(21), (22): a transfer free of tax. -/
def taxFree (r : Recipient) (d : Dest) (singleDirect : Bool) : Bool :=
  singleDirect && r ≠ .other && d ≠ .cash && (d ≠ .alda || r = .member)

def explain (successor : Bool) (fmv toSurvivors : Cents) : Finding :=
  let c := formatCents
  ⟨deemedOnDeath successor fmv toSurvivors > 0,
    [⟨s!"Successor member: {successor}.", "ITA 147.5(15)"⟩,
      ⟨s!"Deemed distributed to the deceased: {c (deemedOnDeath successor fmv toSurvivors)}.", "ITA 147.5(13), (14)"⟩],
    ["the account's value at death", "the distributions to qualifying survivors", "the successor member"]⟩

/-! ## Truths -/

/-- A successor member means nothing is deemed distributed. -/
theorem successor_none (fmv s : Cents) : deemedOnDeath true fmv s = 0 := rfl

/-- What a qualifying survivor takes comes off the deemed distribution. -/
theorem survivors_reduce (fmv s : Cents) : deemedOnDeath false fmv s ≤ fmv := Nat.sub_le _ _

/-- The designation never exceeds the distribution. -/
theorem designation_le (d f p s : Cents) : maxDesignation d f p s ≤ d := Nat.min_le_left _ _

/-- A designation of the full distribution leaves nothing to include. -/
theorem full_designation (d : Cents) : nonSurvivorInclusion d d = 0 := Nat.sub_self _

/-- Only the member may transfer to an ALDA. -/
theorem alda_member (r : Recipient) (h : r ≠ .member) : taxFree r .alda true = false := by
  simp [taxFree, h]

/-- Cash is never a tax-free transfer. -/
theorem cash_taxed (r : Recipient) (b : Bool) : taxFree r .cash b = false := by simp [taxFree]

/-- `explain` concludes a deemed distribution exactly when there is one. -/
theorem explain_sound (s : Bool) (f t : Cents) :
    (explain s f t).conclusion = decide (deemedOnDeath s f t > 0) := rfl

end Canteen.ITA.PooledPension
