import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Rolling a parent's registered savings into an RDSP or a trust annuity (60.011, 60.02(1), (2))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-60.011-60.02-1-2.txt`):

**60.02(1)** An *eligible individual* is a child or grandchild of a deceased annuitant of an RRSP or RRIF, or member of a
PRPP, RPP or specified pension plan, financially dependent on the deceased at death because of mental or physical
infirmity. *Eligible proceeds* are amounts the eligible individual receives because of the death, after March 3, 2010,
of the parent or grandparent, not deducted under 60(l): (a) a refund of premiums, (b) an eligible amount under
146.3(6.11), or (c) a pension plan payment other than a periodic payment or one relating to an actuarial surplus. A
*specified RDSP payment* is one (a) to the individual's RDSP, (b) within 146.4(4)(f) to (h), (c) after June 2011,
(d) designated by the holder and the individual, and (e) if the individual is not DTC-eligible, made by the end of the
fourth year after the first full year in which they are not. **(2)** The eligible individual may deduct the lesser of
the specified RDSP payments made in the year or within 60 days after it (or longer if the Minister accepts) and the
eligible proceeds included in income in the year, less what was deducted for an earlier year.
**60.011(1)** A *lifetime benefit trust* is a personal trust for a mentally infirm spouse, or a child or grandchild
dependent on the deceased because of mental infirmity, under which no one else may receive income or capital during
their lifetime and the trustees may pay amounts to them and must consider their needs. **(2)** A *qualifying trust
annuity* is (a) an annuity acquired after 2005 by a lifetime benefit trust, for the individual's life or a fixed term of
90 years less their age, commuted on their death within a guaranteed period or term; (b) an annuity acquired after 1988
by a trust of which the individual is the sole beneficiary, for a fixed term of at most 18 years less their age,
commuted on death if acquired after 2005; or (c) a life or to-90 annuity acquired from 2001 to 2005 while the individual
was infirm. **(3)** Such an annuity qualifies under 60(l) as if the individual were the annuitant, and an amount paid
for it by the estate is deemed paid on the individual's behalf.

The transitional rules for deaths in 2008 to 2010 (60.02(3) to (6)) and the 2008 and 2015 recontribution rules (60.021,
60.022) are not encoded. Relationships, infirmity, dependency and the character of each payment are facts.
-/

namespace Canteen.ITA.RDSPRollover

open Canteen

inductive Relation where
  | child | grandchild | spouse | other
  deriving Repr, DecidableEq, Inhabited

/-- 60.02(1): an eligible individual. -/
def eligible (r : Relation) (dependentInfirm : Bool) : Bool :=
  (r = .child || r = .grandchild) && dependentInfirm

inductive ProceedsKind where
  | refundOfPremiums | rrifEligibleAmount | pensionLumpSum | periodicPension | surplus
  deriving Repr, DecidableEq, Inhabited

structure Proceeds where
  amount : Cents
  kind : ProceedsKind
  /-- The death was after March 3, 2010. -/
  deathAfterMarch2010 : Bool := true
  /-- Deducted under 60(l). -/
  deducted60l : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 60.02(1): eligible proceeds. -/
def eligibleProceeds (p : Proceeds) : Cents :=
  if p.deathAfterMarch2010 && !p.deducted60l &&
      (p.kind = .refundOfPremiums || p.kind = .rrifEligibleAmount || p.kind = .pensionLumpSum)
  then p.amount else 0

structure Payment where
  amount : Cents
  /-- To the individual's RDSP, within 146.4(4)(f) to (h), after June 2011, and designated. -/
  conforming : Bool := true
  /-- Made in the year or within 60 days after (or a longer period the Minister accepts). -/
  inTime : Bool := true
  /-- If not DTC-eligible, made within the four-year window. -/
  withinDtcWindow : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- 60.02(1): a specified RDSP payment. -/
def specified (p : Payment) : Cents := if p.conforming && p.inTime && p.withinDtcWindow then p.amount else 0

/-- 60.02(2): the deduction for the year. -/
def deduction (isEligible : Bool) (ps : List Proceeds) (pays : List Payment) (deductedBefore : Cents) : Cents :=
  if isEligible then min ((pays.map specified).sum) ((ps.map eligibleProceeds).sum) - deductedBefore else 0

/-- 60.011(1): a lifetime benefit trust. -/
def lifetimeBenefitTrust (r : Relation) (mentallyInfirm dependent personalTrust soleLifetimeBeneficiary
    trusteesConsiderNeeds : Bool) : Bool :=
  ((r = .spouse && mentallyInfirm) || ((r = .child || r = .grandchild) && dependent && mentallyInfirm)) &&
    personalTrust && soleLifetimeBeneficiary && trusteesConsiderNeeds

inductive Term where
  | life
  | fixed (years : Nat)
  deriving Repr, DecidableEq, Inhabited

/-- 60.011(2)(a), (b): a qualifying trust annuity. -/
def qualifyingAnnuity (acquired age : Nat) (byLifetimeTrust soleBeneficiaryTrust commutesOnDeath : Bool)
    (t : Term) : Bool :=
  (byLifetimeTrust && 2005 < acquired && commutesOnDeath &&
      match t with | .life => true | .fixed n => n = 90 - age) ||
    (soleBeneficiaryTrust && 1988 < acquired && (acquired ≤ 2005 || commutesOnDeath) &&
      match t with | .life => false | .fixed n => n ≤ 18 - age)

def explain (isEligible : Bool) (ps : List Proceeds) (pays : List Payment) (before : Cents) : Finding :=
  let c := formatCents
  ⟨deduction isEligible ps pays before > 0,
    [⟨s!"Eligible individual: {isEligible}; eligible proceeds {c ((ps.map eligibleProceeds).sum)}; specified RDSP payments {c ((pays.map specified).sum)}.",
        "ITA 60.02(1)"⟩,
      ⟨s!"Deduction {c (deduction isEligible ps pays before)}.", "ITA 60.02(2)"⟩],
    ["relationship, infirmity and dependency", "the character of each amount received", "the RDSP payments"]⟩

/-! ## Truths -/

/-- The deduction never exceeds the eligible proceeds. -/
theorem le_proceeds (e : Bool) (ps : List Proceeds) (pays : List Payment) (b : Cents) :
    deduction e ps pays b ≤ (ps.map eligibleProceeds).sum := by
  unfold deduction; split
  · exact Nat.le_trans (Nat.sub_le _ _) (Nat.min_le_right _ _)
  · exact Nat.zero_le _

/-- Nor the RDSP payments. -/
theorem le_payments (e : Bool) (ps : List Proceeds) (pays : List Payment) (b : Cents) :
    deduction e ps pays b ≤ (pays.map specified).sum := by
  unfold deduction; split
  · exact Nat.le_trans (Nat.sub_le _ _) (Nat.min_le_left _ _)
  · exact Nat.zero_le _

/-- Periodic pension payments are never eligible proceeds. -/
theorem periodic (p : Proceeds) (h : p.kind = .periodicPension) : eligibleProceeds p = 0 := by
  simp [eligibleProceeds, h]

/-- A spouse is not an eligible individual for the RDSP rollover. -/
theorem spouse_not_eligible (d : Bool) : eligible .spouse d = false := by cases d <;> rfl

/-- A minor's sole-beneficiary annuity must end by 18. -/
theorem to_eighteen (acq age n : Nat) (c : Bool) (h : 18 - age < n) :
    qualifyingAnnuity acq age false true c (.fixed n) = false := by
  simp [qualifyingAnnuity]; omega

/-- `explain` concludes a deduction exactly when there is one. -/
theorem explain_sound (e : Bool) (ps : List Proceeds) (pays : List Payment) (b : Cents) :
    (explain e ps pays b).conclusion = decide (deduction e ps pays b > 0) := rfl

end Canteen.ITA.RDSPRollover
