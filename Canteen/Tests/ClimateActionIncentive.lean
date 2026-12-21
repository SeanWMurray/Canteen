import Canteen.ITA.S122_8.ClimateActionIncentive

/-!
# Tests: the climate action incentive (Canada Carbon Rebate) for individuals

Constructed examples. The quarterly amounts used are illustrative of those the Minister of Finance specified for
Ontario for 2024-25: $140 for an individual, $70 for a spouse or the first child of a single parent, $35 for each
other child.
-/

namespace Canteen.Tests.ClimateActionIncentive

open Canteen Canteen.ITA Canteen.ITA.ClimateActionIncentive

def ontario : Specified := { individual := 14000, relation := 7000, dependant := 3500 }

-- A couple with two children in Toronto: $140 + $70 + 2 × $35 = $280 a quarter.
def couple : Facts := { relation := true, dependants := 2 }
example : payment ontario couple = 28000 := by decide

-- The same family in a small town outside any census metropolitan area: 20% more, $336.
def ruralCouple : Facts := { couple with rural := true }
example : payment ontario ruralCouple = 33600 := by decide

-- A single parent of two: the first child gets the spouse amount: $140 + $70 + $35 = $245.
def single : Facts := { dependants := 2 }
example : payment ontario single = 24500 := by decide

-- Sharing custody of both children: half of $245 and $140, $192.50.
example : sharedPayment ontario single 2 = 19250 := by decide

-- No return filed: nothing.
def nonFiler : Facts := { filed := false }
example : payment ontario nonFiler = 0 := by decide

-- An unspecified province pays nothing.
example : payment {} couple = 0 := by decide

-- For the 2024 taxation year the payments come in April, July and October 2025 and January 2026.
example : months 2024 = [(2025, 4), (2025, 7), (2025, 10), (2026, 1)] := by decide

-- A person imprisoned for 90 days spanning the first of the month is excluded.
def jailed : Status := { imprisoned90 := true }
example : excluded jailed = true := by decide

example : (explain ontario couple).conclusion = true := by decide
