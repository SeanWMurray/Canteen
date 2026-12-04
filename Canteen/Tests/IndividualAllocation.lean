import Canteen.ITA.Reg2600.IndividualAllocation

/-!
# Tests: income earned in a province by an individual, ITA 120 and Regulations 2600 to 2607

Constructed examples. Places: 1 Ontario, 2 Quebec, 99 the United States.
-/

namespace Canteen.Tests.IndividualAllocation

open Canteen Canteen.ITA Canteen.ITA.ProvincialAllocation Canteen.ITA.IndividualAllocation

-- An Ontario resident with $100,000 of income, $80,000 of it from a business with an Ontario store ($300,000 of sales,
-- $60,000 of wages) and a Quebec store ($100,000, $40,000): Quebec gets half of 25% and 40% of the $80,000.
def stores : List Business :=
  [{ income := 8000000, establishments := [{ place := 1, revenue := 30000000, wages := 6000000 },
      { place := 2, revenue := 10000000, wages := 4000000 }] }]
example : incomeIn 10000000 1 stores 2 = 2600000 ∧ incomeIn 10000000 1 stores 1 = 7400000 := by decide
-- All of it earned in a province: no surtax.
example : inProvinces 10000000 1 stores = 10000000 ∧ surtax 2000000 10000000 1 stores = 0 := by decide
-- 120(2): $20,000 of tax; 26% of income earned in Quebec: 3% of that share.
example : schoolingCredit 2000000 2600000 10000000 = 15600 := by decide

-- The second store is in the United States: $26,000 is earned outside every province; on $20,000 of tax, the surtax is
-- 48% of 26%.
def branch : List Business :=
  [{ income := 8000000, establishments := [{ place := 1, revenue := 30000000, wages := 6000000 },
      { place := 99, canadian := false, revenue := 10000000, wages := 4000000 }] }]
example : incomeIn 10000000 1 branch 99 = 2600000 ∧ inProvinces 10000000 1 branch = 7400000 := by decide
example : surtax 2000000 10000000 1 branch = 249600 := by decide

-- 2601(1): an Ontario-only business: everything earned in Ontario.
def shop : List Business := [{ income := 8000000, establishments := [{ place := 1, revenue := 1, wages := 1 }] }]
example : incomeIn 10000000 1 shop 1 = 10000000 := by decide
-- 2601(3): a Quebec resident with only an Ontario establishment: the business income is earned in Ontario, the rest
-- in Quebec.
example : incomeIn 10000000 2 shop 1 = 8000000 ∧ incomeIn 10000000 2 shop 2 = 2000000 := by decide

-- 2606(1): other losses bring income to $50,000, below the $80,000 of business income: Quebec's $26,000 is prorated.
example : incomeIn 5000000 1 stores 2 = 1625000 ∧ incomeIn 5000000 1 stores 1 = 3375000 := by decide

-- 2605: two businesses, allocated separately: a second, Quebec-only business with $10,000 of income.
def two : List Business := stores ++ [{ income := 1000000, establishments := [{ place := 2, revenue := 1, wages := 1 }] }]
example : incomeIn 10000000 1 two 2 = 3600000 := by decide

-- 2604: a trucker with no employees outside Ontario: 600 of 1,000 miles in Ontario, all $50,000 of wages there.
def trucks : List Business :=
  [{ income := 6000000, establishments := [{ place := 1, revenue := 600, wages := 5000000 },
      { place := 2, revenue := 400, wages := 0 }] }]
example : incomeIn 6000000 1 trucks 2 = 1200000 := by decide

-- 2602: a non-resident with $30,000 of employment duties in Ontario and $20,000 in Quebec, $40,000 of income under
-- 115(1)(a)(i) and (ii): prorated.
example : nonResidentIn 4000000 [(1, 3000000), (2, 2000000)] [] 1 = 2400000 ∧
    nonResidentIn 4000000 [(1, 3000000), (2, 2000000)] [] 2 = 1600000 := by decide
-- Within the cap: as computed.
example : nonResidentIn 6000000 [(1, 3000000)] shop 1 = 6000000 := by decide

example : (explain 2000000 10000000 1 branch).conclusion = true := by decide
example : (explain 2000000 10000000 1 stores).conclusion = false := by decide

end Canteen.Tests.IndividualAllocation
