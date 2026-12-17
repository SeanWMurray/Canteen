import Canteen.ITA.Reg5900.ConsolidatedFat

/-!
# Tests: foreign accrual tax paid through foreign consolidation or loss transfers (Regulations 5907(1.3) to (1.7))

Constructed examples.
-/

namespace Canteen.Tests.ConsolidatedFat

open Canteen Canteen.ITA Canteen.ITA.ConsolidatedFat

-- A US controlled affiliate (wholly owned by Canco, a public corporation) earns $1,000,000 of FAPI. It files a US
-- consolidated return with its US sister, whose losses wipe out the group's tax; it pays the sister $210,000, the tax it
-- would have paid alone.
def us : ForeignAccrualPropertyIncome.Affiliate := { propertyIncome := 100000000 }
def holding : ForeignAccrualPropertyIncome.Holding := { participatingBp := 10000 }
def consolidated : Payment := ⟨.consolidated, 21000000, 21000000, 0, 0, none, false⟩
example : consolidated.fatNow = 21000000 := by decide
-- 91(4): $210,000 × 4 = $840,000 deducted against the $1,000,000 included.
example : deductionNow us holding consolidated = 84000000 := by decide

-- A UK loss transfer: the affiliate pays the transferor $190,000, but the tax it would otherwise have paid is $150,000.
-- $30,000 of that relates to losses that would not be FAPL of a Canadian group CFA (an active business loss), and
-- $20,000 to a capital loss the affiliate could not have deducted against its FAPI.
def uk : Payment := ⟨.lossTransfer, 19000000, 15000000, 3000000, 2000000, some 3, true⟩
example : uk.prescribed = 15000000 := by decide
example : uk.after14 = 12000000 ∧ uk.reduction14 = 3000000 := by decide
example : uk.fatNow = 10000000 := by decide
-- The group absorbs its losses in year 3, and Canco shows no other losses were used: the $30,000 is foreign accrual
-- tax then.
example : uk.fatLater 3 = 3000000 ∧ uk.fatLater 2 = 0 := by decide
-- Absorbed only in year 6, or without showing no other losses were used: never recovered.
example : ({ uk with absorbedIn := some 6 } : Payment).fatLater 6 = 0 := by decide
example : ({ uk with shownNoOtherLosses := false } : Payment).fatLater 3 = 0 := by decide

#guard (explain uk).conclusion
#guard !(explain ⟨.consolidated, 0, 5000000, 0, 0, none, false⟩).conclusion
