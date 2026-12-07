import Canteen.ITA.S13.VesselClasses

/-!
# Tests: 13(4.01), (14), (16), (17)

Constructed examples.
-/

set_option maxRecDepth 8000

namespace Canteen.Tests.VesselClasses

open Canteen Canteen.ITA Canteen.ITA.VesselClasses

-- 13(4.01): a barge lost on 2019-10-01 with a 13(4)(c)(ii) deadline of 2021-12-31: 657 paused days, to 2023-10-19.
example : pausedDays ⟨2019, 10, 1⟩ ⟨2021, 12, 31⟩ = 657 := by decide
example : extendedDeadline ⟨2019, 10, 1⟩ ⟨2021, 12, 31⟩ = ⟨2023, 10, 19⟩ := by decide

-- 13(14), (17): a ferry sold for $3,000,000 with $1,800,000 left in its class and $700,000 in its conversion class: the
-- classes merge, and $500,000 is recaptured.
def ferry : Vessel := { vesselClassUcc := 1800000_00, conversionUcc := 700000_00, proceeds := 3000000_00 }
example : ferry.mergedUcc = 2500000_00 ∧ ferry.recapture = 500000_00 := by decide
-- (16): elected into the class of the operator's other ship, with $4,000,000 of undepreciated capital cost: no
-- recapture, and that class drops to $3,500,000.
def elected : Vessel := { ferry with electedInto := some 4000000_00 }
example : elected.recapture = 0 ∧ elected.otherClassUcc = some 3500000_00 := by decide
-- Another class with only $200,000: $300,000 recaptured.
example : ({ ferry with electedInto := some 200000_00 } : Vessel).recapture = 300000_00 := by decide

example : (explain ferry).conclusion = true := by decide

end Canteen.Tests.VesselClasses
