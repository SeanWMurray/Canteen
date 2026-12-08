import Canteen.ITA.S73.FamilyFarmRules

/-!
# Tests: 73(2), (5), 70(5.4), (9.8), 75.1

Constructed examples.
-/

namespace Canteen.Tests.FamilyFarmRules

open Canteen Canteen.ITA Canteen.ITA.FamilyFarmRules

-- 73(2): a tractor that cost $90,000 passes to a spouse at its $50,000 share of undepreciated capital cost: capital
-- cost $90,000, $40,000 deemed allowed.
example : capitalCost 90000_00 50000_00 = 90000_00 ∧ deemedAllowed 90000_00 50000_00 = 40000_00 := by decide

-- 73(5): a $60,000 NISA Fund No. 2 balance disposed of: $60,000 deemed paid; on a breakdown under a separation
-- agreement with the election, nothing; rolled into a farm corporation under 85 for $45,000, $45,000.
example : deemedPaid 60000_00 .ordinary = 60000_00 := by decide
example : deemedPaid 60000_00 (.breakdown true true) = 0 ∧ deemedPaid 60000_00 (.breakdown true false) = 60000_00 := by
  decide
example : deemedPaid 60000_00 (.to85Corporation 45000_00) = 45000_00 := by decide
-- 70(5.4): at death, the whole $60,000.
example : deemedPaid 60000_00 .death = 60000_00 := by decide

-- 70(9.8): a parent's land leased to the daughter's family farm corporation and farmed by it counts as used by the
-- parent; leased to an unrelated farmer, or the corporation using it mainly for storage rental, it does not.
example : usedByIndividual (.familyFarmCorporation .child) true = true := by decide
example : usedByIndividual .other true = false := by decide
example : usedByIndividual (.familyFarmCorporation .child) false = false := by decide
example : usedByIndividual (.familyFarmPartnership .other) true = false := by decide

-- 75.1: farmland gifted to a 15-year-old at cost; the child sells it, with $80,000 of taxable gains and $5,000 of
-- allowable losses: $75,000 taxed to the parent, none to the child.
def teen : ChildYear :=
  { transferBelowValue := true, under18AtYearEnd := true, taxableGains := 80000_00,
    allowableLosses := 5000_00 }
example : teen.transferorGain = 75000_00 ∧ teen.transferorLoss = 0 ∧ teen.childGains = 0 := by decide
-- The child turned 18 during the year: no attribution.
example : ({ teen with under18AtYearEnd := false } : ChildYear).transferorGain = 0 := by decide
-- Transferred at fair market value: no attribution.
example : ({ teen with transferBelowValue := false } : ChildYear).childGains = 80000_00 := by decide

example : (explain teen).conclusion = true := by decide

end Canteen.Tests.FamilyFarmRules
