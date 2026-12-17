import Canteen.ITA.S248.SalaryDeferral

/-!
# Tests: salary deferral arrangements (248(1), 6(11)-(14), Regulation 6801)

Constructed examples.
-/

namespace Canteen.Tests.SalaryDeferral

open Canteen Canteen.ITA Canteen.ITA.SalaryDeferral

-- Opco declares a $90,000 bonus to its manager for 2026, payable in June 2027 (6 months after year end): excluded by
-- paragraph (k), so the employer follows 78(4).
def bonus6 : Arrangement := ⟨.bonus 6, true, false, false⟩
example : bonus6.isSda = false := by decide
example : employerDeduction bonus6 ⟨[], 0, 0, false⟩ 9000000 9000000 = 9000000 := by decide
-- The same bonus payable in 2030 (48 months later) to postpone tax: a salary deferral arrangement; the full $90,000
-- is included in 2026 and Opco deducts it then under 20(1)(oo).
def bonus48 : Arrangement := ⟨.bonus 48, true, false, false⟩
def end2026 : YearEnd := ⟨[⟨9000000, false⟩], 0, 0, false⟩
example : bonus48.isSda = true := by decide
example : inclusion bonus48 end2026 = 9000000 := by decide
example : employerDeduction bonus48 end2026 9000000 0 = 9000000 := by decide
-- In 2027, $3,600 of interest has accrued (6(12)); only that is newly included.
example : inclusion bonus48 ⟨[⟨9000000, false⟩], 360000, 9000000, false⟩ = 360000 := by decide
-- A right forfeited if the manager leaves within 5 years (a substantial risk): not a deferred amount.
example : deferredAmount [⟨9000000, true⟩, ⟨1000000, false⟩] = 1000000 := by decide

-- A deferred salary leave plan: 20% of $100,000 deferred for 4 years, then a 12-month leave, returning for 12 months.
def leave : LeavePlan :=
  { leaveMonths := 12, deferralMonths := 48, deferred := 2000000, expectedSalary := 10000000, returnMonths := 12 }
example : leave.prescribed = true := by decide
example : (Arrangement.isSda ⟨.leave leave, true, false, false⟩) = false := by decide
-- Deferring 40% fails the 33 1/3% limit; a 4-month non-study leave fails the 6-month minimum; a 4-month study leave
-- passes.
example : ({ leave with deferred := 4000000 } : LeavePlan).prescribed = false := by decide
example : ({ leave with leaveMonths := 4, returnMonths := 4 } : LeavePlan).prescribed = false := by decide
example : ({ leave with leaveMonths := 4, returnMonths := 4, education := true } : LeavePlan).prescribed = true := by
  decide

-- Deferred share units of a public corporation paid out after retirement: prescribed, unless hedged.
example : (Arrangement.isSda ⟨.shareUnits {}, true, false, false⟩) = false := by decide
example : (Arrangement.isSda ⟨.shareUnits { hedged := true }, true, false, false⟩) = true := by decide
-- An NHL official resident in Canada with a foreign custodian: not prescribed.
example : (Arrangement.isSda ⟨.official true false, true, false, false⟩) = true := by decide

-- 6(13): a plan for employees abroad, for services by a non-resident: nothing included.
example : inclusion ⟨.other, true, false, true⟩ ⟨[⟨5000000, false⟩], 0, 0, true⟩ = 0 := by decide
-- 6(14): $40,000 received out of the larger plan; $30,000 was included, $5,000 already received out of it.
example : fromArrangement 4000000 3000000 500000 0 = 2500000 := by decide

#guard (explain bonus48 end2026).conclusion
#guard !(explain bonus6 end2026).conclusion
