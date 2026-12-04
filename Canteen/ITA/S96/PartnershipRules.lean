import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 96, the rest: leaving members, retired partners' income rights, inclusion rates, at-risk anti-avoidance,
joint elections, late rollover elections, and partnerships becoming Canadian

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-96-1.01-9.txt`):

**96(1.01)** A member who leaves in a fiscal period is a member at its end for allocating income, but for the at-risk
amount, 40(3.12) and the cost adjustments the period ends just before it left (or before its death disposition).
**(1.2) to (1.5)** A retired partner selling its 96(1.1) right to a share of income includes the proceeds in income
(taking property received at fair market value), and may deduct the lesser of the amounts included and the right's
cost not yet deducted; the right is not capital property, and on death it is a right or thing. **(1.6)** Such a
member carries on the partnership's Canadian business. **(1.7), (1.71)** A member's taxable capital gain or allowable
loss from a partnership is rescaled A × B / C from the partnership's inclusion fraction to its own (3/4, 2/3 or 1/2 by
date if the partnership's cannot be determined). **(1.8)** A transferred partnership interest's share of income for a
specified member is income from property for attribution.

**(2), (2.01), (2.11)** The 96(1) assumptions apply throughout; a partnership is a taxpayer (with losses restated from
February 27, 2018 and the related cost added back). **(2.6), (2.7)** For the at-risk amount, a debt repaid in a series
of loans and repayments is not repaid, and a contribution of capital lent or returned back in a series is not made.
**(3)** A partnership election (under the listed provisions) is valid only if made for every member by one with
authority, and then binds all. **(5) to (7)** A 97(2) or 98(3) election up to three years late (or later, or amended,
if just and equitable) is valid with a penalty of the lesser of ¼% a month of the excess of value over the agreed
amount (or of what was received over the proceeds) and $100 a month up to $8,000. **(8), (9)** When a partnership with
no Canadian-resident members gets one, its foreign depreciable property, inventory and capital property are reset to
the lesser of cost and value and its earlier losses on them are nil; a member resident to avoid this is not; tiers look
through.

Amounts, fractions, dates and facts are given. Divisions round down.
-/

namespace Canteen.ITA.PartnershipRules

open Canteen

/-! ## (1.01) -/

/-- (1.01)(b): the day the period is deemed to end for the leaving member's at-risk and cost computations. -/
def periodEndFor (periodEnd ceasedDay : Nat) (ceased : Bool) : Nat :=
  if ceased then min periodEnd (ceasedDay - 1) else periodEnd

/-! ## (1.2) to (1.5) -/

/-- (1.3): the deduction against amounts included for a 96(1.1) right. -/
def rightDeduction (included cost earlierDeducted : Cents) : Cents := min included (cost - earlierDeducted)

/-- (1.2), (1.3): income from selling the right. -/
def rightIncome (proceeds cost earlierDeducted : Cents) : Cents :=
  proceeds - rightDeduction proceeds cost earlierDeducted

/-! ## (1.7), (1.71) -/

/-- (1.7): A × B / C, with B and C as fractions. -/
def rescale (a : Cents) (b c : Nat × Nat) : Cents :=
  if b.2 * c.1 = 0 then 0 else a * b.1 * c.2 / (b.2 * c.1)

/-- (1.71): when the partnership's fraction cannot be determined. -/
inductive Era where
  /-- Ended or began before February 28, 2000. -/
  | before2000
  /-- Began after February 27 and before October 18, 2000. -/
  | mid2000
  | later
  deriving Repr, DecidableEq, Inhabited

def Era.fraction : Era → Nat × Nat
  | .before2000 => (3, 4)
  | .mid2000 => (2, 3)
  | .later => (1, 2)

/-! ## (1.8), (2.11) -/

/-- (1.8): the share of income attributed as income from transferred or lent property. -/
def attributed (share : Cents) (specifiedMember transferredByIndividual : Bool) : Cents :=
  if specifiedMember && transferredByIndividual then share else 0

/-- (2.11)(b): the cost added back for a non-capital loss reduced by the restatement. -/
def costAddBack (reduction relatingToCostLosses : Cents) : Cents := min reduction relatingToCostLosses

/-! ## (2.6), (2.7) -/

/-- (2.7): a contribution counts less what came back to the contributor in a series. -/
def effectiveContribution (contribution backInSeries : Cents) (series : Bool) : Cents :=
  if series then contribution - backInSeries else contribution

/-- (2.6): an amount owing still counts if repaid in a series of loans and repayments. -/
def stillOwing (owing repaid : Cents) (series : Bool) : Cents := if series then owing else owing - repaid

/-! ## (3) -/

/-- (3)(a): a partnership election is valid only if made for every member with authority. -/
def electionValid (forAllMembers authority : Bool) : Bool := forAllMembers && authority

/-! ## (5) to (7) -/

/-- (5), (5.1): a late election is valid within three years, or later or amended if just and equitable. -/
def lateValid (monthsLate : Nat) (justAndEquitable : Bool) : Bool := decide (monthsLate ≤ 36) || justAndEquitable

/-- (6)(a): the 97(2) penalty; (6)(b): the 98(3) penalty uses received over proceeds as the excess. -/
def penalty (excess : Cents) (months : Nat) : Cents := min (excess * months / 400) (min 8000_00 (100_00 * months))
def excess97 (fairMarketValue agreed : Cents) : Cents := fairMarketValue - agreed
def excess98 (received proceeds : Cents) : Cents := received - proceeds

/-! ## (8), (9) -/

/-- (8)(a)(ii), (b): a foreign property's cost when the partnership becomes Canadian. -/
def resetCost (cost fairMarketValue : Cents) : Cents := min cost fairMarketValue

/-- (8)(c): a loss before then on foreign property is nil. -/
def earlierLoss (loss : Cents) (foreignProperty : Bool) : Cents := if foreignProperty then 0 else loss

/-- (8), (9)(a): the rule applies on gaining a Canadian member, ignoring one resident to avoid it. -/
def becomesCanadian (noneBefore newResidentMember residentToAvoid : Bool) : Bool :=
  noneBefore && newResidentMember && !residentToAvoid

/-! ## Results -/

theorem period_not_later (e c : Nat) (b : Bool) : periodEndFor e c b ≤ e := by
  unfold periodEndFor
  split
  · exact Nat.min_le_left _ _
  · exact Nat.le_refl _

theorem rightDeduction_le (i c e : Cents) : rightDeduction i c e ≤ i := Nat.min_le_left _ _

private theorem sameFraction (a n d : Nat) (h : d * n ≠ 0) : a * n * d / (d * n) = a := by
  rw [Nat.mul_assoc, Nat.mul_comm n d]
  exact Nat.mul_div_cancel a (Nat.pos_of_ne_zero h)

/-- The same fraction leaves the amount unchanged. -/
theorem rescale_same (a : Cents) (f : Nat × Nat) (h : f.2 * f.1 ≠ 0) : rescale a f f = a := by
  unfold rescale
  simp only [h, ↓reduceIte]
  exact sameFraction a f.1 f.2 h

theorem contribution_le (c b : Cents) (s : Bool) : effectiveContribution c b s ≤ c := by
  unfold effectiveContribution
  split
  · exact Nat.sub_le _ _
  · exact Nat.le_refl _

theorem penalty_cap (e : Cents) (m : Nat) : penalty e m ≤ 8000_00 :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _)

theorem reset_le (c v : Cents) : resetCost c v ≤ c := Nat.min_le_left _ _

theorem avoidance_ignored (n m : Bool) : becomesCanadian n m true = false := by simp [becomesCanadian]

def explain (excess : Cents) (months : Nat) : Finding :=
  ⟨lateValid months false,
    [⟨if months ≤ 36 then "Filed within three years of the due date." else "More than three years late.",
      "ITA 96(5), (5.1)"⟩,
     ⟨s!"Penalty: {penalty excess months}.", "ITA 96(6)"⟩], []⟩

end Canteen.ITA.PartnershipRules
