import Canteen.ITA.S56.RetirementCompensation

/-!
# Tests: retirement compensation arrangements, the employee's side (56(1)(x), (y), (z), 56(10) to (12), 60(t), (u))

Constructed examples.
-/

namespace Canteen.Tests.RetirementCompensation

open Canteen Canteen.ITA Canteen.ITA.RetirementCompensation

-- Hugo receives $50,000 from his RCA. He contributed $30,000 himself without deducting it (his employer contributed
-- less than he did): $30,000 of the $50,000 is deducted.
def hugo : Basis := { contributions := 3000000 }
example : distributionDeduction 5000000 hugo = 3000000 := by decide

-- Next year he receives $50,000 more: nothing left to deduct.
def hugoNext : Basis := { contributions := 3000000, deductedBefore := 3000000 }
example : distributionDeduction 5000000 hugoNext = 0 := by decide

-- An employer-funded RCA: all taxed.
example : distributionDeduction 5000000 {} = 0 := by decide

-- Hugo sells his interest for $80,000, having paid $20,000 for part of it while resident and contributed $30,000:
-- $50,000 is deducted from the $80,000 included.
def hugoSale : Basis := { contributions := 3000000, acquisitionCost := 2000000 }
example : dispositionDeduction 8000000 hugoSale = 5000000 := by decide

-- The RCA trust lets Hugo live rent-free in a condo worth $24,000 a year: $24,000 received.
example : deemedReceipt 2400000 0 = 2400000 := by decide

-- A plan pays $10,000 when its RCA part holds $6,000, and the plan is silent: $6,000 comes from the RCA.
example : fromRca 1000000 600000 false = 600000 := by decide

example : (explain 5000000 hugo).conclusion = true := by decide
