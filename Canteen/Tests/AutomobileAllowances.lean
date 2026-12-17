import Canteen.ITA.S18.AutomobileAllowances

/-!
# Tests: automobile allowances, 18(1)(r), 6(1)(b) and Regulation 7306

Constructed examples.
-/

namespace Canteen.Tests.AutomobileAllowances

open Canteen Canteen.ITA Canteen.ITA.AutomobileAllowances

-- 7306: 20,000 km is 5,000 at 72 cents and 15,000 at 66 cents, $13,500; 3,000 of them in Nunavut add $120.
example : prescribed 20000 0 = 13500_00 ∧ prescribed 20000 3000 = 13620_00 ∧ prescribed 3000 0 = 2160_00 := by decide

-- A sales representative paid 80 cents a kilometre for 20,000 km: $16,000, reasonable, per kilometre, nothing else
-- reimbursed. It is tax-free to the employee, and the employer deducts $13,500; 18(1)(r) denies $2,500.
def rep : Individual := { allowances := [{ amount := 16000_00 }], km := 20000 }
example : rep.includedTotal = 0 ∧ rep.deductible = 13500_00 ∧ rep.denied = 2500_00 := by decide

-- Paid 60 cents a kilometre instead ($12,000), all of it is deductible.
example : ({ rep with allowances := [{ amount := 12000_00 }] } : Individual).deductible = 12000_00 := by decide

-- A flat $1,000 a month is not measured by kilometres: the employee includes $12,000 and the employer deducts it all.
def flat : Allowance := { amount := 12000_00, perKilometre := false }
example : flat.included = true ∧ ({ allowances := [flat], km := 20000 } : Individual).deductible = 12000_00 := by decide

-- A per-kilometre allowance paid alongside a fuel card: (xi) makes it unreasonable, so it is taxed and deducted in
-- full.
example : ({ amount := 16000_00, alsoReimbursed := true } : Allowance).included = true := by decide

-- An allowance to a shareholder who is not an employee, not included under any other provision, is limited too.
def shareholder : Individual := { allowances := [{ amount := 16000_00, employee := false }], km := 20000 }
example : shareholder.denied = 2500_00 := by decide

-- Two allowances to the same employee are limited together against the prescribed amount for the kilometres.
def twoCars : Individual := { allowances := [{ amount := 9000_00 }, { amount := 7000_00 }, flat], km := 20000 }
example : twoCars.deductible = 12000_00 + 13500_00 := by decide

example : (explain rep).conclusion = true := by decide

end Canteen.Tests.AutomobileAllowances
