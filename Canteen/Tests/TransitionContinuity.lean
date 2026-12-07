import Canteen.ITA.S138.TransitionContinuity

/-!
# Tests: 138(12.1) to (12.3), (17.1), (20) to (25)

Constructed examples.
-/

namespace Canteen.Tests.TransitionContinuity

open Canteen Canteen.ITA Canteen.ITA.TransitionContinuity

-- (12.1): a $3,000,000 contractual service margin reported as a liability: positive; reinsurance held reported as a
-- liability: negative.
example : signed false true 3000000_00 = 3000000_00 ∧ signed true true 3000000_00 = -3000000_00 := by decide
example : signed false false 3000000_00 = -3000000_00 ∧ signed true false 3000000_00 = 3000000_00 := by decide
-- (12.3): a foreign affiliate: IFRS statements; a federally regulated insurer: the accepted balance sheet.
example : source true true true = .ifrsStatements ∧ source false true true = .acceptedBalanceSheet := by decide
example : source false false true = .consistentBalanceSheet ∧ source false false false = .nil := by decide

-- (17.1): A $100,000,000, B $50,000,000; without excluded policies C is $85,000,000 and D $52,000,000 less $2,000,000 of
-- acquisition costs: $15,000,000.
def base : InsuranceReserves.Transition := { lifeUnderNew := 100000000_00, otherUnderNew := 50000000_00, lifeAllowed := 90000000_00, otherAllowed := 55000000_00 }
example : base.amount = 5000000_00 := by decide
example : ifrsTransition base 85000000_00 52000000_00 2000000_00 0 0 = 15000000_00 := by decide

-- (20): $1,825 included, reversed $365 a year; the insurer wound up after two years, the parent takes the other three.
example : continued 1825_00 [365, 365] [365, 365, 365] = ([-365_00, -365_00], [-365_00, -365_00, -365_00]) := by decide

-- (22), (23): an 85(1) transfer of all of a business to a related corporation that carries it on, two years in; the
-- $1,825 attributable to it reverses in the transferee's next three years and nothing after.
example : transferApplies false true true true true = true ∧ transferApplies false true false true true = false := by decide
example : transferred 1825_00 730 [365, 365, 365, 365] = [-365_00, -365_00, -365_00, 0] := by decide
-- A negative amount reverses as inclusions.
example : transferred (-1825_00) 730 [365] = [365_00] := by decide

-- (24): $1,000,000 included in the transition year, $400,000 deducted since: $600,000 deducted on discontinuance.
example : discontinue 1000000_00 400000_00 0 0 = (600000_00, 0) := by decide
example : discontinue 0 0 500000_00 100000_00 = (0, 400000_00) := by decide
-- (25): the business actually ceased on day 900, its last year ending on day 800: day 799.
example : ceasedAt 900 800 = 799 ∧ ceasedAt 700 800 = 700 := by decide

example : (explain 1000000_00 400000_00 0 0).conclusion = true := by decide

end Canteen.Tests.TransitionContinuity
