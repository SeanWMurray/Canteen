import Canteen.ITA.S111.ForeignCurrencyDebtLoss

/-!
# Tests: 111(12)

Constructed examples.
-/

namespace Canteen.Tests.ForeignCurrencyDebtLoss

open Canteen Canteen.ITA Canteen.ITA.ForeignCurrencyDebtLoss

-- US$1,000,000 borrowed at 1.25 and owed at 1.40 when control is acquired: a deemed property with an adjusted cost
-- base of $1,400,000 worth $1,250,000, so a $150,000 capital loss in the year ended before.
def weak : Debt := { principal := 1000000_00, rateBorrowed := 1250000, rateNow := 1400000 }
example : weak.acb = 1400000_00 ∧ weak.value = 1250000_00 ∧ weak.lossRealized = 150000_00 := by decide
-- The Canadian dollar strengthened to 1.10: a $150,000 gain the corporation may designate to realize.
def strong : Debt := { weak with rateNow := 1100000 }
example : strong.lossRealized = 0 ∧ strong.designableGain = 150000_00 := by decide
-- A second event after $150,000 was realized before, the rate now 1.45: only the further $50,000.
example : ({ weak with rateNow := 1450000, earlierLosses := 150000_00 } : Debt).lossRealized = 50000_00 := by decide

example : (explain weak).conclusion = true := by decide

end Canteen.Tests.ForeignCurrencyDebtLoss
