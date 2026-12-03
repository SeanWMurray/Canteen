import Canteen.ITA.S219.CorporateEmigration

/-!
# Tests: corporate emigration, 128.1(4)(a), (b), 219.1 and 219.3

Constructed examples.
-/

namespace Canteen.Tests.CorporateEmigration

open Canteen Canteen.ITA Canteen.ITA.CorporateEmigration

/-- Land worth $5,000,000 (cost $2,000,000); equipment worth $800,000 (capital cost $1,000,000, undepreciated $500,000);
inventory worth $1,200,000 (cost $900,000). -/
def assets : List Property :=
  [⟨500000000, 200000000, .capital⟩, ⟨80000000, 100000000, .depreciable 100000000 50000000⟩, ⟨120000000, 90000000, .inventory⟩]

-- 128.1(4)(b): a $3,000,000 gain on the land; $300,000 of recapture and $300,000 of inventory profit.
example : gains assets = 300000000 ∧ income assets = 60000000 ∧ value assets = 700000000 := by decide

-- 219.1: $7,000,000 of property, $1,000,000 of paid-up capital and $2,000,000 of debts: 25% of $4,000,000.
example : ({ property := assets, paidUpCapital := 100000000, debts := 200000000 } : Facts).tax = 100000000 := by decide
-- 219.3: moving to a country whose treaty caps dividends to a parent at 5%: $200,000; not if a main reason was the tax.
example : ({ property := assets, paidUpCapital := 100000000, debts := 200000000, treatyRateBp := some 500 } : Facts).tax = 20000000 := by decide
example : ({ property := assets, paidUpCapital := 100000000, debts := 200000000, treatyRateBp := some 500, avoidancePurpose := .judged "J-EMIGRATION-PURPOSE" true } : Facts).tax = 100000000 := by
  decide
-- 219.1(2): becoming a foreign affiliate of a Canadian parent controlled by non-residents: the paid-up capital is ignored.
example : ({ property := assets, paidUpCapital := 100000000, debts := 200000000, affiliateDumping := true } : Facts).tax = 125000000 := by decide
-- 219.1(1)(c): $10,000 of pre-1996 branch tax adds $40,000 to B.
example : ({ property := assets, paidUpCapital := 100000000, debts := 200000000, priorTax := 1000000 } : Facts).b = 304000000 := by decide
-- A corporation whose debts exceed its property pays nothing.
example : ({ property := assets, paidUpCapital := 0, debts := 800000000 } : Facts).tax = 0 := by decide

end Canteen.Tests.CorporateEmigration
