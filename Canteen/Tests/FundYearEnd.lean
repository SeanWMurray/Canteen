import Canteen.ITA.S132_11.FundYearEnd

/-!
# Tests: 132.11

Constructed examples.
-/

namespace Canteen.Tests.FundYearEnd

open Canteen Canteen.ITA Canteen.ITA.FundYearEnd

-- 132.11(1): a mutual fund trust on March 15 of the next year (day 74), electing with its return: December 15; a
-- prescribed trust: not.
example : validElection true false true = true ∧ validElection true true true = false := by decide
example : yearEnd true false = (12, 15) ∧ yearEnd false false = (12, 31) := by decide
-- (1.1): reverting with the Minister's concurrence: December 31 again.
example : yearEnd true true = (12, 31) := by decide

-- (2): a partnership with a December 31, 2025 year-end: ordinarily in the trust's year ending December 15, 2026, but
-- included in the year ending December 15, 2025.
example : ordinaryYear true 2025 (12, 31) = 2026 ∧ includedYear true 2025 (12, 31) = 2025 := by decide
-- A June 30 year-end partnership: 2025 either way.
example : includedYear true 2025 (6, 30) = 2025 ∧ ordinaryYear true 2025 (6, 30) = 2025 := by decide

-- (4): a distribution paid December 28: deemed paid December 15; one paid December 10: as paid.
example : deemedPaidOn true (12, 28) = (12, 15) ∧ deemedPaidOn true (12, 10) = (12, 10) := by decide

-- (6), (7): $2,000,000 designated, $1,800,000 allocated to unitholders: $1,800,000 deducted next year; none if part of
-- a series changing the unitholders.
example : incomeWithDesignation 5000000_00 2000000_00 = 7000000_00 := by decide
example : followingDeduction 2000000_00 1800000_00 false = 1800000_00 ∧ followingDeduction 2000000_00 1800000_00 true = 0 := by decide

example : (explain true false true).conclusion = true := by decide

end Canteen.Tests.FundYearEnd
