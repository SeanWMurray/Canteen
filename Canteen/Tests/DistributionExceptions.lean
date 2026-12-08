import Canteen.ITA.S107.DistributionExceptions

/-!
# Tests: 107(2)(d), (2.001), (2.002), (2.11), (4), (5), (5.1)

Constructed examples.
-/

namespace Canteen.Tests.DistributionExceptions

open Canteen Canteen.ITA Canteen.ITA.DistributionExceptions

-- A Canadian family trust distributing shares to a resident beneficiary: rolled out. Electing under (2.001): at value.
example : ({} : Distribution).atValue = false := by decide
example : ({ trustElects := true } : Distribution).atValue = true := by decide
-- An offshore trust distributing foreign shares: it cannot elect; the beneficiary can ((2.002)), its interest then
-- costing nil.
example : ({ trustResident := false, trustElects := true } : Distribution).atValue = false := by decide
def offshore : Distribution := { trustResident := false, beneficiaryElects := true }
example : offshore.atValue = true ∧ offshore.interestCostAmount 50000_00 = 0 := by decide
-- An offshore trust's Canadian real estate (taxable Canadian property): the trust may elect, the beneficiary may not.
example : ({ trustResident := false, taxableCanadianProperty := true, beneficiaryElects := true } : Distribution).atValue = false := by decide
example : ({ trustResident := false, taxableCanadianProperty := true, trustElects := true } : Distribution).atValue = true := by decide

-- (4): an alter ego trust distributing to the settlor's children after the settlor's death: at value; to the settlor
-- while alive: rolled out.
example : ({ lifeTrust := some { toLifeBeneficiary := false } } : Distribution).atValue = true := by decide
example : ({ lifeTrust := some { toLifeBeneficiary := true } } : Distribution).atValue = false := by decide

-- (5): to a non-resident beneficiary: at value; non-resident-owned investment corporation shares: rolled out.
example : ({ beneficiaryNonResident := true } : Distribution).atValue = true := by decide
example : ({ beneficiaryNonResident := true, excludedFrom5 := true } : Distribution).atValue = false := by decide

-- 107(2)(d): a building with a capital cost of $500,000 to the trust, distributed at a cost of $320,000: capital cost
-- $500,000, with $180,000 deemed allowed.
example : depreciableCost 500000_00 320000_00 = (500000_00, 180000_00) := by decide

-- 107(2.11): $300,000 of income, $120,000 from a distribution of shares to a non-resident and $60,000 to a resident:
-- electing (a), $180,000 allocable; electing (b), $120,000; Canadian cash never counts.
def gains : List DistributionGain := [{ gain := 120000_00, toNonResident := true }, { gain := 60000_00 },
  { gain := 10000_00, canadianCash := true }]
example : allocableIncome 300000_00 gains .nonResidents = 180000_00 ∧ allocableIncome 300000_00 gains .all = 120000_00 ∧
    allocableIncome 300000_00 gains .none = 300000_00 := by decide

-- 107(5.1): $90,000 of tax, $40,000 without the distributions taxed only by (5): instalments on $40,000.
example : instalmentTax 90000_00 40000_00 = 40000_00 := by decide

example : (explain offshore).conclusion = true := by decide

end Canteen.Tests.DistributionExceptions
