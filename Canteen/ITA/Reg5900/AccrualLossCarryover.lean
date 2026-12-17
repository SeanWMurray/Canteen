import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S91.ForeignAccrualPropertyIncome

/-!
# A controlled foreign affiliate's foreign accrual property losses and capital losses, and their carryover: Regulations
# 5903 and 5903.1

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-5903-5903.1.txt`):

**5903(3)** The foreign accrual property loss of an affiliate for a year in which it is a controlled foreign affiliate of
a relevant person or partnership is J − (K + L + M + N), using the year's amounts in the 95(1) "foreign accrual property
income" formula: J is D; K the excess of A over H; L the excess of B over E and F.1; M is C; N the excess of A.1 and A.2
over G (otherwise nil). **(4)** A loss (or part) to which a 5907(1.3) payment from a foreign affiliate of a relevant
person can reasonably be considered to relate is nil. **5903.1(3)** The foreign accrual capital loss is the excess of
E (a) (the allowable capital losses) over E; (4) likewise.

**5903(1), 5903.1(1)** F (and F.1) for a particular year is the total of the portions the taxpayer designates of the
affiliate's losses of the 20 years before and the 3 years after it. **(2)** (a) Only what has not been designated for an
earlier year; (b) not before the losses of the earlier of those years are fully designated; and (c) a portion a relevant
person or partnership designated is deemed designated by the taxpayer, at the greatest such portion. **5903(6)** A
relevant person or partnership: the taxpayer, a resident person not at arm's length with it (other than through
251(5)(b) rights), an antecedent corporation of one, a partnership of which one is a member, and for a carryback a
corporation of which the taxpayer is an antecedent. **(5)** A foreign merger under 95(2)(d.1) and a designated
liquidation and dissolution under 95(2)(e) continue the predecessor.

Taxation years are numbered consecutively; the losses are listed oldest first; relationships and the 5907(1.3) portions
are given.
-/

namespace Canteen.ITA.AccrualLossCarryover

open Canteen Canteen.ITA ForeignAccrualPropertyIncome

/-! ## The losses of a year, 5903(3), (4) and 5903.1(3), (4) -/

/-- K + L + M + N. -/
def offsets (x : Affiliate) : Cents :=
  (x.propertyIncome - x.partnershipDividends) + (x.taxableGains - (x.e + x.f1)) + x.offshoreInvestment +
    ((x.a1 + x.priorG) - x.g)

/-- 5903(3): the foreign accrual property loss, less any part a 5907(1.3) payment relates to ((4)). -/
def propertyLoss (x : Affiliate) (controlled : Bool) (compensated : Cents := 0) : Cents :=
  if controlled then (x.losses - compensated) - offsets x else 0

/-- 5903.1(3): the foreign accrual capital loss, likewise. -/
def capitalLoss (x : Affiliate) (controlled : Bool) (compensated : Cents := 0) : Cents :=
  if controlled then (x.allowableCapitalLosses - compensated) - x.e else 0

/-! ## Designation, 5903(1), (2) and 5903.1(1), (2) -/

structure LossYear where
  year : Nat
  loss : Cents
  /-- Designated for earlier years by the taxpayer, and by each other relevant person or partnership ((2)(c)). -/
  designatedByTaxpayer : Cents := 0
  designatedByOthers : List Cents := []
  deriving Repr, DecidableEq, Inhabited

/-- (2)(c): what is deemed already designated. -/
def LossYear.designated (l : LossYear) : Cents := l.designatedByOthers.foldl max l.designatedByTaxpayer

/-- (2)(a): what remains. -/
def LossYear.unused (l : LossYear) : Cents := l.loss - l.designated

/-- (1)(a), (b): one of the 20 years before, or the 3 after, the particular year. -/
def inWindow (particular year : Nat) : Bool :=
  (decide (year < particular) && decide (particular ≤ year + 20)) ||
    (decide (particular < year) && decide (year ≤ particular + 3))

/-- The portions designated for the particular year, oldest first ((2)(b)), up to the claim. -/
def designate (particular : Nat) : Cents → List LossYear → List (Nat × Cents)
  | _, [] => []
  | claim, l :: ls =>
    if inWindow particular l.year then
      let take := min claim l.unused
      (l.year, take) :: designate particular (claim - take) ls
    else designate particular claim ls

/-- 5903(1), 5903.1(1): the prescribed amount (F, or F.1 before its 95(1) limit). -/
def prescribed (particular claim : Nat) (ls : List LossYear) : Cents :=
  ((designate particular claim ls).map (·.2)).sum

def explain (particular claim : Nat) (ls : List LossYear) : Finding :=
  ⟨prescribed particular claim ls != 0, [
    ⟨s!"Of a claim of {formatCents claim}, {formatCents (prescribed particular claim ls)} is designated from the losses of the 20 years before and 3 years after year {particular}, oldest first.", "ITR 5903(1), (2)"⟩], []⟩

/-! ## Truths -/

/-- Not a controlled foreign affiliate of a relevant person: no loss. -/
theorem uncontrolled_nil (x : Affiliate) (c : Cents) : propertyLoss x false c = 0 ∧ capitalLoss x false c = 0 :=
  ⟨rfl, rfl⟩

/-- The property loss never exceeds D. -/
theorem propertyLoss_le (x : Affiliate) (b : Bool) (c : Cents) : propertyLoss x b c ≤ x.losses := by
  unfold propertyLoss; split
  · exact Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)
  · exact Nat.zero_le _

/-- A loss more than 20 years old, or more than 3 years ahead, is outside the window. -/
theorem old_outside (p y : Nat) (h : y + 20 < p) : inWindow p y = false := by
  unfold inWindow; simp; omega

private theorem arith (m s c : Nat) (h1 : s ≤ c - m) (h2 : m ≤ c) : m + s ≤ c := by omega

/-- The designation never exceeds the claim. -/
theorem prescribed_le (p : Nat) : ∀ (claim : Nat) (ls : List LossYear), prescribed p claim ls ≤ claim
  | _, [] => Nat.zero_le _
  | claim, l :: ls => by
    unfold prescribed designate; split
    · simp only [List.map_cons, List.sum_cons]
      exact arith _ _ _ (prescribed_le p (claim - min claim l.unused) ls) (Nat.min_le_left claim l.unused)
    · exact prescribed_le p claim ls

/-- `explain` concludes whether anything is designated. -/
theorem explain_sound (p c : Nat) (ls : List LossYear) : (explain p c ls).conclusion = (prescribed p c ls != 0) := rfl

end Canteen.ITA.AccrualLossCarryover
