import Canteen.ITA.S80_1.ExpropriationAssets

/-!
# Tests: 80.1

Constructed examples.
-/

namespace Canteen.Tests.ExpropriationAssets

open Canteen Canteen.ITA Canteen.ITA.ExpropriationAssets

-- 80.1(1): a mining company's subsidiary shares (cost amount $6,000,000) expropriated for $10,000,000 of government
-- bonds in two series. Designating $7,000,000 in all: proceeds $7,000,000, valid; $5,000,000: invalid.
def bonds : List Asset := [⟨6000000_00, some 4000000_00⟩, ⟨4000000_00, some 3000000_00⟩]
example : proceeds bonds = 7000000_00 ∧ validDesignations bonds 6000000_00 = true := by decide
example : validDesignations [⟨6000000_00, some 3000000_00⟩, ⟨4000000_00, some 2000000_00⟩] 6000000_00 = false := by decide
-- No designation: the principal; a designation above the principal: the principal.
example : (Asset.mk 4000000_00 none).cost = 4000000_00 ∧ (Asset.mk 4000000_00 (some 5000000_00)).cost = 4000000_00 := by decide
-- (9): the two series as one.
example : consolidate bonds = ⟨10000000_00, some 7000000_00⟩ := by decide

-- (2): $800,000 of interest with $200,000 of foreign tax on an asset with a $7,000,000 ACB and $10,000,000 adjusted
-- principal: $200,000 added to the ACB, and the whole $800,000 deducted.
def start : Position := ⟨7000000_00, 10000000_00⟩
example : taxAddition 7000000_00 800000_00 200000_00 = 200000_00 := by decide
example : interestDeduction start 800000_00 200000_00 = 800000_00 := by decide
example : start.afterInterest 800000_00 200000_00 = ⟨6400000_00, 9400000_00⟩ := by decide
-- A small ACB of $100,000: only $33,333.33 of the tax is added; the rest is creditable.
example : taxAddition 100000_00 800000_00 200000_00 = 33333_33 ∧ creditableTax 100000_00 800000_00 200000_00 = 166666_67 := by decide
-- Two years: interest each year, then $9,400,000 repaid with the second interest (interest first, (3)): $1,600,000 of
-- deductions, $600,000 of income, nothing left.
example : (start.run [{ interest := 800000_00, foreignTax := 200000_00 },
    { interest := 800000_00, foreignTax := 200000_00, capital := 9400000_00 }]).1 = 1600000_00 := by decide
example : (start.run [{ interest := 800000_00, foreignTax := 200000_00 },
    { interest := 800000_00, foreignTax := 200000_00, capital := 9400000_00 }]).2.1 = 600000_00 := by decide
example : (start.run [{ interest := 800000_00, foreignTax := 200000_00 },
    { interest := 800000_00, foreignTax := 200000_00, capital := 9400000_00 }]).2.2 = ⟨0, 0⟩ := by decide

-- (4): bonds received from the affiliate as a $5,000,000 dividend in kind, $3,000,000 deductible under 113: $2,000,000
-- deducted, $2,000 off each of 1,000 shares; a later $500,000 loss on the shares: nil.
example : affiliateDeduction 5000000_00 3000000_00 = 2000000_00 ∧ perShareReduction 2000000_00 1000 = 2000_00 := by decide
example : nilAfterElection true 500000_00 = 0 := by decide
-- (5): $4,000,000 of bonds settling a $3,000,000 loan: a $1,000,000 dividend if a class is designated.
example : settlementDividend true 4000000_00 3000000_00 = 1000000_00 ∧ settlementDividend false 4000000_00 3000000_00 = 0 := by decide

example : (explain bonds 6000000_00).conclusion = true := by decide

end Canteen.Tests.ExpropriationAssets
