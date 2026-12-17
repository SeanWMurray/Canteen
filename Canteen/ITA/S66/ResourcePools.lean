import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Sections 66.1, 66.2 and 66.4: the Canadian resource expense pools

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-66.1-66.2-66.4-pools.txt`):

**66.1(6) "cumulative Canadian exploration expense"** (A + B + C + D + E + E.1) − (F + … + M): Canadian exploration
expenses and the other additions, less amounts deducted for earlier years, assistance, 80(8) reductions, 66(14.1)
designations, investment tax credits and the other reductions. **66.2(5) "cumulative Canadian development expense"**
and **66.4(5) "cumulative Canadian oil and gas property expense"** are built the same way, the proceeds of disposing of
resource property among the reductions.

**66.1(1)**, **66.2(1)** Where the reductions exceed the additions at the end of the year, the excess is included in
income (by 59(3.2)(b), (c)); **66.4(1)** a negative oil and gas property pool instead reduces the development pool (its
description L).

**66.1(2)** A principal-business corporation deducts up to the lesser of its pool (less 66(14.1) designations) and its
income before this deduction and section 65, less its 112 and 113 deductions; **(3)** any other taxpayer, up to its
pool. **66.2(2)** The development pool: (a) the lesser of the pool and the oil and gas inventory income (66.4(2)(a)(ii))
in excess of that pool, (b) the lesser of the rest and the year's income from 66.3 share inventory and 12(1)(e) less
20(1)(n), (c) 30% of what remains, and (d), (e) for accelerated (and reaccelerated) expenses incurred in the year, A ×
(B − C): B those expenses, C the year's reductions over its other additions, A 15% (7.5% for years beginning after 2023,
or after 2029 for reaccelerated expenses; prorated by expenses for a year straddling the date). **66.4(2)** The oil and
gas property pool: (a) the lesser of the pool and the share inventory income, (b) 10% of the rest, (c), (d) the same
bonus at 5% (2.5%).

Each pool's additions and reductions at the end of the year are given as totals (with the year's own, for C), and the
accelerated expenses split by the cutoff. The successor rules (66.7, the 66.7(12.1) specified amounts) and flow-through
renunciations are the caller's. Percentages are rounded down to the cent. `AcceleratedExpenses` builds the
accelerated and reaccelerated pairs.

Provincial mining taxes on income from mining operations (20(1)(v)) are deducted in `MiningTaxes`.
-/

namespace Canteen.ITA.ResourcePools

structure Pool where
  /-- The additions (A to E.1, or A to D.1) at the end of the year, and the reductions (F to M, E to O, E to J),
  including amounts deducted for earlier years. -/
  additions : Cents
  reductions : Cents := 0
  /-- The additions and reductions of this year only (for C in the accelerated formula). -/
  additionsThisYear : Cents := 0
  reductionsThisYear : Cents := 0
  /-- Accelerated and reaccelerated expenses incurred in the year: before and after the date the rate halves. -/
  accelerated : Cents × Cents := (0, 0)
  reaccelerated : Cents × Cents := (0, 0)
  /-- The year's income from 66.3 share inventory (and 12(1)(e), less 20(1)(n)) tied to this pool. -/
  shareInventoryIncome : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- The pool at the end of the year (nil if the reductions exceed the additions). -/
def Pool.balance (p : Pool) : Cents := p.additions - p.reductions

/-- 66.1(1), 66.2(1), 66.4(1): the excess of the reductions over the additions. -/
def Pool.negative (p : Pool) : Cents := p.reductions - p.additions

/-- The bonus A × (B − C): `high` and `low` in basis points, the expenses split by the cutoff. -/
def Pool.bonus (p : Pool) (high low : Nat) (x : Cents × Cents) : Cents :=
  let b := x.1 + x.2
  let c := p.reductionsThisYear - (p.additionsThisYear - b)
  if b = 0 then 0 else (high * x.1 + low * x.2) * (b - c) / (b * 10000)

/-- 66.4(1) adds to the development pool's reductions. -/
def Pool.reduce (p : Pool) (r : Cents) : Pool :=
  { p with reductions := p.reductions + r, reductionsThisYear := p.reductionsThisYear + r }

structure Facts where
  exploration : Pool
  development : Pool
  oilAndGas : Pool
  /-- 66.1(2): a principal-business corporation; its income before the 66.1(2) and section 65 deductions; its 112 and
  113 deductions; and 66(14.1) designations. -/
  principalBusiness : Bool := false
  incomeBefore : Int := 0
  intercorporateDeductions : Cents := 0
  designated : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-! ## Canadian oil and gas property expense, 66.4 -/

/-- 66.4(2)(a)(i): the pool. -/
def cogpe (f : Facts) : Cents := f.oilAndGas.balance

/-- 66.4(2): (a) the lesser of the pool and the share inventory income, (b) 10% of the rest, (c), (d) the bonuses. -/
def cogpeLimit (f : Facts) : Cents :=
  let p := f.oilAndGas
  min (cogpe f) p.shareInventoryIncome + 10 * (cogpe f - p.shareInventoryIncome) / 100 +
    p.bonus 500 250 p.accelerated + p.bonus 500 250 p.reaccelerated

/-! ## Canadian development expense, 66.2 -/

/-- The development pool, with 66.4(1)'s negative oil and gas pool among its reductions. -/
def developmentPool (f : Facts) : Pool := f.development.reduce f.oilAndGas.negative

/-- 66.2(2)(a)(i): the pool. -/
def ccde (f : Facts) : Cents := (developmentPool f).balance

/-- 66.2(2)(a)(ii): the oil and gas share inventory income in excess of that pool. -/
def oilGasExcess (f : Facts) : Cents := f.oilAndGas.shareInventoryIncome - cogpe f

/-- 66.2(2): (a), (b), (c) 30%, and (d), (e). -/
def cdeLimit (f : Facts) : Cents :=
  let p := developmentPool f
  let a := min (ccde f) (oilGasExcess f)
  let rest := ccde f - oilGasExcess f
  let b := min rest p.shareInventoryIncome
  a + b + 30 * (rest - p.shareInventoryIncome) / 100 + p.bonus 1500 750 p.accelerated + p.bonus 1500 750 p.reaccelerated

/-! ## Canadian exploration expense, 66.1 -/

/-- 66.1(2)(a)(i), (3)(a): the pool less 66(14.1) designations. -/
def ccee (f : Facts) : Cents := f.exploration.balance - f.designated

/-- 66.1(2), (3). -/
def ceeLimit (f : Facts) : Cents :=
  if f.principalBusiness then min (ccee f) (f.incomeBefore.toNat - f.intercorporateDeductions) else ccee f

/-! ## Income from negative pools, 59(3.2) -/

/-- 66.1(1), 66.2(1): the amounts included in income. -/
def inclusion (f : Facts) : Cents := f.exploration.negative + (developmentPool f).negative

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨inclusion f > 0, [
    ⟨s!"Exploration pool {c (ccee f)}: up to {c (ceeLimit f)} deductible.", if f.principalBusiness then "ITA 66.1(2)" else "ITA 66.1(3)"⟩,
    ⟨s!"Oil and gas property pool {c (cogpe f)}: up to {c (cogpeLimit f)}; a negative balance of {c f.oilAndGas.negative} " ++
      "reduces the development pool.", "ITA 66.4(1), (2)"⟩,
    ⟨s!"Development pool {c (ccde f)}: up to {c (cdeLimit f)}.", "ITA 66.2(2)"⟩,
    ⟨s!"Negative pools included in income: {c (inclusion f)}.", "ITA 66.1(1); 66.2(1); 59(3.2)"⟩], []⟩

/-! ## Truths -/

/-- A pool is never both positive and negative. -/
theorem not_both (p : Pool) (h : 0 < p.balance) : p.negative = 0 := by
  unfold Pool.balance at h; unfold Pool.negative; exact Nat.sub_eq_zero_of_le (Nat.le_of_lt (Nat.lt_of_sub_pos h))

/-- 66.1(3): any other taxpayer may deduct its whole exploration pool. -/
theorem cee_whole (f : Facts) (h : f.principalBusiness = false) : ceeLimit f = ccee f := by simp [ceeLimit, h]

/-- 66.1(2): a principal-business corporation never deducts more than its pool. -/
theorem cee_le (f : Facts) : ceeLimit f ≤ ccee f := by
  unfold ceeLimit; split
  · exact Nat.min_le_left _ _
  · exact Nat.le_refl _

/-- 66.4(2)(b): with no share inventory income and no accelerated expenses, 10% of the pool. -/
theorem cogpe_ten (f : Facts) (hs : f.oilAndGas.shareInventoryIncome = 0) (ha : f.oilAndGas.accelerated = (0, 0))
    (hr : f.oilAndGas.reaccelerated = (0, 0)) : cogpeLimit f = 10 * cogpe f / 100 := by
  simp [cogpeLimit, hs, ha, hr, Pool.bonus]

/-- 66.4(1): a negative oil and gas pool comes off the development pool. -/
theorem cascade (f : Facts) : ccde f = f.development.additions - (f.development.reductions + f.oilAndGas.negative) := rfl

/-- 66.2(2)(c): with no share inventory income and no accelerated expenses, 30% of the pool. -/
theorem cde_thirty (f : Facts) (hs : f.development.shareInventoryIncome = 0) (ho : f.oilAndGas.shareInventoryIncome = 0)
    (ha : f.development.accelerated = (0, 0)) (hr : f.development.reaccelerated = (0, 0)) :
    cdeLimit f = 30 * ccde f / 100 := by
  simp [cdeLimit, oilGasExcess, developmentPool, Pool.reduce, hs, ho, ha, hr, Pool.bonus]

end Canteen.ITA.ResourcePools
