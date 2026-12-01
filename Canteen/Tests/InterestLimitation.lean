import Canteen.ITA.S18.InterestLimitation

/-!
# Tests: the excessive interest and financing expenses limitation (18.2)

A large corporation (not an excluded entity) with $10 million of interest and financing expenses, $1 million of
interest income, $5 million of taxable income and $4 million of capital cost allowance. Constructed examples.
-/

namespace Canteen.Tests.InterestLimitation

open Canteen Canteen.ITA Canteen.ITA.InterestLimitation

def big : Facts := { ife := 1000000000, ifr := 100000000, taxableIncome := 500000000, addBacks := 400000000 }

-- Adjusted taxable income $18 million ($5M + $10M + $4M − $1M); 30% is $5.4 million; with the $1 million of IFR,
-- $3.6 million of the $10 million is denied and carried forward.
example : ati big = 1800000000 ∧ permitted big = 540000000 ∧ denied big = 360000000 ∧ allowed big = 640000000 := by decide
-- $2 million of excess capacity left from earlier years is absorbed: $1.6 million denied.
example : absorbed { big with priorCapacity := [200000000] } = 200000000 ∧ denied { big with priorCapacity := [200000000] } = 160000000 := by decide
-- $3 million of capacity received from a group corporation under 18.2(4): $0.6 million denied.
example : denied { big with received := 300000000 } = 60000000 := by decide
-- A year beginning in the last quarter of 2023 (40%): $7.2 million permitted, $1.8 million denied.
example : denied { big with ratioBp := 4000 } = 180000000 := by decide

-- Excluded entities: a CCPC with under $50 million of taxable capital; a group with $800,000 of net IFE.
example : denied { big with smallCcpc := true } = 0 ∧ denied { big with groupNetIfe := some 80000000 } = 0 := by decide
-- A group with $2 million of net IFE: not excluded.
example : denied { big with groupNetIfe := some 200000000 } = 360000000 := by decide

-- 111(1)(a.1): the next year, $2 million of IFE against $20 million of taxable income: capacity of $6.6 million less
-- the $2 million, so all $3.6 million carried forward is deducted, leaving $1 million of excess capacity.
def later : Facts := { ife := 200000000, taxableIncome := 2000000000, restrictedCarried := 360000000 }
example : carriedDeduction later = 360000000 ∧ excessCapacity later = 100000000 ∧ denied later = 0 := by decide

-- A lender with $3 million of IFR, $1 million of IFE and a $5 million loss: ATI is nil (257), but F gives excess
-- capacity of $3 million less 30% of the lesser of $2 million and $7 million: $2.4 million, $1.4 million after the IFE.
def lender : Facts := { ife := 100000000, ifr := 300000000, taxableIncome := -500000000 }
example : ati lender = 0 ∧ fTerm lender = 240000000 ∧ excessCapacity lender = 140000000 := by decide

end Canteen.Tests.InterestLimitation
