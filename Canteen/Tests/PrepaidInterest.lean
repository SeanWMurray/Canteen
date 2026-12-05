import Canteen.ITA.S18.PrepaidInterest

/-!
# Tests: prepaid interest

Constructed examples.
-/

namespace Canteen.Tests.PrepaidInterest

open Canteen Canteen.ITA Canteen.ITA.PrepaidInterest

-- A corporation borrows $1,000,000 at 10% for three years and prepays all $300,000 of interest at the start. Interest
-- payable is $100,000 a year (9.4); in year 1 $200,000 is prepaid for later years: (a) 10% of $800,000 = $80,000.
-- Year 2: $100,000 prepaid for year 3 and $20,000 of excess: 10% of $880,000 = $88,000. Year 3: $32,000 of excess:
-- 10% of $968,000 = $96,800. Year 4 catches up the last $35,200.
def y1 : Year := { payable := 100000_00, prepaidForLater := 200000_00, reasonable := 1000000_00 }
def y2 : Year := { payable := 100000_00, prepaidForLater := 100000_00, reasonable := 1000000_00 }
def y3 : Year := { payable := 100000_00, reasonable := 1000000_00 }
def y4 : Year := { payable := 0, reasonable := 1000000_00 }
example : deemed 1000000_00 1000 [y1, y2, y3, y4] = [80000_00, 88000_00, 96800_00, 35200_00] := by decide

-- Paid as it accrues: deemed equals payable.
example : deemed 1000000_00 1000 [{ y1 with prepaidForLater := 0 }, { y2 with prepaidForLater := 0 }] = [100000_00, 100000_00] := by
  decide

-- (9.3): settled at the start of year 3, with $100,000 prepaid for year 3, $200,000 payable for years 1-2 and $168,000
-- deemed: a $132,000 excess, reducing the $1,000,000 principal to $868,000 for section 79.
example : excessAmount 100000_00 200000_00 168000_00 0 = 132000_00 ∧ principalFor79 1000000_00 132000_00 = 868000_00 := by
  decide

-- (9.7): $110,000 paid today for $110,000 of interest due in a year at 10%: worth $100,000; $10,000 is a 18(9.1)(d) penalty.
example : presentValue 110000_00 1000 365 = 100000_00 ∧ overpayment 110000_00 110000_00 1000 365 = 10000_00 := by decide

example : (explain 1000000_00 1000 [y1, y2, y3]).conclusion = true := by decide

end Canteen.Tests.PrepaidInterest
