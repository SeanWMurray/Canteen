import Canteen.ITA.Reg5900.AffiliateEarnings

/-!
# Tests: a foreign affiliate's active business earnings (Regulation 5907(1) "earnings", (2))

Constructed examples.
-/

namespace Canteen.Tests.AffiliateEarnings

open Canteen Canteen.ITA Canteen.ITA.AffiliateEarnings

-- An affiliate resident in the UK files a UK return: UK law governs. A Cayman affiliate with no return anywhere: the
-- Part I computation.
example : basis true false = .residenceLaw := by decide
example : basis false true = .businessCountryLaw := by decide
example : basis false false = .partI := by decide

-- The UK affiliate's taxable profit is $800,000 after deducting: a $50,000 local business tax that is an income tax;
-- 100% first-year relief of $500,000 on $500,000 of equipment (no excess) and, on older equipment costing $300,000 with
-- $250,000 already claimed, a $90,000 claim ($40,000 beyond the $50,000 left); a $60,000 loss carried forward.
-- Untaxed: $30,000 of exempt foreign branch profit from the business, and $20,000 of a regional grant. Included: a
-- $10,000 tax refund and a $25,000 capital gain. A $15,000 entertainment expense the UK will not deduct.
def uk : Year :=
  { amount := 80000000, taxDeducted := 5000000,
    depreciation := [⟨50000000, 50000000, 0, true⟩, ⟨9000000, 30000000, 25000000, true⟩],
    otherYearLossesDeducted := 6000000, revenues := [⟨3000000, false, false⟩], assistance := 2000000,
    taxRefundsIncluded := 1000000, capitalGainsIncluded := 2500000, expenses := [⟨1500000, .current, false, false, false⟩] }
example : (uk.depreciation.map (·.excess)).sum = 4000000 := by decide
-- Added 5 + 4 + 6 + 3 + 2 = $200,000; taken out 1 + 2.5 + 1.5 = $50,000: $950,000.
example : uk.additions = 20000000 := by decide
example : uk.deductions = 5000000 := by decide
example : uk.earnings = 95000000 := by decide

-- The excess claimed is ignored unless the taxpayer establishes it.
example : (Depreciation.excess ⟨9000000, 30000000, 25000000, false⟩) = 0 := by decide
-- Revenue already taxed, or rolled over to a sister affiliate: not added.
example : (Revenue.added ⟨3000000, true, false⟩) = 0 := by decide
example : (Revenue.added ⟨3000000, false, true⟩) = 0 := by decide
-- A non-deductible capital outlay or foreign tax: not taken out; non-deductible interest: taken out.
example : (Expense.deducted ⟨1500000, .capital, false, false, false⟩) = 0 := by decide
example : (Expense.deducted ⟨1500000, .incomeTax, false, false, false⟩) = 0 := by decide
example : (Expense.deducted ⟨1500000, .interest, false, false, false⟩) = 1500000 := by decide
-- An expense applicable to the added $30,000: taken out even though deductible.
example : (Expense.deducted ⟨700000, .current, true, true, false⟩) = 700000 := by decide

-- A loss year: a $400,000 loss, with $100,000 of non-deductible fines: earnings −$500,000.
example : ({ amount := -40000000, expenses := [⟨10000000, .current, false, false, false⟩] } : Year).earnings = -50000000 := by
  decide

-- Into the surplus accounts: the UK is a designated treaty country and the affiliate resides there: exempt earnings.
example : (toSurplus uk true true 5000000).activeExempt = 95000000 := by decide
example : (toSurplus uk false false 5000000).activeTaxable = 95000000 := by decide

#guard (explain uk).conclusion

end Canteen.Tests.AffiliateEarnings
