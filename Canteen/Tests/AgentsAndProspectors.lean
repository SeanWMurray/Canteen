import Canteen.ITA.S32.AgentsAndProspectors

/-!
# Tests: insurance agents' unearned commissions and prospectors' shares, sections 32 and 35

Constructed examples.
-/

namespace Canteen.Tests.AgentsAndProspectors

open Canteen Canteen.ITA Canteen.ITA.AgentsAndProspectors

-- A broker earns a $3,650 commission on a one-year property policy starting October 1, 2026: 273 of its 365 days fall
-- after December 31, so the unexpired part is $2,730. 20(1)(m) would allow $3,000: the reserve is $2,730.
def home : Commission := { amount := 3650_00, daysAfterYear := 273, daysInPeriod := 365, reserve20m := 3000_00 }
example : home.unexpired = 2730_00 ∧ reserve [home] = 2730_00 := by decide
-- Where 20(1)(m) would allow only $2,000: $2,000.
example : reserve [{ home with reserve20m := 2000_00 }] = 2000_00 := by decide
-- A life insurance commission: nothing.
example : reserve [{ home with lifeInsurance := true }] = 0 := by decide
-- 32(2): last year's $2,500 reserve is included, this year's $2,730 deducted: a net deduction of $230.
example : net 2500_00 [home] = -230_00 := by decide

-- 35: a prospector stakes claims and sells them to a junior mining company for 10,000 shares worth $0.50, then 5,000
-- more worth $1.00 later. Nothing is income on receipt. Selling 12,000 shares at $0.80: first the 10,000 at the lesser
-- $0.50 ($5,000), then 2,000 at the lesser $0.80 ($1,600): $6,600 of income.
def lots : List Lot := [⟨10000, 50⟩, ⟨5000, 100⟩]
example : inclusion .prospector lots 12000 80 = 6600_00 := by decide
example : (dispose lots 12000 80).2 = [⟨3000, 100⟩] := by decide
-- A grubstaker corporation includes nothing under 35; a partnership of taxable Canadian corporations neither; one with
-- an individual member does.
example : inclusion .corporation lots 12000 80 = 0 ∧ inclusion (.partnership true) lots 12000 80 = 0 ∧
    inclusion (.partnership false) lots 12000 80 = 6600_00 := by decide

example : (explain [home]).conclusion = true := by decide

end Canteen.Tests.AgentsAndProspectors
