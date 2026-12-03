import Canteen.ITA.S125_7.WageSubsidy

/-!
# Section 125.7(2.2): the Canada recovery hiring program

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-125.7.txt`):

**125.7(2.2)** A qualifying recovery entity is deemed to have overpaid A × (B − C): A, the recovery wage subsidy rate;
B, its total current period remuneration; C, its total base period remuneration.

**125.7(1) "recovery wage subsidy rate"** 50% for the 17th to 19th qualifying periods, 40% for the 20th, 30% for the
21st, and 50% (or a regulated rate) from the 22nd.

**"total current period remuneration"**, **"total base period remuneration"** For each eligible employee and week in the
period (for the base, in the 14th period, March 14 to April 10, 2021), the least of $1,129, the eligible remuneration,
for a non-arm's length employee the baseline remuneration, and, for an employee on leave with pay, nil.

**"qualifying recovery entity"** An eligible entity that would be a qualifying entity apart from the filing deadline,
that, if a corporation (not tax-exempt), is a CCPC (or would be but for 136(1)), that, if a partnership, has at most half
its interests (by value) held by persons other than eligible entities or by corporations other than CCPCs or exempt
corporations, and whose revenue reduction percentage is above nil for the 17th period and above 10% after.

**125.7(9.2)** Only the larger of the wage subsidy and the hiring subsidy is paid.
-/

namespace Canteen.ITA.RecoveryHiring

open Canteen.ITA.WageSubsidy

/-- "recovery wage subsidy rate", in basis points. -/
def rate (p : Nat) : Nat :=
  if 17 ≤ p ∧ p ≤ 19 then 5000 else if p = 20 then 4000 else if p = 21 then 3000 else if 22 ≤ p ∧ p ≤ 28 then 5000
  else 0

/-- The amount for one employee and week, in the current or base period. -/
def counted (w : Week) : Cents :=
  if w.onLeave then 0 else min (min 112900 w.remuneration) (if w.armsLength then 112900 else w.baseline)

def total (ws : List Week) : Cents := (ws.map counted).sum

structure Entity where
  /-- A corporation that is not exempt and is not (and would not be, but for 136(1)) a CCPC. -/
  nonCcpcCorporation : Bool := false
  /-- For a partnership: the value of interests held by non-eligible entities or by non-CCPC taxable corporations, and of
  all interests. -/
  outsideInterests : Cents := 0
  allInterests : Cents := 0
  deriving Repr

/-- "qualifying recovery entity" (c) to (e). -/
def qualifies (e : Entity) (q : Period) : Bool :=
  !e.nonCcpcCorporation && 2 * e.outsideInterests ≤ e.allInterests &&
    (if q.number = 17 then q.rrp > 0 else q.number ≥ 18 && q.rrp > 1000)

/-- (2.2), (5)(a): the deemed overpayment. -/
def subsidy (e : Entity) (q : Period) (current base : List Week) : Cents :=
  if qualifies e q then min q.claimed (rate q.number * (total current - total base) / 10000) else 0

/-! ## Results -/

theorem counted_le (w : Week) : counted w ≤ 112900 := by
  unfold counted
  split
  · exact Nat.zero_le _
  · exact Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_left _ _)

theorem rate_le (p : Nat) : rate p ≤ 5000 := by
  unfold rate
  repeat' split
  all_goals omega

/-- No growth in payroll over the base period: nothing. -/
theorem no_growth (e : Entity) (q : Period) (c b : List Week) (h : total c ≤ total b) : subsidy e q c b = 0 := by
  unfold subsidy
  split
  · rw [Nat.sub_eq_zero_of_le h, Nat.mul_zero, Nat.zero_div]
    exact Nat.min_eq_right (Nat.zero_le _)
  · rfl

/-- At most half the growth in payroll. -/
theorem half (e : Entity) (q : Period) (c b : List Week) : subsidy e q c b ≤ (total c - total b) / 2 := by
  unfold subsidy
  split
  · apply Nat.le_trans (Nat.min_le_right _ _)
    apply (Nat.le_div_iff_mul_le (by decide)).mpr
    have h1 := Nat.div_mul_le_self (rate q.number * (total c - total b)) 10000
    have h2 : rate q.number * (total c - total b) ≤ 5000 * (total c - total b) :=
      Nat.mul_le_mul_right _ (rate_le _)
    have h3 : rate q.number * (total c - total b) / 10000 * 2 * 5000 ≤ 5000 * (total c - total b) := by
      rw [Nat.mul_assoc]; exact Nat.le_trans h1 h2
    have h4 : rate q.number * (total c - total b) / 10000 * 2 * 5000 = 5000 * (rate q.number * (total c - total b) / 10000 * 2) :=
      Nat.mul_comm _ _
    rw [h4] at h3
    exact Nat.le_of_mul_le_mul_left h3 (by decide)
  · exact Nat.zero_le _

/-- A public or foreign-controlled corporation does not qualify. -/
theorem non_ccpc (e : Entity) (q : Period) (c b : List Week) (h : e.nonCcpcCorporation = true) :
    subsidy e q c b = 0 := by
  simp [subsidy, qualifies, h]

def explain (e : Entity) (q : Period) (c b : List Week) : Finding :=
  ⟨subsidy e q c b > 0, [⟨s!"Recovery hiring subsidy for qualifying period {q.number}: {formatCents (subsidy e q c b)}.", "ITA 125.7(2.2)"⟩], []⟩

end Canteen.ITA.RecoveryHiring
