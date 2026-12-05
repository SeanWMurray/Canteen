import Canteen.ITA.S138.MultinationalInsurers

/-!
# Tests: 138(1), (2) to (2.6), (4.01), (4.4) to (5.1), (8), (10), (15)

Constructed examples.
-/

namespace Canteen.Tests.MultinationalInsurers

open Canteen Canteen.ITA Canteen.ITA.MultinationalInsurers

-- (1): a mutual promising to pay on members' deaths carries on an insurance business.
example : insuranceBusiness false true = true ∧ insuranceBusiness false false = false := by decide

-- (2): a Canadian life insurer with a US branch: only the $4,000,000 of revenue and $500,000 gain on designated
-- insurance property count.
def holdings : List Holding := [⟨true, 4000000_00, 500000_00, 0⟩, ⟨false, 3000000_00, 200000_00, 100000_00⟩]
example : investmentRevenue {} holdings = 4000000_00 := by decide
example : gains {} holdings = (500000_00, 0) := by decide
-- A purely Canadian insurer counts everything.
example : investmentRevenue { inAndOutsideCanada := false } holdings = 7000000_00 := by decide
-- (10): mark-to-market rules for undesignated property of a multinational: no.
example : markToMarketRules {} false = false ∧ markToMarketRules {} true = true := by decide

-- 138(12): a Bermuda business with 85% of $10,000,000 of premiums from arm's length foreign risks: designated; 95%: not.
example : designatedForeign 10000000_00 8500000_00 = true := by decide
example : designatedForeign 10000000_00 9500000_00 = false := by decide
-- Exactly 90%: still designated (not more than 90%).
example : designatedForeign 10000000_00 9000000_00 = true := by decide

-- (2.1), (2.5): designated for the first time, with $1,200,000 of specified Canadian risk income, $300,000 of reserves
-- deemed claimed the year before, and $100,000 of ceding income ($40,000 already counted).
def bermuda : ForeignBusiness where
  netPremiums := 10000000_00
  armsLengthForeignPremiums := 8500000_00
  specifiedRiskIncome := 1200000_00
  firstYear := true
  deemedPriorReserves := 300000_00
  cedingIncome := 100000_00
  cedingAlreadyIncluded := 40000_00

example : addedToCanada bermuda = 1560000_00 := by decide
example : addedToCanada { bermuda with armsLengthForeignPremiums := 9500000_00 } = 60000_00 := by decide

-- (2.2), (2.6): an insurance swap deemed by 95(2)(a.21), or a series to avoid (2.1).
example : ({ by95_2a21 := true } : InsuredRisk).specifiedCanadian = true := by decide
example : ({ avoidance := .judged "swap-purpose" true } : InsuredRisk).specifiedCanadian = true := by decide
example : ({} : InsuredRisk).specifiedCanadian = false := by decide
-- (2.4): the insurer's activities join its Canadian business; its affiliate's are a non-active business.
example : treatment true .insurer = .canadianInsuranceBusiness ∧ treatment true .foreignAffiliate = .nonActiveBusiness := by decide

-- (4.4): idle land with a $50,000 prescribed amount: included and added to its cost; (4.5) a building lent to a
-- subsidiary, $80,000: added to the subsidiary's shares, or by election to the building's capital cost.
example : (⟨.idleLand, true, 50000_00, false, false⟩ : Period).included = 50000_00 := by decide
example : (⟨.idleLand, true, 50000_00, false, false⟩ : Period).addedTo = .landCost := by decide
example : (⟨.buildingUnderConstruction, false, 80000_00, true, false⟩ : Period).addedTo = .sharesOfTransferee := by decide
example : (⟨.buildingUnderConstruction, false, 80000_00, true, true⟩ : Period).addedTo = .transfereeBuildingCapitalCost := by decide
-- (4.6): occupied on March 1 before completion on June 30.
example : completed ⟨2026, 6, 30⟩ ⟨2026, 3, 1⟩ = ⟨2026, 3, 1⟩ := by decide

-- (5)(b): $900,000 of interest on borrowing for designated property, $100,000 on policy deposits and $250,000 on
-- other borrowing: $1,000,000 deductible.
example : interestDeductible {} [(.designatedProperty, 900000_00), (.policyDeposits, 100000_00), (.other, 250000_00)] = 1000000_00 := by decide
example : premiumReserveAllowed true = false := by decide
-- (5.1), (8): foreign tax on the insurance business: no relief.
example : foreignTaxRelief true true = false := by decide

example : (explain {} holdings).conclusion = true := by decide

end Canteen.Tests.MultinationalInsurers
