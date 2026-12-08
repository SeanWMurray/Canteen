import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Foreign divisions of non-resident corporations, and late pertinent loan or indebtedness elections: 15(1.5), (2.12),
# (2.13), (2.15)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-15-1.5-2.12-2.15.txt`):

**15(1.5)** When a non-resident corporation divides under foreign law and a shareholder receives shares of a new
non-resident corporation, then, unless 15(1)(a.1)(i) to (iii) or 15(1)(b) applies: (a)(i) if each class's holders
receive new shares pro rata, the original corporation is deemed to pay, and the shareholder to receive, a dividend in
kind of the new shares, equal to their fair market value just after; (ii) otherwise, the original corporation confers a
benefit on the shareholder equal to their fair market value; (b) the original corporation's gain or loss on
distributing the new shares is nil; and (c) each property passing to a new corporation is disposed of by the original
at fair market value and acquired by the new corporation at that cost.

**15(2.12)** A 15(2.11)(d) election to treat a loan as a pertinent loan or indebtedness, made late but within three
years after it was due, is deemed made on time if the CRIC pays the penalty when it elects. **(2.13)** The penalty is
$100 for each month, all or part of which falls in the period from the due date to the day the election is made.
**(2.15)** For (2.11) and (2.14), a corporation formed by an 87(1) amalgamation continues each predecessor, and a parent
on an 88(1) wind-up continues the subsidiary.

Whether the division is pro rata, whether another rule applies and the months are given.
-/

namespace Canteen.ITA.ForeignDivisions

open Canteen

/-! ## Foreign divisions, 15(1.5) -/

structure Division where
  /-- Whether 15(1)(a.1)(i) to (iii) or 15(1)(b) applies to the acquisition of the new shares. -/
  otherRuleApplies : Bool := false
  /-- Every class held by the shareholder receives new shares pro rata. -/
  proRata : Bool
  /-- The fair market value of the new shares the shareholder receives, just after. -/
  newSharesValue : Cents
  deriving Repr, DecidableEq, Inhabited

inductive Treatment where
  /-- 15(1)(a.1) or (b) governs instead. -/
  | otherRule
  | dividendInKind (amount : Cents)
  | benefit (amount : Cents)
  deriving Repr, DecidableEq, Inhabited

/-- 15(1.5)(a). -/
def Division.treatment (d : Division) : Treatment :=
  if d.otherRuleApplies then .otherRule
  else if d.proRata then .dividendInKind d.newSharesValue
  else .benefit d.newSharesValue

/-- The amount the shareholder takes into account under 15(1.5)(a). -/
def Treatment.amount : Treatment → Cents
  | .otherRule => 0
  | .dividendInKind a => a
  | .benefit a => a

/-- 15(1.5)(b): the original corporation's gain or loss on distributing the new shares. -/
def distributionGain (_value _cost : Cents) : Int := 0

/-- 15(1.5)(c)(i): the original corporation's proceeds for a property passing to a new corporation. -/
def proceeds (fairMarketValue : Cents) : Cents := fairMarketValue

/-- 15(1.5)(c)(ii): the new corporation's cost, equal to those proceeds. -/
def newCost (fairMarketValue : Cents) : Cents := proceeds fairMarketValue

/-- The original corporation's gain on the property passing under (c). -/
def propertyGain (fairMarketValue originalCost : Cents) : Cents := proceeds fairMarketValue - originalCost

/-! ## Late elections, 15(2.12), (2.13) -/

/-- (2.13): $100 for each month, all or part of which is in the period. -/
def penalty (monthsLate : Nat) : Cents := 100_00 * monthsLate

/-- (2.12): a late election is deemed on time if made within three years after its due date with the penalty paid. -/
def lateElectionValid (withinThreeYears : Bool) (monthsLate : Nat) (paid : Cents) : Bool :=
  withinThreeYears && decide (penalty monthsLate ≤ paid)

/-! ## Continuity, 15(2.15) -/

inductive Reorganization where
  | amalgamation87_1
  | windUp88_1
  | other
  deriving Repr, DecidableEq, Inhabited

/-- (2.15): the successor is the same corporation as, and continues, the predecessor for (2.11) and (2.14). -/
def continues : Reorganization → Bool
  | .amalgamation87_1 => true
  | .windUp88_1 => true
  | .other => false

theorem amount_eq (d : Division) (h : d.otherRuleApplies = false) : d.treatment.amount = d.newSharesValue := by
  unfold Division.treatment
  cases hp : d.proRata <;> simp [h, Treatment.amount]

theorem cost_eq_proceeds (v : Cents) : newCost v = proceeds v := rfl

theorem penalty_mono (m n : Nat) (h : m ≤ n) : penalty m ≤ penalty n := Nat.mul_le_mul_left _ h

theorem unpaid (m : Nat) (w : Bool) (h : 0 < m) : lateElectionValid w m 0 = false := by
  cases w <;> simp [lateElectionValid, penalty] <;> omega

def explain (d : Division) : Finding :=
  let c := formatCents
  match d.treatment with
  | .otherRule => ⟨false, [⟨"15(1)(a.1) or (b) applies to the new shares instead.", "ITA 15(1.5)(a)"⟩], []⟩
  | .dividendInKind a =>
    ⟨true, [⟨s!"A pro rata foreign division: a dividend in kind of {c a}.", "ITA 15(1.5)(a)(i)"⟩], []⟩
  | .benefit a => ⟨true, [⟨s!"A non-pro-rata foreign division: a benefit of {c a}.", "ITA 15(1.5)(a)(ii)"⟩], []⟩

end Canteen.ITA.ForeignDivisions
