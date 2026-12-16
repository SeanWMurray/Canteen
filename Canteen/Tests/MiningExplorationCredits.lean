import Canteen.ITA.S127.MiningExplorationCredits

/-!
# Tests: the mineral exploration tax credits and the pre-production mining credit, 127(9)

Constructed examples.
-/

namespace Canteen.Tests.MiningExplorationCredits

open Canteen Canteen.ITA Canteen.ITA.MiningExplorationCredits

-- An individual buys flow-through shares of a gold explorer in June 2025; $100,000 of surface drilling is renounced:
-- 15%, $15,000.
def gold : FlowThrough := { amount := 100000_00, incurred := ⟨2025, 9, 1⟩, agreement := ⟨2025, 6, 1⟩ }
example : gold.mining = true ∧ gold.credit = 15000_00 := by decide
-- Under a 2024 agreement: outside the window.
example : ({ gold with agreement := ⟨2024, 6, 1⟩ } : FlowThrough).credit = 0 := by decide
-- Bulk sampling: not "specified sampling", so excluded.
example : ({ gold with excludedSampling := true } : FlowThrough).credit = 0 := by decide

-- A lithium explorer whose plan an engineer certified: 30%, $30,000.
def lithium : FlowThrough := { gold with primarilyCritical := true, certified := true }
example : lithium.critical = true ∧ lithium.credit = 30000_00 := by decide
-- Without the certification: the 15% credit.
example : ({ lithium with certified := false } : FlowThrough).credit = 15000_00 := by decide
-- A trust holding the shares: none.
example : ({ lithium with individual := false } : FlowThrough).credit = 0 := by decide
example : Mineral.lithium.critical = true ∧ Mineral.gold.critical = false := by decide

example : individualCredit [gold, lithium] = 45000_00 := by decide

-- A gold miner's own exploration in 2012: 10%; in 2013: 5%; in 2020: nil.
def explore : PreProduction := { amount := 2000000_00, incurred := ⟨2012, 5, 1⟩, part := .exploration }
example : explore.credit = 200000_00 := by decide
example : ({ explore with incurred := ⟨2013, 5, 1⟩ } : PreProduction).credit = 100000_00 := by decide
example : ({ explore with incurred := ⟨2020, 5, 1⟩ } : PreProduction).credit = 0 := by decide
-- New mine development in 2014: 7%, or 10% if construction had begun before March 29, 2012; in 2015 under (g.4): 5%.
def develop : PreProduction := { amount := 2000000_00, incurred := ⟨2014, 5, 1⟩, part := .development false }
example : develop.credit = 140000_00 := by decide
example : ({ develop with grandfathered := true } : PreProduction).credit = 200000_00 := by decide
example : ({ develop with incurred := ⟨2015, 5, 1⟩, part := .development true } : PreProduction).credit = 100000_00 :=
  by decide
-- Renounced to it by a subsidiary it does not wholly own: none.
example : ({ explore with renounced := true } : PreProduction).credit = 0 := by decide

example : (explain [gold]).conclusion = true := by decide

end Canteen.Tests.MiningExplorationCredits
