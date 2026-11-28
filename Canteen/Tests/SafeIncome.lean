import Canteen.ITA.S55.SafeIncome

/-!
# Tests: safe income (55(5)(a) to (e))

Holdco owns all of Opco, a private corporation. From 2015 to 2024 Opco earned $500,000 of income,
paid $120,000 of tax on it and $80,000 of dividends: $300,000 is on hand and contributes to the gain
on Holdco's shares. On 2025-03-01 Holdco agrees to sell Opco to an unrelated buyer, and Opco pays
Holdco a $1,000,000 dividend on 2025-04-15. Constructed examples.
-/

namespace Canteen.Tests.SafeIncome

open Canteen Canteen.ITA Canteen.ITA.SafeIncome

def opco : Period :=
  { corporation := "Opco", status := .privateCorporation, start := ⟨2015, 1, 1⟩, «end» := ⟨2024, 12, 31⟩,
    income := 50000000, notContributing := 20000000, contributes := .judged "J-SAFE" true }

def sidt : Date := (IntercorporateDividends.safeIncomeDeterminationTime [⟨2025, 3, 1⟩] ⟨2025, 4, 15⟩).1

def facts : Facts := { periods := [opco, { opco with start := ⟨2025, 1, 1⟩, «end» := ⟨2025, 12, 31⟩, income := 40000000, notContributing := 0 }], determinationTime := sidt }

-- (5)(a): the 2025 income, after the safe-income determination time, does not count: $300,000.
example : total facts = 30000000 := by decide +kernel
#guard (explain facts).reliesOn == ["J-SAFE"]
-- Wired into 55(2): the $700,000 over it is a capital gain.
def dividend : IntercorporateDividends.Facts :=
  { description := "the dividend from Opco before the sale", amount := 100000000, reducesGain := .judged "J-55" true,
    safeIncome := 0, unrelatedEvents := [.dispositionOfPayerShares] }
example : IntercorporateDividends.caught (withSafeIncome dividend facts) = 70000000 := by decide +kernel
-- (c)(ii): $50,000 of 113 deductions that went into the capital dividend account come out.
example : ({ opco with deduction113CDA := 5000000 } : Period).safeIncome sidt = 25000000 := by decide +kernel
-- (c): a private corporation's untaxed half of a capital gain is not income for (c).
example : ({ opco with capitalGains := 4000000, taxableCapitalGains := 2000000 } : Period).earned = 50000000 := by decide
-- (b): the same while public: income $100,000; capital gains $40,000 (taxable $20,000), capital losses $10,000
-- (allowable $5,000): $15,000 of untaxed gains, so $115,000.
def pubco : Period :=
  { corporation := "Pubco", status := .publicResident, start := ⟨2015, 1, 1⟩, «end» := ⟨2024, 12, 31⟩, income := 10000000,
    capitalGains := 4000000, taxableCapitalGains := 2000000, capitalLosses := 1000000, allowableCapitalLosses := 500000 }
example : pubco.earned = 11500000 := by decide
-- (b)(i): $5,000 deducted under 37.1 is added back.
example : ({ pubco with deducted37_1 := 500000 } : Period).earned = 12000000 := by decide
-- (b)(iv): half of $10,000 of 14(1)(b) inclusions in 2000, less V + W with A $2,000 and B $3,000: $5,000 - $2,000.
example : ({ pubco with inclusion14_2000 := 1000000, values2000 := some ⟨200000, 300000⟩ } : Period).para_b_iv = 300000 := by decide
-- (b)(v): $10,000 later, less X + Y with A $3,000 and B $3,000: $10,000 - $4,000.
example : ({ pubco with inclusion14 := 1000000, values := some ⟨300000, 300000⟩ } : Period).para_b_v = 600000 := by decide
-- (d): a foreign affiliate with $200,000 of tax-free surplus and shares worth $150,000: $150,000; a deficit: nil.
def fa : Period :=
  { corporation := "Foreignco", status := .foreignAffiliate, start := ⟨2015, 1, 1⟩, «end» := ⟨2024, 12, 31⟩,
    taxFreeSurplus := 20000000, sharesValue := 15000000 }
example : fa.earned = 15000000 ∧ ({ fa with taxFreeSurplus := -500000 } : Period).earned = 0 := by decide
-- Held through a 50% interest: half of it.
example : ({ fa with portionNum := 1, portionDen := 2 } : Period).safeIncome sidt = 7500000 := by decide +kernel
-- Income before 1972 is not counted.
example : ({ opco with start := ⟨1970, 1, 1⟩ } : Period).safeIncome sidt = 0 := by decide +kernel
-- Judged not to contribute at all: nothing, resting on J-SAFE.
example : total { facts with periods := [{ opco with contributes := .judged "J-SAFE" false }] } = 0 := by decide +kernel

-- (e)(i): brothers are not related for section 55; unless qualified small business corporation shares are involved.
example : ({ related251 := true, siblings := true } : Relationship).related = false := by decide
example : ({ related251 := true, siblings := true, qsbcOrFarm := true } : Relationship).related = true := by decide
-- (e)(iv): related only through 251(3) (two corporations related to the same corporation): not related.
example : ({ related251 := true, only251_3_or_5_b := true } : Relationship).related = false := by decide
-- (e)(ii), (iii): a trust is related to a person related to each of its beneficiaries, and to a corporation it
-- controls, but not otherwise, even if 251 would relate them.
example : ({ related251 := true, trust := some ⟨false, false, false⟩ } : Relationship).related = false := by decide
example : ({ trust := some ⟨true, false, false⟩ } : Relationship).related = true := by decide
example : ({ trust := some ⟨false, false, true⟩ } : Relationship).related = true := by decide

end Canteen.Tests.SafeIncome
