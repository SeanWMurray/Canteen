import Canteen.ITA.S13.BuildingAndLand

/-!
# Tests: a building sold with its land (13(21.1))

A rental building with $400,000 of undepreciated capital cost (capital cost $500,000), worth $100,000, is sold
with its land (cost $200,000, worth $600,000): $100,000 for the building and $600,000 for the land. Constructed
examples.
-/

namespace Canteen.Tests.BuildingAndLand

open Canteen Canteen.ITA Canteen.ITA.BuildingAndLand

def sale : Facts :=
  { buildingProceeds := 10000000, landProceeds := 60000000, buildingValue := 10000000, landValue := 60000000,
    buildingCostAmount := 40000000, buildingCapitalCost := 50000000, landCostAmount := 20000000 }

-- (a): the building's proceeds become $400,000 (no terminal loss) and the land's $300,000 (a $100,000 gain, not
-- $400,000): the loss is set against the land's gain.
example : applies sale = true ∧ buildingProceeds sale = 40000000 ∧ landProceeds sale = 30000000 := by decide
-- Land worth less than its cost ($150,000): no gain to offset, so the terminal loss stands.
example : buildingProceeds { sale with landValue := 15000000, landProceeds := 15000000 } = 10000000 := by decide
-- (b): only the building sold, the land owned before: half the $300,000 shortfall is added back: $250,000.
example : buildingProceeds { sale with landDisposed := false, landOwnedBefore := true } = 25000000 := by decide
-- Sold for $450,000, above its tax value: unchanged.
example : buildingProceeds { sale with buildingProceeds := 45000000 } = 45000000 := by decide

end Canteen.Tests.BuildingAndLand
