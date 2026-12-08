import Canteen.ITA.S7.OptionDispositions

/-!
# Tests: 7(1)(b) to (e)

Constructed examples.
-/

namespace Canteen.Tests.OptionDispositions

open Canteen Canteen.ITA Canteen.ITA.OptionDispositions

-- 7(1)(b): an employee sells unexercised options (cost nil) to an arm's length buyer for $40,000: a $40,000 benefit.
example : benefit 0 (.employeeDisposes 40000_00) = 40000_00 := by decide
-- 7(1)(c): the options pass to the employee's holding company, which exercises at $10 a share for shares worth $60:
-- per share, $50 is the employee's.
example : benefit 0 (.transfereeAcquires 60_00 10_00 false) = 50_00 := by decide
example : recipient (.transfereeAcquires 60_00 10_00 false) = .employee := by decide
-- The same after the employee's death: the holding company is taxed.
example : recipient (.transfereeAcquires 60_00 10_00 true) = .successor := by decide
-- 7(1)(d): the holding company sells the options to an arm's length buyer for $30,000, the employee having paid $1,000
-- for them: $29,000.
example : benefit 1000_00 (.transfereeDisposes 30000_00 false) = 29000_00 := by decide
-- 7(1)(e): the employee dies holding options worth $80,000: $80,000 in the year of death.
example : benefit 0 (.death 80000_00) = 80000_00 ∧ recipient (.death 80000_00) = .employee := by decide

example : (explain 0 (.employeeDisposes 40000_00)).conclusion = true := by decide

end Canteen.Tests.OptionDispositions
