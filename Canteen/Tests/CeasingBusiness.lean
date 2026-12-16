import Canteen.ITA.S22.CeasingBusiness

/-!
# Tests: selling or ceasing a business, sections 22, 23 and 25

Constructed examples.
-/

namespace Canteen.Tests.CeasingBusiness

open Canteen Canteen.ITA Canteen.ITA.CeasingBusiness

-- Maria sells her landscaping business, receivables included, to a buyer who will run it. The receivables have a face
-- value of $80,000 ($5,000 of it already written off as bad) and are sold for $68,000; they elect jointly. She deducts
-- $7,000 (75,000 − 68,000), and the buyer includes $7,000.
def ar : Debt := { description := "Trade receivables", face := 75000_00 }
def bad : Debt := { description := "Written-off account", face := 5000_00, writtenOff := true,
                    deductedBefore := 5000_00 }
def sale : Sale := { substantiallyAll := true, purchaserContinues := true, jointElection := true, debts := [ar, bad],
                     consideration := 68000_00 }
example : sale.face = 75000_00 ∧ sale.vendorDeduction = 7000_00 ∧ sale.purchaserInclusion = 7000_00 := by decide
-- The buyer may reserve for and write off the trade receivables, not the account Maria wrote off; collecting $2,000 of
-- that account is its income.
example : sale.purchaserMayDeduct ar = true ∧ sale.purchaserMayDeduct bad = false := by decide
example : sale.recoveryIncome bad 2000_00 = 2000_00 := by decide
-- Without the election, or if the buyer will not continue the business, 22 does not apply.
example : ({ sale with jointElection := false } : Sale).vendorDeduction = 0 ∧
    ({ sale with purchaserContinues := false } : Sale).vendorDeduction = 0 := by decide

-- 23: after closing, she sells the remaining plant stock costing $12,000 for $9,000: a $3,000 business loss.
example : inventoryIncome true 9000_00 12000_00 = -3000_00 := by decide

-- 25: her fiscal period (calendar year) would end December 31, 2026; she sells on May 31 and elects: it ends December
-- 31. Having moved to Portugal by then, she cannot.
def maria : Proprietor := { disposed := ⟨2026, 5, 31⟩, normalEnd := ⟨2026, 12, 31⟩, elects := true }
example : maria.fiscalEnd = ⟨2026, 12, 31⟩ ∧ maria.section13_8 = false := by decide
example : ({ maria with residentAtEnd := false } : Proprietor).fiscalEnd = ⟨2026, 5, 31⟩ := by decide
-- With the 249.1(4) alternative method, no extension.
example : ({ maria with alternativeMethod := true } : Proprietor).fiscalEnd = ⟨2026, 5, 31⟩ := by decide

example : (explain sale).conclusion = true := by decide

end Canteen.Tests.CeasingBusiness
