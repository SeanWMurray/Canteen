import Canteen.ITA.S138.DesignatedInsuranceProperty

/-!
# Tests: a multinational insurer's Canadian investment income, 138(9); ITR 2400, 2401, 2411, 2412

Constructed examples.
-/

namespace Canteen.Tests.DesignatedInsuranceProperty

open Canteen Canteen.ITA Canteen.ITA.DesignatedInsuranceProperty

-- 2412(2): $1.2 million of cash flow over twelve months: spread evenly, no adjustment; all in the first month, $550,000
-- more (it was invested most of the year); all in the last, $550,000 less.
example : cashFlowAdjustment (List.replicate 12 10000000) = 0 := by decide
example : cashFlowAdjustment ([120000000] ++ List.replicate 11 0) = 55000000 ∧
    cashFlowAdjustment (List.replicate 11 0 ++ [120000000]) = -55000000 := by decide
-- A one-month year has none.
example : cashFlowAdjustment [120000000] = 0 := by decide
-- 2412(1): a fund of $12 million at the year end and $10 million at the last: an $11 million mean.
example : meanFund 1200000000 1000000000 (List.replicate 12 10000000) = 1100000000 := by decide

-- 2401(3): $4 million of Canadian bonds and $1.5 million of Canadian shares, neither designated last year; $5 million
-- of foreign bonds and a $3 million Canadian mortgage portfolio designated last year; $1 million of other foreign bonds;
-- a $2 million Canadian building designated last year. The building, the mortgages and the foreign bonds designated
-- last year come first, then the Canadian bonds.
def props : List Property :=
  [ { value := 400000000, category := .otherCanadian },
    { value := 150000000, category := .otherCanadian, equity := true },
    { value := 500000000, category := .foreign, designatedLastYear := true },
    { value := 300000000, category := .mortgage, designatedLastYear := true },
    { value := 100000000, category := .foreign },
    { value := 200000000, category := .real, designatedLastYear := true } ]
example : (ordered props).map (·.value) = [200000000, 300000000, 500000000, 400000000, 150000000, 100000000] := by decide
-- 2401(2): $9.5 million of mean reserve liabilities and an $11.5 million mean fund: $11.5 million to designate.
example : required [85000000 * 10, 100000000] 1150000000 = 1150000000 := by decide
example : (designate 1150000000 50000000 props).map (·.2) = [200000000, 300000000, 500000000, 150000000, 0, 0] := by decide
-- 2401(4): shares ahead of bonds in the same rank are limited to the $500,000 equity limit; the bonds take the rest.
example : (designate 300000000 50000000 [{ value := 150000000, category := .otherCanadian, equity := true },
    { value := 400000000, category := .otherCanadian }]).map (·.2) = [50000000, 250000000] := by decide

-- 2411(3)(b): Canadian non-equity property yields 6% overall and $6.5 million of it is designated; foreign property
-- 2.5%, $5 million designated: $515,000 attributed. If the designated property earned $450,000, $65,000 is prescribed;
-- $45,000 after claiming $20,000 from the cumulative excess account.
def yields : Yields := { canadianIncome := 60000000, canadianValue := 1000000000, foreignIncome := 20000000,
                         foreignValue := 800000000 }
example : attributed yields 650000000 0 500000000 false 1100000000 = 51500000 := by decide
example : prescribed 51500000 45000000 0 0 = 6500000 ∧ prescribed 51500000 45000000 2000000 5000000 = 4500000 := by decide
-- A claim beyond the account is limited to it; earning more than attributed leaves nothing prescribed.
example : prescribed 51500000 45000000 9000000 5000000 = 1500000 ∧ prescribed 51500000 60000000 0 0 = 0 := by decide
-- 2411(3)(a): $500,000 of foreign property designated, under 5% of the $11 million fund: by election, it earns the
-- Canadian 6% ($420,000 in all, against $402,500 without the election).
example : attributed yields 650000000 0 50000000 true 1100000000 = 42000000 ∧
    attributed yields 650000000 0 50000000 false 1100000000 = 40250000 := by decide
-- 2411(6): excesses of $30,000 and $20,000 in the seven years before, $10,000 claimed: $40,000 in the account.
example : excessAccount [3000000, 2000000, -1000000] 1000000 = 4000000 := by decide

-- 138(9): $450,000 of revenue from designated property and $45,000 prescribed: $495,000 included.
example : inclusion 45000000 4500000 = 49500000 := by decide

end Canteen.Tests.DesignatedInsuranceProperty
