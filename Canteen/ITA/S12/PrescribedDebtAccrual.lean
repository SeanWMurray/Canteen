import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Deemed interest on prescribed debt obligations (zero-coupon, stripped, stepped-rate and contingent debt): 12(9) and
# Regulation 7000

*Income Tax Act* and *Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in
`statute/ITA-12-9-ITR-7000.txt`):

**12(9)** For 12(3), (4), (11) and 20(14), (21), a taxpayer holding an interest in a prescribed debt obligation is
deemed to accrue, in each year it holds it, interest determined in the prescribed manner.

**Reg. 7000(1)** Prescribed debt obligations (other than indexed debt obligations) are (a) those with no stipulated
interest on principal; (b) those whose share of principal payments to the taxpayer differs from its share of interest
payments (strips); (c) those whose maximum interest in a year, as known when acquired, is less than in a later year
(other than (a) or (b), and other than a government obligation meeting (2)(c.1)(i), (ii)); and (d) others whose interest
for a year depends on a contingency after the year. **(2)** The amount is: (a) for (a), interest compounded at the
greatest rate that, for any way the interest could mature or be surrendered or retracted, makes the present value at
purchase of the maximum payments equal the cost; (b) for (b), the total, for each payment, of interest compounded at
that rate on its present value at purchase (computed on the taxpayer's whole interest); (c) for (c), the greater of the
maximum interest for the year and interest compounded at the greatest rate that makes the present value at issue of the
maximum payments equal the principal; (c.1) for a (c) obligation whose stipulated rates are fixed at issue and never
fall, interest compounded at the greatest rate that makes the present value at acquisition of the later payments equal
the principal; and (d) for (d), the maximum interest that could be payable for the year. **(3)** Bonuses and premiums
are interest. **(4)** A debt acquired by a conversion or extension that could foreseeably give one worth more than its
principal continues the first interest. **(5)** Compounding is at least annual and the rate constant to maturity.

Payments are given by the year after acquisition (or issue) in which they fall, and each maturity, surrender or
retraction circumstance as its own schedule. Rates are in parts per million a year, compounded annually; the rate is the
greatest whole rate whose present value is not less than the cost, found by bisection. Amounts are rounded down to the
cent.
-/

namespace Canteen.ITA.PrescribedDebtAccrual

open Canteen

def ppm : Nat := 1000000

/-- A payment `year` years after acquisition (or issue). -/
structure Payment where
  year : Nat
  amount : Cents
  deriving Repr, DecidableEq, Inhabited

/-- The value of an amount discounted `t` years at `rate`. -/
def discount (amount : Cents) (rate t : Nat) : Cents := amount * ppm ^ t / (ppm + rate) ^ t

def presentValue (ps : List Payment) (rate : Nat) : Cents := (ps.map fun p => discount p.amount rate p.year).sum

/-- The greatest rate in [lo, hi] whose present value is not less than `cost`, by bisection over `fuel` steps. -/
def solve (ps : List Payment) (cost : Cents) : Nat → Nat → Nat → Nat
  | 0, lo, _ => lo
  | fuel + 1, lo, hi =>
    if hi ≤ lo then lo
    else
      let mid := (lo + hi + 1) / 2
      if cost ≤ presentValue ps mid then solve ps cost fuel mid hi else solve ps cost fuel lo (mid - 1)

/-- The rate for one schedule: up to 100% a year. -/
def rateFor (ps : List Payment) (cost : Cents) : Nat := solve ps cost 25 0 ppm

/-- (2)(a) to (c.1): the greatest of the rates over the circumstances. -/
def bestRate (schedules : List (List Payment)) (cost : Cents) : Nat :=
  (schedules.map (rateFor · cost)).foldl max 0

/-- The interest compounded in year `k` (1 for the first year) on the payments still to come: each payment's present
value grows at the rate. -/
def accrual (ps : List Payment) (rate k : Nat) : Cents :=
  ((ps.filter (k ≤ ·.year)).map fun p =>
    discount p.amount rate (p.year - k) - discount p.amount rate (p.year - k + 1)).sum

/-! ## Which obligations, 7000(1) -/

inductive Kind where
  | noStipulatedInterest
  | strip
  /-- (c): rising maximum interest; `governmentStepUp` for a government obligation with rates fixed at issue that never
  fall (excluded from (c)), `fixedNonDecreasing` for (c.1). -/
  | risingInterest (governmentStepUp fixedNonDecreasing : Bool)
  | contingent
  | ordinary
  deriving Repr, DecidableEq, Inhabited

def Kind.prescribed : Kind → Bool
  | .risingInterest g _ => !g
  | .ordinary => false
  | _ => true

structure Obligation where
  kind : Kind
  indexed : Bool := false
  /-- The taxpayer's cost of its interest (or, for (c) and (c.1), the principal). -/
  base : Cents
  /-- Each maturity, surrender or retraction circumstance: the payments to the taxpayer, bonuses and premiums included
  (3). -/
  schedules : List (List Payment)
  /-- (c), (d): the maximum interest for the year. -/
  maxInterest : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Obligation.prescribed (o : Obligation) : Bool := !o.indexed && o.kind.prescribed

def Obligation.rate (o : Obligation) : Nat := bestRate o.schedules o.base

/-- The schedule giving the rate. -/
def Obligation.schedule (o : Obligation) : List Payment :=
  ((o.schedules.filter (rateFor · o.base == o.rate)).head?).getD []

/-- 7000(2): the amount deemed to accrue in year `k`. -/
def Obligation.deemed (o : Obligation) (k : Nat) : Cents :=
  if !o.prescribed then 0
  else
    let compound := accrual o.schedule o.rate k
    match o.kind with
    | .noStipulatedInterest | .strip => compound
    | .risingInterest _ true => compound
    | .risingInterest _ false => max o.maxInterest compound
    | .contingent => o.maxInterest
    | .ordinary => 0

/-! ## Truths -/

theorem indexed_nil (o : Obligation) (k : Nat) (h : o.indexed = true) : o.deemed k = 0 := by
  simp [Obligation.deemed, Obligation.prescribed, h]

theorem ordinary_nil (o : Obligation) (k : Nat) (h : o.kind = .ordinary) : o.deemed k = 0 := by
  simp [Obligation.deemed, Obligation.prescribed, Kind.prescribed, h]

theorem rising_at_least_max (o : Obligation) (k : Nat) (g : Bool) (h : o.kind = .risingInterest g false)
    (hp : o.prescribed = true) : o.maxInterest ≤ o.deemed k := by
  simp only [Obligation.deemed, hp, h, Bool.not_true, Bool.false_eq_true, ite_false]
  exact Nat.le_max_left _ _

def explain (o : Obligation) (k : Nat) : Finding :=
  ⟨o.prescribed, [⟨s!"A prescribed debt obligation: at {o.rate} parts per million a year, " ++
    s!"{formatCents (o.deemed k)} is deemed to accrue in year {k}.", "ITA 12(9); ITR 7000(2)"⟩], []⟩

end Canteen.ITA.PrescribedDebtAccrual
