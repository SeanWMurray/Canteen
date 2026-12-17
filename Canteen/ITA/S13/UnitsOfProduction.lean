import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Regulation 1100(1)(e), (f), (g) and Schedules IV to VI: capital cost allowance by units of production on timber
# limits, woods assets (Class 15) and industrial mineral mines

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-1100-1-e-g-Sch-IV-VI.txt`):

**1100(1)(e), (f), (g)** The deduction for a timber limit or cutting right (not a timber resource property), for Class
15 property and for an industrial mineral mine or right is at most the amount under Schedule VI, IV or V.

**Schedule V (mines)** 1 The lesser of (a) the units mined in the year at the rate and (b) the undepreciated capital
cost of the mine or right at the year end. 2 The first year's rate is A(B − C)/D: A 1.5 for accelerated investment
incentive property acquired before 2024 or reaccelerated before 2030, 1.25 if acquired later, otherwise 1; B the
capital cost; C the residual value (5: the value with all commercially mineable material removed); D the units the
taxpayer may remove, or else the units estimated in the mine when acquired. 3 Later years use (a)(i) the first year's
rate with A at 1, or (ii) the last rate used; or (b) where the units or the cost turn out different, the undepreciated
capital cost at the start of the year (as if A had been 1) less the residual value, over the units remaining. 4 The
taxpayer may instead deduct the lesser of $100 and its receipts from selling mineral.

**Schedule VI (timber limits)** 1 The lesser of (a) the timber cut at the rate plus the lesser of 1/10 of the survey,
cruise and mapping costs in the capital cost and what is left of them, and (b) the undepreciated capital cost. 2 The
first year's rate is A(B − (C + D))/E: A as above, B the capital cost, C the residual value, D those survey costs, E
the timber in the limit or under the right by a cruise. 3 Later years as in Schedule V. 4 The lesser of $100 and the
receipts from selling timber may be deducted instead.

**Schedule IV (Class 15)** 1 The lesser of (a) the timber cut at the rate, times 1.5 (1.25 after 2023, or for
reaccelerated property after 2029) for accelerated or reaccelerated property acquired in the year, and (b) the
undepreciated capital cost. 2 The rate is that undepreciated capital cost (before the enhancement) over the timber in
the limit at the start of the year, the latest cruise less what has been cut. 3 Property used on different limits is
rated separately.

Rates are kept as fractions (cents over units) and the deduction rounds down once. Units are cords, board feet, cubic
metres or units of mineral, as given.
-/

namespace Canteen.ITA.UnitsOfProduction

open Canteen

inductive Incentive where
  | none
  | accelerated (acquiredYear : Nat)
  | reaccelerated (acquiredYear : Nat)
  deriving Repr, DecidableEq, Inhabited

/-- A, in quarters: 6 (1.5), 5 (1.25) or 4 (1). -/
def Incentive.quarters : Incentive → Nat
  | .accelerated y => if y < 2024 then 6 else 5
  | .reaccelerated y => if y < 2030 then 6 else 5
  | .none => 4

/-- A rate: cents per unit, as a fraction. -/
structure Rate where
  num : Nat
  den : Nat
  deriving Repr, DecidableEq, Inhabited

def Rate.apply (r : Rate) (units : Nat) : Cents := units * r.num / max r.den 1

/-- Schedules V and VI, 3: how the rate of a later year is set. -/
inductive Later where
  /-- 3(a)(i): the first year used section 2; its rate with A at 1. -/
  | firstYearPlain
  /-- 3(a)(ii): the rate of the most recent year an allowance was granted. -/
  | previous (r : Rate)
  /-- 3(b): the units or cost turned out different: the undepreciated capital cost at the start of the year (as if A
  had been 1) and the units remaining. -/
  | revised (uccStart : Cents) (unitsLeft : Nat)
  deriving Repr, DecidableEq, Inhabited

/-! ## Schedule V: industrial mineral mines -/

structure Mine where
  cost : Cents
  residual : Cents := 0
  /-- D: the units the taxpayer may remove, or the units estimated in the mine when acquired. -/
  units : Nat
  incentive : Incentive := .none
  /-- None for the first year an allowance is granted. -/
  later : Option Later := none
  mined : Nat
  /-- The undepreciated capital cost of the mine or right at the year end, before the year's deduction. -/
  ucc : Cents
  deriving Repr, DecidableEq, Inhabited

/-- The rate for a mine or a timber limit, given the depletable base (B − C, or B − (C + D)) and the units. -/
def rateFor (base : Cents) (units : Nat) (incentive : Incentive) (residual : Cents) : Option Later → Rate
  | none => ⟨incentive.quarters * base, 4 * units⟩
  | some .firstYearPlain => ⟨base, units⟩
  | some (.previous r) => r
  | some (.revised u left) => ⟨u - residual, left⟩

def Mine.rate (m : Mine) : Rate := rateFor (m.cost - m.residual) m.units m.incentive m.residual m.later

/-- Schedule V 1, or the 4 election. -/
def Mine.allowance (m : Mine) (elect100 : Bool := false) (sales : Cents := 0) : Cents :=
  if elect100 then min 10000 sales else min (m.rate.apply m.mined) m.ucc

/-! ## Schedule VI: timber limits and cutting rights -/

structure Limit where
  cost : Cents
  residual : Cents := 0
  /-- D: survey, cruise and mapping costs included in the capital cost. -/
  surveys : Cents := 0
  /-- Amounts deducted for those costs in earlier years. -/
  surveysDeducted : Cents := 0
  /-- E: the timber in the limit, or under the right, by a cruise. -/
  timber : Nat
  incentive : Incentive := .none
  later : Option Later := none
  cut : Nat
  ucc : Cents
  deriving Repr, DecidableEq, Inhabited

def Limit.rate (l : Limit) : Rate := rateFor (l.cost - (l.residual + l.surveys)) l.timber l.incentive l.residual l.later

/-- 1(a)(ii): a tenth of the survey costs, never more than what is left. -/
def Limit.surveyPart (l : Limit) : Cents := min (l.surveys / 10) (l.surveys - l.surveysDeducted)

def Limit.allowance (l : Limit) (elect100 : Bool := false) (sales : Cents := 0) : Cents :=
  if elect100 then min 10000 sales else min (l.rate.apply l.cut + l.surveyPart) l.ucc

/-! ## Schedule IV: Class 15 -/

/-- The Class 15 property used on one limit. -/
structure WoodsPart where
  /-- The undepreciated capital cost of the part at the year end, before any deduction. -/
  ucc : Cents
  /-- The latest cruise, and what had been cut before the year. -/
  cruise : Nat
  cutBefore : Nat
  cut : Nat
  /-- The enhancement for property acquired in the year. -/
  incentive : Incentive := .none
  deriving Repr, DecidableEq, Inhabited

def WoodsPart.amount (w : WoodsPart) : Cents :=
  min (w.incentive.quarters * w.cut * w.ucc / (4 * max (w.cruise - w.cutBefore) 1)) w.ucc

def class15 : List WoodsPart → Cents
  | [] => 0
  | w :: ws => w.amount + class15 ws

def explain (m : Mine) : Finding :=
  ⟨true, [⟨s!"{m.mined} units mined at {m.rate.num}/{m.rate.den} cents a unit: {formatCents (m.allowance)}, " ++
    s!"within the undepreciated capital cost of {formatCents m.ucc}.", "ITR 1100(1)(g); Schedule V"⟩], []⟩

/-! ## Proofs -/

theorem mine_le (m : Mine) : m.allowance ≤ m.ucc := Nat.min_le_right _ _

theorem limit_le (l : Limit) : l.allowance ≤ l.ucc := Nat.min_le_right _ _

theorem election_le (m : Mine) (s : Cents) : m.allowance true s ≤ 10000 := by
  simp only [Mine.allowance, ite_true]; exact Nat.min_le_left _ _

theorem woods_le (w : WoodsPart) : w.amount ≤ w.ucc := Nat.min_le_right _ _

theorem survey_le (l : Limit) : l.surveyPart ≤ l.surveys - l.surveysDeducted := Nat.min_le_right _ _

/-- With no incentive, the first year's rate and the later plain rate are the same fraction scaled by four. -/
theorem plain_first (m : Mine) (h : m.incentive = .none) (h2 : m.later = none) :
    m.rate = ⟨4 * (m.cost - m.residual), 4 * m.units⟩ := by
  simp [Mine.rate, rateFor, h, h2, Incentive.quarters]

end Canteen.ITA.UnitsOfProduction
