import Canteen.ITA.S20.LeaseCancellation

/-!
# Tests: a landlord's payment to cancel a lease, 18(1)(q), 20(1)(z) and (z.1)

Constructed examples.
-/

namespace Canteen.Tests.LeaseCancellation

open Canteen Canteen.ITA Canteen.ITA.LeaseCancellation

-- A landlord pays $100,000 to cancel a lease with 1,000 days left: 200 of them in the year of payment, 365 in the next
-- ($20,000, then $36,500); it sells the building in the third year: (z.1) half of the $43,500 left, $21,750, and
-- nothing after.
example : ({ amount := 10000000, remainingDays := 1000 } : Payment).deductions [{ days := 200 }, { days := 365 }, { days := 365, owned := false }, { days := 70 }] =
    [2000000, 3650000, 2175000, 0] := by decide
-- ... the other half is never deducted (18(1)(q)).
example : ({ amount := 10000000, remainingDays := 1000 } : Payment).neverDeducted [{ days := 200 }, { days := 365 }, { days := 365, owned := false }] = 2175000 := by
  decide
-- Inventory (not capital property): the whole $43,500 balance.
example : ({ amount := 10000000, remainingDays := 1000, capital := false } : Payment).deductions [{ days := 200 }, { days := 365 }, { days := 365, owned := false }] =
    [2000000, 3650000, 4350000] := by decide
-- Kept throughout: the payment is deducted over the term, to the cent.
example : (({ amount := 10000000, remainingDays := 1000 } : Payment).deductions [{ days := 200 }, { days := 365 }, { days := 365 }, { days := 70 }]).sum = 10000000 := by
  decide
-- A lease with 20,000 days left (with renewals) counts only 40 years: a 365-day year deducts $2,498.28 of $100,000.
example : ({ amount := 10000000, remainingDays := 20000 } : Payment).deductions [{ days := 365 }] = [249828] := by decide
-- Sold to an arm's length buyer in the year of payment: (z.1) at once, half for capital property.
example : ({ amount := 10000000, remainingDays := 1000 } : Payment).deductions [{ days := 200, owned := false }, { days := 365 }] = [5000000, 0] := by decide

end Canteen.Tests.LeaseCancellation
