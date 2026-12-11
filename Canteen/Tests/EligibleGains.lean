import Canteen.ITA.S104.EligibleGains

/-!
# Tests: a trust's gains that keep the capital gains deduction (104(21.2))

Constructed examples.
-/

namespace Canteen.Tests.EligibleGains

open Canteen Canteen.ITA Canteen.ITA.EligibleGains

-- A family trust sells qualified small business corporation shares: a $900,000 taxable gain, designated
-- $300,000 to each of three beneficiaries; each is deemed to have a $300,000 taxable gain on such shares.
def ann : Beneficiary := { name := "Ann", designated := 30000000 }
def ben : Beneficiary := { name := "Ben", designated := 30000000 }
def cy : Beneficiary := { name := "Cy", designated := 30000000 }
def shares : Facts := { beneficiaries := [ann, ben, cy], eligibleTaxableCapitalGains := 90000000, smallBusinessShares := 90000000 }
example : sharesGain shares ann = 30000000 ∧ farmGain shares ann = 0 ∧ designatedEligible shares ann = 30000000 := by decide
-- Eligible taxable capital gains of only $600,000 (an earlier net capital loss, say): A is $600,000, so each gets $200,000.
example : sharesGain { shares with eligibleTaxableCapitalGains := 60000000 } ben = 20000000 := by decide
-- Gains from both kinds of property: $600,000 from a farm and $300,000 from shares; each beneficiary's $300,000 splits 2:1.
def mixed : Facts := { shares with farmOrFishing := 60000000, smallBusinessShares := 30000000 }
example : farmGain mixed cy = 20000000 ∧ sharesGain mixed cy = 10000000 := by decide
-- A 104(13.2) designation of $150,000 for Ann reduces her B and the trust's A.
def ann2 : Beneficiary := { ann with designated13_2 := 15000000 }
def reduced : Facts := { shares with beneficiaries := [ann2, ben, cy] }
example : amountA reduced = 75000000 ∧ amountD reduced = 75000000 ∧ sharesGain reduced ann2 = 15000000 ∧
    sharesGain reduced ben = 30000000 := by decide
-- Uneven designations: $600,000 and $300,000.
def heavy : Facts := { shares with beneficiaries := [{ ann with designated := 60000000 }, ben] }
example : sharesGain heavy { ann with designated := 60000000 } = 60000000 ∧ sharesGain heavy ben = 30000000 := by decide
-- Not a personal trust (a commercial trust): nothing.
example : designatedEligible { shares with personalTrust := false } ann = 0 := by decide
-- No eligible property sold: nothing.
example : designatedEligible { shares with smallBusinessShares := 0 } ann = 0 := by decide
example : (explain shares ann).conclusion = true := by decide

end Canteen.Tests.EligibleGains
