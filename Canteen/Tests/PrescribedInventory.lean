import Canteen.ITA.S10.PrescribedInventory

/-!
# Tests: the prescribed manner of valuing inventory, and the unit-price method for livestock, ITR 1800 to 1802

Constructed examples.
-/

namespace Canteen.Tests.PrescribedInventory

open Canteen Canteen.ITA Canteen.ITA.Inventory Canteen.ITA.PrescribedInventory

/-! ## 1801 -/

-- A grain dealer: wheat that cost $50,000 worth $60,000, and canola that cost $40,000 worth $30,000.
def wheat : Item := { description := "wheat", cost := 5000000, value := 6000000 }
def canola : Item := { description := "canola", cost := 4000000, value := 3000000 }
-- 10(1): $50,000 + $30,000 = $80,000; 1801: $60,000 + $30,000 = $90,000, all at market.
example : closing .business [wheat, canola] = 8000000 := by decide
example : marketClosing [wheat, canola] = 9000000 := by decide
-- Supplies at replacement cost; a derivative is not inventory.
def twine : Item := { description := "twine", kind := .supplies, cost := 50000, value := 0, replacementCost := 60000 }
def hedge : Item := { description := "futures", kind := .derivative, cost := 0, value := 100000 }
example : marketClosing [twine, hedge] = 60000 := by decide

/-! ## 1802 -/

-- A cow-calf operation elects for 2024. At the end of 2023 it had 100 cows worth $180,000: a unit price of $1,800.
def cows : AnimalClass := ⟨"cows", 120, 30000000, 100, 18000000, 0, .none⟩
example : cows.unitPrice = 180000 := by decide
-- At the end of 2026, 120 cows: $216,000, though worth $300,000.
def election : Election := ⟨2024, none⟩
example : cows.closing (some election) 2026 false .market = 21600000 := by decide
-- (4): in a bad year the 120 cows are worth $150,000: it may value them at that.
def badYear : AnimalClass := { cows with marketValue := 15000000 }
example : badYear.closing (some election) 2026 true .market = 15000000 := by decide
example : badYear.closing (some election) 2026 false .market = 21600000 := by decide
-- (3)(b): replacement heifers were not in the 2023 inventory: the Minister's $1,500.
def heifers : AnimalClass := ⟨"heifers", 30, 5400000, 0, 0, 150000, .none⟩
example : heifers.closing (some election) 2026 false .market = 4500000 := by decide
-- (1): registered bulls are valued otherwise: here at the lower of $40,000 cost and $36,000 value.
def bulls : AnimalClass := ⟨"bulls", 4, 3600000, 4, 2000000, 0, .registered⟩
example : bulls.closing (some election) 2026 false (.lowerOfCostAndValue 4000000) = 3600000 := by decide
-- Feeder cattle bought for the feedlot: at market under 1801.
def feeders : AnimalClass := ⟨"feeders", 200, 40000000, 0, 0, 0, .feedlot⟩
example : feeders.closing (some election) 2026 false .market = 40000000 := by decide
-- (2): revoked in 2026: the cows are back on the fallback that year.
example : cows.closing (some ⟨2024, some 2026⟩) 2026 false .market = 30000000 := by decide
example : cows.closing (some ⟨2024, some 2026⟩) 2025 false .market = 21600000 := by decide
-- Before the first elected year: not elected.
example : cows.closing (some election) 2023 false .market = 30000000 := by decide
-- A further election after revoking needs the Minister.
example : mayElectAgain true false = false ∧ mayElectAgain true true = true ∧ mayElectAgain false false = true := by
  decide

/-! ## 1800 -/

example : recordsSufficient true true true = true ∧ recordsSufficient true false true = false := by decide

end Canteen.Tests.PrescribedInventory
