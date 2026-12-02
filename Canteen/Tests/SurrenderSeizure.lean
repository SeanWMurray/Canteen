import Canteen.ITA.S79.SurrenderSeizure

/-!
# Tests: property surrendered to and seized by a creditor, 79, 79.1

A debtor surrenders a building worth $900,000 (cost amount $800,000) to the bank holding its $1,000,000 mortgage.
Constructed examples.
-/

namespace Canteen.Tests.SurrenderSeizure

open Canteen Canteen.ITA Canteen.ITA.SurrenderSeizure

def building : Surrender := { creditorDebts := 100000000, costAmount := 80000000, totalValue := 90000000 }

-- 79(3): proceeds of $1,000,000, the debt settled.
example : building.proceeds 90000000 = 100000000 := by decide
-- Land ($600,000) and building ($300,000) surrendered together: the $1,000,000 shared by value.
example : building.proceeds 60000000 = 66666666 ∧ building.proceeds 30000000 = 33333333 := by decide
-- D: a $200,000 second mortgage that ceases to be secured, with a $1,500,000 cost amount: $1,200,000.
example : ({ building with unsecuredDebts := 20000000, costAmount := 150000000 }).total = 120000000 := by decide
-- E: surrendered to a related creditor below value ($1,500,000): proceeds at value.
example : ({ building with nonArmsLength := true, totalValue := 150000000 }).total = 150000000 := by decide

-- 79.1(6): the bank's cost is the $1,000,000 it was owed; plus $50,000 to protect its interest; less a $100,000 reserve.
def bank : Seizure := { specifiedCost := 100000000, totalValue := 90000000, debtCost := 100000000 }
example : bank.cost 90000000 = 100000000 ∧ ({ bank with protection := 5000000, reserves := 10000000 }).cost 90000000 = 95000000 := by decide
-- 79.1(7): a capital debt is disposed of at its cost; any remainder costs nothing.
example : bank.debtProceeds = 100000000 ∧ ({ bank with remainsOwing := true }).remainingCost = 0 := by decide
-- A lender's ordinary-course loan with a $1,000,000 cost amount, the property worth $800,000 of it: $200,000 is a bad debt.
def lender : Seizure := { specifiedCost := 80000000, totalValue := 80000000, capitalDebt := false, debtCost := 100000000 }
example : lender.badDebt = 20000000 ∧ ({ lender with remainsOwing := true }).remainingCost = 20000000 := by decide

end Canteen.Tests.SurrenderSeizure
