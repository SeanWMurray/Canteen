import Canteen.Core.Date
import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Regulation 1100(1)(b), (c), (c.1) and Schedule III: leasehold interests (Class 13), limited-life property (Class
# 14) and the additional allowance on Class 14.1

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-1100-1-b-c.1-Sch-III.txt`):

**Schedule III, 1** The Class 13 allowance is the lesser of (a) the total of the prorated portions of each part of the
capital cost of each leasehold interest incurred in a particular year, and (b) the class's undepreciated capital cost
at the year end. **2** The prorated portion of a part is the lesser of (a) 1/5 of it and (b) it divided by the number
of 12-month periods (at most 40) from the beginning of the year it was incurred to the end of the lease. **3** (a) Costs
incurred before the year the interest was acquired are incurred in that year; (b) where the tenant may renew, the lease
ends with the first renewal term after the term in which the cost was incurred; (c) a portion never exceeds what is
left of the part after earlier claims; (d) once earlier claims and proceeds equal the interest's capital cost, and (e)
once the class's undepreciated capital cost is nil at a year end, the portions are nil for later years. **4** Property
that would have been a leasehold interest of a non-arm's-length transferor is one of the taxpayer, on its terms.

**1100(1)(b)** The Class 13 deduction is the Schedule III amount, except for a cost incurred in the year (when the
property became available for use): (A) for accelerated investment incentive property incurred before 2024, or
reaccelerated investment incentive property incurred before 2030, up to 150% of it (within the class's undepreciated
capital cost); (B) for other property not excluded from F of 1100(2) by (b)(iii) to (v), 50% of it.

**1100(1)(c)** The Class 14 deduction is the lesser of (i) (A) each property's capital cost apportioned over its life
remaining when the cost was incurred, plus (B) for accelerated investment incentive property becoming available for use
in the year, 0.5 times its portion before 2024 and 0.25 after 2023, and (C) for reaccelerated investment incentive
property, 0.5 before 2030 and 0.25 after 2029, and (ii) the class's undepreciated capital cost at the year end.

**1100(1)(c.1)** For a year ending before 2027, an additional Class 14.1 deduction of up to (i) 2% of the class's
undepreciated capital cost at the start of 2017 less the earlier 20(1)(a) deductions on it and three times the cost of
property deemed acquired by 13(39), and (ii) the lesser of $500 and the class's undepreciated capital cost, less what is
deductible for the year by (i) and 1100(1)(a)(xii.1).

The number of 12-month periods counts whole periods, at least one. The life remaining is apportioned by days. Amounts
are rounded down.
-/

namespace Canteen.ITA.LeaseholdsAndLimitedLife

open Canteen

/-! ## Schedule III and 1100(1)(b): Class 13 -/

/-- Whole months from `a` to the day after `b`. -/
def months (a b : Date) : Nat :=
  let e := b.addDays 1
  (e.year * 12 + e.month) - (a.year * 12 + a.month) - (if e.day < a.day then 1 else 0)

/-- Schedule III 2(b): the number of 12-month periods, at most 40 and at least one. -/
def periods (start leaseEnd : Date) : Nat := max 1 (min 40 (months start leaseEnd / 12))

inductive Kind where
  /-- (b)(i)(A): accelerated investment incentive property incurred before 2024, or reaccelerated before 2030. -/
  | accelerated
  /-- (b)(i)(B): other property subject to the half-year rule. -/
  | ordinary
  /-- Property described in 1100(2) F(b)(iii) to (v): no adjustment. -/
  | exempt
  deriving Repr, DecidableEq, Inhabited

/-- A part of a leasehold interest's capital cost incurred in a particular year. -/
structure Part where
  cost : Cents
  /-- The beginning of the year it was incurred in (3(a): no earlier than the year the interest was acquired). -/
  yearStart : Date
  /-- The end of the lease term in which the cost was incurred. -/
  termEnd : Date
  /-- 3(b): the end of the first renewal term after it, if the tenant may renew. -/
  renewalEnd : Option Date := none
  /-- 3(c): the amounts claimed and deductible for it in earlier years. -/
  claimedBefore : Cents := 0
  /-- Incurred (available for use) in the year, and how 1100(1)(b)(i) treats it. -/
  incurredThisYear : Bool := false
  kind : Kind := .ordinary
  /-- 3(d): earlier claims and proceeds already equal the interest's capital cost. -/
  recovered : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 3(b): when the lease ends for the part. -/
def Part.leaseEnd (p : Part) : Date := p.renewalEnd.getD p.termEnd

/-- Schedule III 2 and 3(c), (d): the prorated portion. -/
def Part.portion (p : Part) : Cents :=
  if p.recovered then 0 else min (min (p.cost / 5) (p.cost / periods p.yearStart p.leaseEnd)) (p.cost - p.claimedBefore)

/-- 1100(1)(b)(i): 150% or 50% for a cost incurred in the year. -/
def Part.allowance (p : Part) : Cents :=
  if p.incurredThisYear then
    match p.kind with
    | .accelerated => p.portion * 3 / 2
    | .ordinary => p.portion / 2
    | .exempt => p.portion
  else p.portion

def total (f : Part → Cents) : List Part → Cents
  | [] => 0
  | p :: ps => f p + total f ps

/-- The Class 13 deduction: within the class's undepreciated capital cost, nil once it has been nil at a year end
(3(e)). -/
def class13 (parts : List Part) (ucc : Cents) (uccWasNil : Bool := false) : Cents :=
  if uccWasNil then 0 else min (total Part.allowance parts) ucc

/-! ## 1100(1)(c): Class 14 -/

inductive Incentive where
  | none
  | accelerated
  | reaccelerated
  deriving Repr, DecidableEq, Inhabited

structure LimitedLife where
  cost : Cents
  /-- The life remaining when the cost was incurred, in days. -/
  lifeDays : Nat
  /-- The days of the life that fall in the year. -/
  daysInYear : Nat
  incentive : Incentive := .none
  /-- The year it became available for use, if this year. -/
  availableThisYear : Option Nat := none
  deriving Repr, DecidableEq, Inhabited

/-- (c)(i)(A): the apportioned amount. -/
def LimitedLife.apportioned (p : LimitedLife) : Cents := p.cost * p.daysInYear / max p.lifeDays 1

/-- (c)(i)(B), (C): the enhancement, in quarters of the apportioned amount. -/
def LimitedLife.quarters (p : LimitedLife) : Nat :=
  match p.incentive, p.availableThisYear with
  | .accelerated, some y => if y < 2024 then 2 else 1
  | .reaccelerated, some y => if y < 2030 then 2 else 1
  | _, _ => 0

def LimitedLife.amount (p : LimitedLife) : Cents := p.apportioned + p.apportioned * p.quarters / 4

def sumLife : List LimitedLife → Cents
  | [] => 0
  | p :: ps => p.amount + sumLife ps

def class14 (ps : List LimitedLife) (ucc : Cents) : Cents := min (sumLife ps) ucc

/-! ## 1100(1)(c.1): Class 14.1 -/

structure Goodwill where
  /-- The year the taxation year ends in. -/
  yearEnd : Nat
  /-- The class's undepreciated capital cost at the beginning of 2017. -/
  ucc2017 : Cents
  /-- 20(1)(a) deductions on the class for earlier years. -/
  deductedBefore : Cents
  /-- The capital cost of property deemed acquired by 13(39) in the year or earlier. -/
  deemed13_39 : Cents := 0
  /-- The class's undepreciated capital cost at the year end, before the year's 20(1)(a) deduction. -/
  ucc : Cents
  /-- The year's deduction under 1100(1)(a)(xii.1) (5%). -/
  regular : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (c.1)(i): 2% of the 2017 balance left. -/
def Goodwill.twoPercent (g : Goodwill) : Cents := (g.ucc2017 - g.deductedBefore - 3 * g.deemed13_39) * 2 / 100

/-- (c.1)(ii): the top-up to $500. -/
def Goodwill.topUp (g : Goodwill) : Cents := min 50000 g.ucc - (g.twoPercent + g.regular)

def Goodwill.additional (g : Goodwill) : Cents := if g.yearEnd < 2027 then g.twoPercent + g.topUp else 0

def explain (parts : List Part) (ucc : Cents) : Finding :=
  let c := formatCents
  ⟨decide (class13 parts ucc > 0), [
    ⟨s!"The prorated portions of the leasehold costs total {c (total Part.portion parts)}; " ++
    s!"adjusted for costs incurred this year and capped at the class's {c ucc}, the deduction is " ++
    s!"{c (class13 parts ucc)}.", "ITR 1100(1)(b); Schedule III"⟩], []⟩

/-! ## Proofs -/

theorem class13_le (ps : List Part) (ucc : Cents) (b : Bool) : class13 ps ucc b ≤ ucc := by
  unfold class13; split
  · exact Nat.zero_le _
  · exact Nat.min_le_right _ _

theorem portion_le_fifth (p : Part) : p.portion ≤ p.cost / 5 := by
  unfold Part.portion; split
  · exact Nat.zero_le _
  · exact Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_left _ _)

theorem portion_le_left (p : Part) : p.portion ≤ p.cost - p.claimedBefore := by
  unfold Part.portion; split
  · exact Nat.zero_le _
  · exact Nat.min_le_right _ _

theorem periods_pos (a b : Date) : 1 ≤ periods a b := Nat.le_max_left _ _

theorem class14_le (ps : List LimitedLife) (ucc : Cents) : class14 ps ucc ≤ ucc := Nat.min_le_right _ _

theorem goodwill_after_2026 (g : Goodwill) (h : 2027 ≤ g.yearEnd) : g.additional = 0 := by
  simp [Goodwill.additional, Nat.not_lt.mpr h]

end Canteen.ITA.LeaseholdsAndLimitedLife
