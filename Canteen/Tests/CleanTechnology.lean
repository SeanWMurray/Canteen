import Canteen.ITA.S127_45.CleanTechnology

/-!
# Tests: the clean technology investment tax credit, 127.45, 127.46

A taxable Canadian corporation installs $1 million of clean technology equipment in 2025, with a $100,000 provincial
grant. Constructed examples.
-/

namespace Canteen.Tests.CleanTechnology

open Canteen Canteen.ITA Canteen.ITA.CleanTechnology

def solar : Property := { year := 2025, capitalCost := 100000000, assistance := 10000000 }

-- 30% of $900,000: $270,000; without the labour election, 20%: $180,000.
example : solar.credit = 27000000 ∧ ({ solar with labourElected := false }).credit = 18000000 := by decide
-- 2034: 15% (5% without the election); 2035: nil; before March 28, 2023: nil.
example : ({ solar with year := 2034 }).credit = 13500000 ∧ ({ solar with year := 2034, labourElected := false }).credit = 4500000 := by decide
example : ({ solar with year := 2035 }).credit = 0 ∧ ({ solar with year := 2023, afterMarch2023 := false }).credit = 0 := by decide
-- (10): a tax shelter investment: nil.
example : ({ solar with taxShelter := true }).credit = 0 := by decide

-- (12): sold at arm's length for $600,000 within 10 years: two-thirds of the credit is recaptured; for $1.2 million, all.
example : recapture 27000000 60000000 90000000 = 18000000 ∧ recapture 27000000 120000000 90000000 = 27000000 := by decide
-- (13): to a related corporation for which it is clean technology property: none.
example : recapture 27000000 60000000 90000000 true = 0 := by decide
-- 127.46(6), (7): 30 worker-days below the prevailing wage and 100 apprentice hours short: $5,600.
example : labourPenalty 30 100 = 560000 := by decide

end Canteen.Tests.CleanTechnology
