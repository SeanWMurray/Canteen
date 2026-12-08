import Canteen.ITA.S216.CorporateRentalElection

/-!
# Tests: 216(1), (8) for a non-resident corporation, with 219(1)

Constructed examples.
-/

namespace Canteen.Tests.CorporateRentalElection

open Canteen Canteen.ITA Canteen.ITA.CorporateRentalElection

-- A foreign corporation owns a Toronto building: $400,000 of rent, $100,000 of net income after interest, expenses and
-- capital cost allowance. Part XIII: $100,000. Electing: Part I $25,000, branch tax 25% of $75,000 = $18,750; total
-- $43,750, saving $56,250.
def building : Facts := { grossRent := 400000_00, netIncome := 100000_00 }
example : partXIII building = 100000_00 ∧ partI building = 25000_00 ∧ branch building = 18750_00 := by decide
example : electedTax building = 43750_00 ∧ saving building = 56250_00 ∧ tax building = 43750_00 := by decide

-- A United States corporation: the treaty's 5% branch rate after a $500,000 exemption leaves no branch tax.
example : branch { building with branchRateBp := 500, treatyExemption := 500000_00 } = 0 := by decide

-- Filed 30 months after the year end: too late, so the $100,000 of Part XIII tax stands.
example : tax { building with monthsAfterYearEnd := 30 } = 100000_00 := by decide
-- With a 216(4) undertaking (no withholding on the gross rent during the year), the return is due within six months.
example : timely { building with undertaking := true, monthsAfterYearEnd := 6 } = true := by decide
example : timely { building with undertaking := true, monthsAfterYearEnd := 7 } = false := by decide

-- No net income: electing costs nothing.
example : electedTax { building with netIncome := 0 } = 0 := by decide

-- A highly profitable property with a small spread: net income close to gross rent can make electing cost more.
example : saving { grossRent := 100000_00, netIncome := 90000_00 } < 0 := by decide

example : (explain building).conclusion = true := by decide

end Canteen.Tests.CorporateRentalElection
