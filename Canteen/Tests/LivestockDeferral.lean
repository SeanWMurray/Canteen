import Canteen.ITA.S80_3.LivestockDeferral

/-!
# Tests: livestock and bees in drought and flood regions, 80.3

Constructed examples.
-/

namespace Canteen.Tests.LivestockDeferral

open Canteen Canteen.ITA Canteen.ITA.LivestockDeferral

-- (1) "breeding herd": 100 breeding animals, 30 heifers that have not calved and 50 cows that have: 5 heifers exceed
-- half the cows, so the herd is 95 (190 half-animals).
example : ({ breedingAnimals := 100, heifers := 30, cows := 50 } : Herd).halves = 190 := by decide
-- Heifers up to half the cows all count.
example : ({ breedingAnimals := 100, heifers := 20, cows := 50 } : Herd).halves = 200 := by decide
-- One calved cow: half a heifer counts.
example : ({ breedingAnimals := 2, heifers := 1, cows := 1 } : Herd).halves = 3 := by decide

-- A rancher in a prescribed drought region sells $50,000 of breeding cattle and buys $10,000, the herd falling from 95 to
-- 60 head (below 70%): 90% of $40,000 may be deferred.
def drought : Year := { prescribed := true, start := 190, finish := 120, sales := 5000000, acquisitions := 1000000 }
example : drought.reduced = true ∧ drought.rate = 90 ∧ drought.maxDeferral = 3600000 := by decide
-- Falling only to 75 head (above 70%): 30%.
example : ({ drought with finish := 150 } : Year).maxDeferral = 1200000 := by decide
-- Falling only to 85 head (above 85%): nothing.
example : ({ drought with finish := 170 } : Year).maxDeferral = 0 := by decide
-- A 20(1)(n) reserve of $5,000 on the sales: 90% of $35,000.
example : ({ drought with reserve := 500000 } : Year).maxDeferral = 3150000 := by decide
-- Not prescribed, or (6) the year of death: nothing.
example : ({ drought with prescribed := false } : Year).maxDeferral = 0 ∧
    ({ drought with excluded := true } : Year).maxDeferral = 0 := by decide

-- (4.1): a beekeeper's stock falling from 400 to 300 hives (75%), with $20,000 of breeding bees sold: 30%.
example : ({ prescribed := true, start := 400, finish := 300, sales := 2000000 } : Year).maxDeferral = 600000 := by decide

-- (2), (3): a $30,000 forced-destruction payment may be deducted in full.
example : forcedMax 3000000 false = 3000000 ∧ forcedMax 3000000 true = 0 := by decide

-- (5): $10,000 elected the next year, nothing the year after, the rest when the region stops being prescribed.
example : recapture 3600000 [{ elect := 1000000 }, {}, { periodOver := true }] = [1000000, 0, 2600000] := by decide
-- An election for more than remains brings in only what remains.
example : recapture 3600000 [{ elect := 5000000 }, { died := true }] = [3600000, 0] := by decide
-- (5)(b): emigrating without a fixed place of business.
example : recapture 3600000 [{ nonResident := true }] = [3600000] := by decide

example : (explain drought).conclusion = true := by decide

end Canteen.Tests.LivestockDeferral
