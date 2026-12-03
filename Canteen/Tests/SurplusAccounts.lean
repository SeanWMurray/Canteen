import Canteen.ITA.Reg5900.SurplusAccounts

/-!
# Tests: a foreign affiliate's exempt, taxable and hybrid surplus, ITR 5907(1)

Constructed examples.
-/

namespace Canteen.Tests.SurplusAccounts

open Canteen Canteen.ITA Canteen.ITA.SurplusAccounts

-- An affiliate resident in a designated treaty country earns $10,000 from an active business there and pays $1,000 of
-- tax: $9,000 of exempt earnings, no taxable earnings.
example : ({ residentInTreatyCountry := true, activeInTreatyCountries := 1000000, exemptTax := 100000 } : Year).exemptNet = 900000 := by decide
example : ({ residentInTreatyCountry := true, activeInTreatyCountries := 1000000, exemptTax := 100000 } : Year).taxableNet = 0 := by decide
-- Resident in a country with no treaty: the same earnings (and tax) are taxable earnings.
example : ({ residentInTreatyCountry := false, activeInTreatyCountries := 1000000, taxableTax := 100000 } : Year).taxableNet = 900000 := by decide
-- A $3,000.01 capital gain: $1,500 taxable, $1,500.01 exempt.
example : ({ residentInTreatyCountry := true, capitalGains := 300001 } : Year).taxableGains = 150000 ∧
    ({ residentInTreatyCountry := true, capitalGains := 300001 } : Year).exemptGains = 150001 := by decide
-- A $5,000 gain on shares of another affiliate (excluded property), $500 of tax: $4,500 of hybrid surplus.
example : ({ residentInTreatyCountry := true, hybridGains := 500000, hybridTax := 50000 } : Year).hybridNet = 450000 := by decide

-- A year: $10,000 active (treaty) less $1,000 tax; $2,000 of foreign accrual property income less $500 tax; a $1,000
-- taxable surplus dividend received with $200 of underlying foreign tax; a $3,000 dividend paid out of exempt surplus.
example : roll {} { residentInTreatyCountry := true, activeInTreatyCountries := 1000000, fapi := 200000, exemptTax := 100000, taxableTax := 50000 }
    { taxable := 100000, taxableUft := 20000 } { exempt := 300000 } =
    { exempt := 600000, taxable := 250000, taxableUft := 70000 } := by decide
-- A loss year in a non-treaty country: a taxable deficit.
example : (roll {} { residentInTreatyCountry := false, activeElsewhere := -400000 }).taxable = -400000 := by decide

-- "underlying foreign tax applicable": a $1,000 dividend out of $2,500 of taxable surplus with $700 of underlying foreign
-- tax: $280; claiming more under (b): up to all $700.
example : uftApplicable 70000 250000 100000 = 28000 ∧ uftApplicable 70000 250000 100000 100000 = 70000 := by decide
-- A taxable deficit: nothing under (a); (b) up to the lesser of the dividend part and the tax.
example : uftApplicable 70000 (-5) 100000 = 0 ∧ uftApplicable 70000 (-5) 100000 100000 = 70000 := by decide

end Canteen.Tests.SurplusAccounts
