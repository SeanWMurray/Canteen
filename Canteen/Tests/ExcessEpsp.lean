import Canteen.ITA.S207_8.ExcessEpsp

/-!
# Tests: the tax on excess employees profit sharing plan amounts (207.8, 8(1)(o.2))

Constructed examples; rates are illustrative, in basis points.
-/

namespace Canteen.Tests.ExcessEpsp

open Canteen Canteen.ITA Canteen.ITA.ExcessEpsp

-- Lin owns half of her company and earns a $60,000 salary; the company allocates her $50,000 through its EPSP. 20% of
-- $60,000 is $12,000, so $38,000 is excess.
example : excess 5000000 6000000 = 3800000 := by decide

-- Living in Ontario with a top rate taken as 20.53%, and a 33% federal rate: tax of 53.53% on $38,000, and she deducts
-- the $38,000 from income.
example : tax 3300 (.province 2053) 3800000 0 = 2034140 := by decide
example : deduction 3800000 0 = 3800000 := by decide

-- In Quebec, only the federal rate: $12,540.
example : tax 3300 .quebec 3800000 0 = 1254000 := by decide

-- An allocation of $10,000 is within 20%: no excess.
example : excess 1000000 6000000 = 0 := by decide

-- If the Minister waives the tax on $8,000, the tax and the deduction both fall to $30,000's worth.
example : deduction 3800000 800000 = 3000000 := by decide

example : (explain 5000000 6000000 3300 .quebec).conclusion = true := by decide
