import Canteen.ITA.S20.MiningTaxes

/-!
# Tests: provincial mining taxes, 20(1)(v) and Regulation 3900

Constructed examples.
-/

namespace Canteen.Tests.MiningTaxes

open Canteen Canteen.ITA Canteen.ITA.MiningTaxes

-- 3900(1): extraction, haulage to the pit edge and smelting to the prime metal are mining operations; rolling the metal
-- into sheet, iron ore taken beyond pellets, and rail haulage to port are not.
example : Activity.extraction.mining = true ∧ (Activity.transport true).mining = true ∧
    (Activity.processing false false).mining = true ∧ (Activity.processing false true).mining = false ∧
    (Activity.processing true true).mining = false ∧ (Activity.transport false).mining = false := by decide
-- A 2% net smelter return royalty held by a prospector is a non-Crown royalty; a provincial Crown royalty is not.
example : ({ productionBased := true, payee := .other } : Royalty).nonCrown = true ∧
    ({ productionBased := true, payee := .crownProvince } : Royalty).nonCrown = false := by decide

-- 3900(3): a provincial mining tax paid to the province, and a municipal payment in lieu of property tax on the mill,
-- are eligible; one in lieu of tax on the miners' housing, a general provincial corporate income tax, and a royalty tax
-- paid to a municipality are not.
def miningTax : Tax := { basis := .miningIncome }
def millInLieu : Tax := { basis := .miningIncome, payee := .municipalityInLieu false }
example : miningTax.eligible = true ∧ millInLieu.eligible = true ∧
    ({ millInLieu with payee := .municipalityInLieu true } : Tax).eligible = false ∧
    ({ miningTax with targeted := false } : Tax).eligible = false ∧
    ({ basis := .royalty, payee := .municipalityInLieu false } : Tax).eligible = false := by decide

-- A mine operator's 2026: $1,200,000 of provincial mining tax payable on 2026 income, $80,000 paid in lieu of
-- property tax on the mill, and $50,000 of royalty tax on a non-Crown royalty it receives. In 2026 it also pays
-- $30,000 of mining tax on its 2019 income, which it never deducted and which a reassessment of 2019 can no longer
-- reach, and $25,000 of 2023 tax, which 2023's open period still allows to be deducted there. It pays $9,000 of
-- interest to the province on the 2019 tax and $4,000 on a bank loan used to pay it.
def liabilities : List Liability :=
  [{ tax := miningTax, incomeYear := 2026, amount := 1200000_00 },
   { tax := millInLieu, incomeYear := 2026, amount := 80000_00 },
   { tax := { basis := .royalty }, incomeYear := 2026, amount := 50000_00 },
   { tax := miningTax, incomeYear := 2019, amount := 30000_00, paidYear := some 2026 },
   { tax := miningTax, incomeYear := 2023, amount := 25000_00, paidYear := some 2026 }]
def interestPaid : List InterestPayment :=
  [⟨true, true, 2026, 9000_00⟩, ⟨true, false, 2026, 4000_00⟩]

-- 2019 was first assessed on May 1, 2020 (a CCPC: three years); 2023 on May 1, 2024.
def y2019 : EarlierYear := { originalNotice := ⟨2020, 5, 1⟩ }
def y2023 : EarlierYear := { originalNotice := ⟨2024, 5, 1⟩ }
def barredOn (y : Nat) : Bool :=
  if y = 2019 then y2019.barred ⟨2026, 12, 31⟩ else if y = 2023 then y2023.barred ⟨2026, 12, 31⟩ else false
example : barredOn 2019 = true ∧ barredOn 2023 = false := by decide

-- Allowed for 2026: 1,330,000 current, 30,000 late, 9,000 interest: $1,369,000.
example : current 2026 liabilities = 1330000_00 ∧ late 2026 barredOn liabilities = 30000_00 ∧
    interest 2026 interestPaid = 9000_00 ∧ allowed 2026 barredOn liabilities interestPaid = 1369000_00 := by decide
-- Had the 2019 tax been deducted in 2024 already, or not been deductible for 2019, it is not allowed again; paid in
-- 2025 instead, it is not a 2026 amount.
def tax2019 : Liability := { tax := miningTax, incomeYear := 2019, amount := 30000_00, paidYear := some 2026 }
example : late 2026 barredOn [{ tax2019 with deductedBefore := true }] = 0 ∧
    late 2026 barredOn [{ tax2019 with deductibleThen := false }] = 0 ∧
    late 2026 barredOn [{ tax2019 with paidYear := some 2025 }] = 0 ∧ late 2026 barredOn [tax2019] = 30000_00 := by
  decide

example : (explain 2026 barredOn liabilities interestPaid).conclusion = true := by decide

end Canteen.Tests.MiningTaxes
