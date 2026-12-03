import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 125.7: the Canada emergency wage subsidy

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-125.7.txt`):

**125.7(1)** The twenty-eight four-week "qualifying periods" run from March 15, 2020 to May 7, 2022. The "revenue
reduction percentage" is 1 − A/B: qualifying revenue for the current reference period (the calendar month) over that
for the prior reference period (the same month of 2019, or January and February 2020 by election). For the first four
periods a "qualifying entity" must show revenue at or below the "specified percentage" (85%, then 70%) of the prior
revenue. "base percentage": for the 5th and 6th periods 60% at a 50% decline, otherwise 1.2 times the decline; the 7th,
50% or 1 times; the 8th to 17th, 40% or 0.8 times; the 18th, 35% or 0.875 × (A − 10%); the 19th and 20th, 25% or
0.625 × (A − 10%); the 21st, 10% or 0.25 × (A − 10%); the 22nd to 26th, the lesser of 75% and the decline for a tourism
or hospitality entity or one subject to a qualifying public health restriction with a decline of at least 40%,
otherwise, with both the decline and the prior year revenue decline at least 50%, the lesser of 50% and
1.6 × (A − 50%) + 10%; the 27th and 28th, the lesser of 37.5% and half the decline, or of 25% and 0.8 × (A − 50%) + 5%.
"top-up percentage": for the 5th to 10th periods, the lesser of 25% and 1.25 × (A − 50%); the 11th to 17th, 35% and
1.75 × (A − 50%); the 18th, 25% and 1.25 × (A − 50%); the 19th and 20th, 15% and 0.75 × (A − 50%); the 21st, 10% and
0.5 × (A − 50%); nil after. A is the "top-up revenue reduction percentage": for the 5th to 7th periods, the decline in
average monthly revenue over the three months before each reference period; for the 8th to 10th, the greater of that and
the revenue reduction percentage; from the 11th, the revenue reduction percentage.

**125.7(2)** The overpayment is A − B − C + D. A is, for each eligible employee and week: (a) for the first four periods,
the greater of (i) the least of 75% of eligible remuneration, $847 and, for a non-arm's length employee, nil, and (ii)
the least of the remuneration, 75% of baseline remuneration and $847; (b) for the 5th and 6th periods, the greater of
(a) (nil below a 30% decline) and the (E + F) × G amount; from the 7th, (E + F) × G: the base and top-up percentages
times the least of the remuneration, $1,129 and, for a non-arm's length employee, the baseline remuneration; for an
employee on leave with pay, in the 5th and 6th periods the (a) amount, and from the 7th the least of the remuneration
and a regulated amount (nil for a non-arm's length employee with nil baseline), in each case nil unless the revenue
reduction or top-up percentage is above nil. B is the 153(1.02) 10% subsidy deemed remitted, C the work-sharing
benefits, and D the employer's EI, CPP/QPP and QPIP contributions for employees on leave with pay (from the 5th to the
19th period only with a decline or a top-up, and nil after).

**125.7(2.01)** Nothing for a public company (or its subsidiary) that paid taxable dividends to an individual holding
common shares in the period.

**125.7(5)(a)** The overpayment cannot exceed the amount claimed.

**125.7(6)** If the entity or a non-arm's length person takes steps one of the main purposes of which is to reduce its
revenue for a current reference period so as to qualify or claim more, its current revenue is deemed equal to its prior
revenue.

**125.7(9)** (a) Qualifying for one of the first three periods qualifies the entity for the next; (b) from the 5th period,
a lower revenue reduction percentage than for the preceding period (for the 11th, (9.1), the 9th) is raised to it.

**125.7(9.2)** Only the larger of the wage subsidy and the hiring subsidy (2.2) is paid.

Percentages are in basis points; weekly amounts are rounded down to the cent.
-/

namespace Canteen.ITA.WageSubsidy

/-- The revenue reduction percentage, 1 − A/B, in basis points (nil if revenue has not fallen). -/
def reduction (current prior : Cents) : Nat :=
  if prior = 0 then 0 else (prior - current) * 10000 / prior

/-- "specified percentage", in basis points. -/
def specified (p : Nat) : Nat := if p = 1 then 8500 else if p ≤ 4 then 7000 else 0

/-- "base percentage". `special` is (l)(i)(B) and (m)(i)(B): a tourism or hospitality entity or one subject to a
qualifying public health restriction. -/
def basePct (p a : Nat) (special : Bool) (priorYear : Nat) : Nat :=
  if p = 5 ∨ p = 6 then (if a ≥ 5000 then 6000 else 12 * a / 10)
  else if p = 7 then (if a ≥ 5000 then 5000 else a)
  else if 8 ≤ p ∧ p ≤ 17 then (if a ≥ 5000 then 4000 else 8 * a / 10)
  else if p = 18 then (if a ≥ 5000 then 3500 else 875 * (a - 1000) / 1000)
  else if p = 19 ∨ p = 20 then (if a ≥ 5000 then 2500 else 625 * (a - 1000) / 1000)
  else if p = 21 then (if a ≥ 5000 then 1000 else 25 * (a - 1000) / 100)
  else if 22 ≤ p ∧ p ≤ 26 then
    (if a ≥ 4000 && special then min 7500 a
     else if a ≥ 5000 && priorYear ≥ 5000 then min 5000 (16 * (a - 5000) / 10 + 1000) else 0)
  else if p = 27 ∨ p = 28 then
    (if a ≥ 4000 && special then min 3750 (a / 2)
     else if a ≥ 5000 && priorYear ≥ 5000 then min 2500 (8 * (a - 5000) / 10 + 500) else 0)
  else 0

/-- "top-up percentage", from the top-up revenue reduction percentage `t`. -/
def topUpPct (p t : Nat) : Nat :=
  if 5 ≤ p ∧ p ≤ 10 then min 2500 (125 * (t - 5000) / 100)
  else if 11 ≤ p ∧ p ≤ 17 then min 3500 (175 * (t - 5000) / 100)
  else if p = 18 then min 2500 (125 * (t - 5000) / 100)
  else if p = 19 ∨ p = 20 then min 1500 (75 * (t - 5000) / 100)
  else if p = 21 then min 1000 (50 * (t - 5000) / 100)
  else 0

structure Revenue where
  /-- Qualifying revenue for the current reference period, and for the prior reference period (for January and February
  2020, the amount in (c)(ii) of "qualifying entity"). -/
  current : Cents
  prior : Cents
  deriving Repr

structure Period where
  /-- Which of the twenty-eight qualifying periods. -/
  number : Nat
  revenue : Revenue
  /-- (9)(b): the revenues for the immediately preceding period (for the 11th, the 9th). -/
  preceding : Revenue := ⟨0, 0⟩
  /-- (9)(a): met the revenue test for the preceding period (one of the first three). -/
  precedingQualified : Bool := false
  /-- "top-up revenue reduction percentage" (a): average monthly revenue for the three months before each reference
  period. -/
  threeMonth : Revenue := ⟨0, 0⟩
  special : Bool := false
  /-- "prior year revenue decline", in basis points. -/
  priorYearDecline : Nat := 0
  /-- (6): revenue reduced to qualify or claim more. -/
  manipulated : Bool := false
  /-- (2.01): a public company or its subsidiary paying taxable dividends to individual common shareholders. -/
  publicDividends : Bool := false
  /-- B: deemed remitted under 153(1.02). -/
  remitted : Cents := 0
  /-- C: work-sharing benefits. -/
  workSharing : Cents := 0
  /-- (5)(a): the amount claimed. -/
  claimed : Cents
  deriving Repr

def Period.own (q : Period) : Nat := if q.manipulated then 0 else reduction q.revenue.current q.revenue.prior

/-- The revenue reduction percentage with the (9)(b) safe harbour. -/
def Period.rrp (q : Period) : Nat :=
  if q.number ≥ 5 then max q.own (reduction q.preceding.current q.preceding.prior) else q.own

def Period.topUpRrp (q : Period) : Nat :=
  if q.number ≤ 7 then (if q.manipulated then 0 else reduction q.threeMonth.current q.threeMonth.prior)
  else if q.number ≤ 10 then max (if q.manipulated then 0 else reduction q.threeMonth.current q.threeMonth.prior) q.rrp
  else q.rrp

def Period.base (q : Period) : Nat := basePct q.number q.rrp q.special q.priorYearDecline
def Period.topUp (q : Period) : Nat := topUpPct q.number q.topUpRrp

/-- (c) of "qualifying entity", with (9)(a). -/
def Period.qualifies (q : Period) : Bool :=
  if q.number ≤ 4 then
    (!q.manipulated && 10000 * q.revenue.current ≤ specified q.number * q.revenue.prior)
      || (q.number ≥ 2 && q.precedingQualified)
  else q.number ≤ 28

/-- Whether either percentage is above nil. -/
def Period.declined (q : Period) : Bool := q.rrp > 0 || q.topUp > 0

structure Week where
  /-- Eligible remuneration paid for the week. -/
  remuneration : Cents
  baseline : Cents
  armsLength : Bool := true
  onLeave : Bool := false
  /-- (2) A(b)(iv)(B): the regulated amount for employees on leave. -/
  leaveCap : Cents := 0
  /-- D(b): the employer's EI, CPP/QPP and QPIP contributions, for an employee on leave. -/
  contributions : Cents := 0
  deriving Repr

/-- (2) A(a). -/
def Week.early (w : Week) : Cents :=
  max (if w.armsLength then min (75 * w.remuneration / 100) 84700 else 0)
    (min w.remuneration (min (75 * w.baseline / 100) 84700))

/-- (2) A(b)(ii): (E + F) × G. -/
def Week.later (w : Week) (q : Period) : Cents :=
  (q.base + q.topUp) * min (min w.remuneration 112900) (if w.armsLength then 112900 else w.baseline) / 10000

/-- (2) A: the amount for one employee and week. -/
def Week.amount (w : Week) (q : Period) : Cents :=
  if q.number ≤ 4 then w.early
  else if q.number ≤ 6 then
    (if w.onLeave then (if q.declined then w.early else 0)
     else max (if q.rrp < 3000 then 0 else w.early) (w.later q))
  else if w.onLeave then
    (if q.declined && (w.armsLength || w.baseline > 0) then min w.remuneration w.leaveCap else 0)
  else w.later q

/-- (2) D: for one employee and week. -/
def Week.d (w : Week) (q : Period) : Cents :=
  if w.onLeave && (q.number ≤ 4 || (q.number ≤ 19 && q.declined)) then w.contributions else 0

/-- (2), (2.01), (5)(a): the deemed overpayment. -/
def subsidy (q : Period) (ws : List Week) : Cents :=
  if q.qualifies && !q.publicDividends then
    min q.claimed ((ws.map (·.amount q)).sum + (ws.map (·.d q)).sum - (q.remitted + q.workSharing))
  else 0

/-- (9.2): the wage and hiring subsidies, only the larger paid. -/
def choose (wage hiring : Cents) : Cents × Cents := if wage ≥ hiring then (wage, 0) else (0, hiring)

/-! ## Results -/

theorem base_le (p a : Nat) (s : Bool) (y : Nat) : basePct p a s y ≤ 7500 := by
  unfold basePct
  repeat' split
  all_goals omega

theorem topUp_le (p t : Nat) : topUpPct p t ≤ 3500 := by
  unfold topUpPct
  repeat' split
  all_goals omega

/-- No decline in revenue: no base percentage. -/
theorem base_zero (p : Nat) (s : Bool) (y : Nat) : basePct p 0 s y = 0 := by
  unfold basePct
  repeat' split
  all_goals first | omega | simp_all

/-- No decline: no top-up. -/
theorem topUp_zero (p : Nat) : topUpPct p 0 = 0 := by
  unfold topUpPct
  repeat' split
  all_goals omega

/-- (9)(b): the safe harbour never lowers the percentage. -/
theorem safe_harbour (q : Period) (h : q.number ≥ 5) :
    q.own ≤ q.rrp ∧ reduction q.preceding.current q.preceding.prior ≤ q.rrp := by
  simp only [Period.rrp, h, ↓reduceIte]
  exact ⟨Nat.le_max_left _ _, Nat.le_max_right _ _⟩

/-- At most 75% of the $1,129 cap, outside the 5th and 6th periods' (E + F). -/
theorem later_le (w : Week) (q : Period) (h : q.base + q.topUp ≤ 7500) : w.later q ≤ 84675 := by
  unfold Week.later
  have hg : min (min w.remuneration 112900) (if w.armsLength then 112900 else w.baseline) ≤ 112900 :=
    Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_right _ _)
  have := Nat.mul_le_mul h hg
  exact Nat.le_trans (Nat.div_le_div_right this) (by decide)

/-- A non-arm's length employee with no baseline remuneration attracts nothing from the 5th period, unless on leave. -/
theorem non_arms_length (w : Week) (q : Period) (_h5 : q.number ≥ 5) (ha : w.armsLength = false) (hb : w.baseline = 0)
    (hl : w.onLeave = false) : w.amount q = 0 := by
  have hl' : w.later q = 0 := by simp [Week.later, ha, hb]
  have he : w.early = 0 := by simp [Week.early, ha, hb]
  unfold Week.amount
  split
  · omega
  · split
    · simp [hl, he, hl']
    · simp [hl, hl']

/-- (2.01): a public company paying dividends to individuals gets nothing. -/
theorem dividends (q : Period) (ws : List Week) (h : q.publicDividends = true) : subsidy q ws = 0 := by
  simp [subsidy, h]

/-- (5)(a): never more than claimed. -/
theorem claimed_le (q : Period) (ws : List Week) : subsidy q ws ≤ q.claimed := by
  unfold subsidy
  split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

theorem choose_one (w h : Cents) : (choose w h).1 = 0 ∨ (choose w h).2 = 0 := by
  unfold choose
  split
  · exact Or.inr rfl
  · exact Or.inl rfl

def explain (q : Period) (ws : List Week) : Finding :=
  ⟨subsidy q ws > 0, [⟨s!"Wage subsidy for qualifying period {q.number}: {formatCents (subsidy q ws)}.", "ITA 125.7(2)"⟩], []⟩

end Canteen.ITA.WageSubsidy
