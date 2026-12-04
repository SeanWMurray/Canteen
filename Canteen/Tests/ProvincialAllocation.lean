import Canteen.ITA.Reg400.ProvincialAllocation

/-!
# Tests: taxable income earned in a province, ITA 124 and Regulations 400 to 413

Constructed examples. Places: 1 Ontario, 2 Quebec, 3 British Columbia, 99 the United States.
-/

namespace Canteen.Tests.ProvincialAllocation

open Canteen Canteen.ITA Canteen.ITA.ProvincialAllocation

-- $1,000,000 of taxable income; an Ontario office with $6M of revenue and $3M of wages, a Quebec plant with $4M and
-- $1M: Ontario half of 60% and 75%, Quebec half of 40% and 25%.
def two : List Establishment :=
  [{ place := 1, revenue := 600000000, wages := 300000000 }, { place := 2, revenue := 400000000, wages := 100000000 }]
example : allocate 100000000 two 1 = 67500000 ∧ allocate 100000000 two 2 = 32500000 := by decide
-- No establishment in British Columbia: nothing there.
example : allocate 100000000 two 3 = 0 := by decide
-- ITA 124: the 10% abatement on all $1,000,000.
example : abatement 100000000 two = 10000000 := by decide
-- (1): only in Ontario: all of it.
example : allocate 100000000 [{ place := 1, revenue := 600000000, wages := 300000000 }] 1 = 100000000 := by decide
-- (3)(c): no wages (all work contracted to others): revenue alone.
example : allocate 100000000 [{ place := 1, revenue := 600000000, wages := 0 }, { place := 2, revenue := 400000000, wages := 0 }] 1
    = 60000000 := by decide

-- A US branch with $2M of revenue and $1M of wages: income allocated to it is outside every province, so the abatement
-- falls.
def three : List Establishment := two ++ [{ place := 99, canadian := false, revenue := 200000000, wages := 100000000 }]
example : allocate 100000000 three 1 = 55000000 ∧ allocate 100000000 three 2 = 26666666 := by decide
example : abatement 100000000 three = 8166666 := by decide

-- (4): goods shipped to Quebec go to the Quebec establishment; to British Columbia (no establishment), to the Ontario
-- salesperson's; to the US (no establishment), to where they were made, by wages.
example : attributeSale [1, 2] { amount := 1000, destination := 2, negotiator := 1 } = [(2, 1000)] := by decide
example : attributeSale [1, 2] { amount := 1000, destination := 3, negotiator := 1 } = [(1, 1000)] := by decide
def abroad : Sale :=
  { amount := 1000, destination := 99, destinationForeign := true, negotiator := 1, madeIn := [(1, 300), (2, 100)] }
example : attributeSale [1, 2] abroad = [(1, 750), (2, 250)] := by decide
-- (6): a 30% partner counts 30% of the partnership's $10,000 of revenue.
example : partnershipShare 1000000 30 100 = 300000 := by decide

-- 403: an insurer with 25% of its net premiums from the province.
example : insurer 100000000 25 100 = 25000000 := by decide
-- 404: a bank with half its wages and 20% of its loans and deposits in the province.
example : bank 90000000 50 100 20 100 = 27000000 := by decide
-- 407: an airline with 40% of its ground assets and 10 of 100 weighted plane miles.
example : airline 100000000 40 100 10 100 = 17500000 := by decide
-- 411: a pipeline with 30% of its miles and half its wages.
example : halves 100000000 30 100 50 100 = 40000000 := by decide

example : (explain 100000000 two 1).conclusion = true := by decide

end Canteen.Tests.ProvincialAllocation
