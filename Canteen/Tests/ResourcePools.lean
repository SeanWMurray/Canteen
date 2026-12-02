import Canteen.ITA.S66.ResourcePools

/-!
# Tests: the Canadian resource expense pools, 66.1, 66.2, 66.4

A resource corporation with $5 million of exploration expense (less $1 million of assistance), $10 million of
development expense and $10 million of oil and gas property expense (less $2 million of proceeds). Constructed examples.
-/

namespace Canteen.Tests.ResourcePools

open Canteen Canteen.ITA Canteen.ITA.ResourcePools

def corp : Facts := { exploration := { additions := 500000000, reductions := 100000000 }, development := { additions := 1000000000, reductions := 100000000 }, oilAndGas := { additions := 1000000000, reductions := 200000000 } }

-- 66.1(3): the whole $4 million exploration pool; 66.2(2)(c): 30% of $9 million; 66.4(2)(b): 10% of $8 million.
example : ceeLimit corp = 400000000 ∧ cdeLimit corp = 270000000 ∧ cogpeLimit corp = 80000000 ∧ inclusion corp = 0 := by decide
-- 66.1(2): a principal-business corporation with $3 million of income, $500,000 of it deducted under 112.
example : ceeLimit { corp with principalBusiness := true, incomeBefore := 300000000, intercorporateDeductions := 50000000 } = 250000000 := by decide
-- 66.1(1): $2 million more of assistance than expense: included in income.
example : inclusion { corp with exploration := { additions := 500000000, reductions := 700000000 } } = 200000000 := by decide

-- 66.4(2)(a): $1 million of share inventory income comes off the oil and gas pool first; 10% of the rest.
example : cogpeLimit { corp with oilAndGas := { additions := 1000000000, reductions := 200000000, shareInventoryIncome := 100000000 } } = 170000000 := by
  decide

-- 66.4(1): selling oil and gas property for $3 million against a $1 million pool: the $2 million comes off the
-- development pool ($9 million → $7 million).
def sold : Facts := { corp with oilAndGas := { additions := 100000000, reductions := 300000000 } }
example : cogpe sold = 0 ∧ ccde sold = 700000000 ∧ cdeLimit sold = 210000000 := by decide
-- With a small development pool, it goes negative, and into income.
example : inclusion { sold with development := { additions := 200000000, reductions := 100000000 } } = 100000000 := by decide

-- 66.2(2)(a): oil and gas share inventory income of $3 million beyond the $1 million oil and gas pool is deducted from
-- the development pool first.
def inventory : Facts := { corp with oilAndGas := { additions := 100000000, shareInventoryIncome := 300000000 } }
example : oilGasExcess inventory = 200000000 := by decide
example : cdeLimit inventory = 200000000 + 30 * 700000000 / 100 := by decide

-- 66.4(2)(c): $2 million of accelerated oil and gas property expense in a year ending before 2024: 5% more.
def accelerated (pre post red : Cents) : Facts := { corp with oilAndGas := { additions := 1000000000, reductions := 200000000 + red, additionsThisYear := 200000000, reductionsThisYear := red, accelerated := (pre, post) } }
example : cogpeLimit (accelerated 200000000 0 0) = 80000000 + 10000000 := by decide
-- After 2023, 2.5%; a $500,000 reduction in the year (C) shrinks the base to $1.5 million.
example : cogpeLimit (accelerated 0 200000000 0) = 80000000 + 5000000 := by decide
example : cogpeLimit (accelerated 200000000 0 50000000) = 75000000 + 7500000 := by decide

-- 66.2(2)(d): $4 million of accelerated development expense: 15% more, or 7.5% for a year beginning after 2023.
def acceleratedCde (pre post : Cents) : Facts := { corp with development := { additions := 1000000000, reductions := 100000000, additionsThisYear := 400000000, accelerated := (pre, post) } }
example : cdeLimit (acceleratedCde 400000000 0) = 270000000 + 60000000 := by decide
example : cdeLimit (acceleratedCde 0 400000000) = 270000000 + 30000000 := by decide
-- A straddling year, half before: 0.15 × ½ + 0.075 × ½.
example : cdeLimit (acceleratedCde 200000000 200000000) = 270000000 + 45000000 := by decide

end Canteen.Tests.ResourcePools
