import Canteen.ITA.S127_44.CcusRecovery

/-!
# Tests: Part XII.7 recovery and reporting, 211.92 and 211.93

Constructed examples: $10,000,000 of 2025 capture equipment, credited at 50% of a projected 75% eligible use.
-/

namespace Canteen.Tests.CcusRecovery

open Canteen Canteen.ITA Canteen.ITA.CcusRecovery

def capture : List CarbonCapture.Expenditure := [{ kind := .otherCapture, year := 2025, amount := 1000000000 }]
-- Half the period disregarded for an outage: 600 of 1,000 tonnes eligible in the rest, 60%.
def outage : Period :=
  { segments := [{ eligible := 600, total := 1000 }, { eligible := 0, total := 1000, disregarded := true }],
    projectedBp := 7500 }
example : outage.actual = 6000 := by decide
-- 60% against 75%: the $3,750,000 credit less the $3,000,000 it would have been, $750,000.
example : outage.recovery capture = 75000000 := by decide
-- Not disregarded: 30%, so $2,250,000.
def counted : Period := { outage with segments := [{ eligible := 600, total := 1000 }, { eligible := 0, total := 1000 }] }
example : counted.recovery capture = 225000000 := by decide
-- Extraordinary circumstances for all of the period: nothing.
example : ({ counted with wholePeriod := .judged "all or substantially all affected" true } : Period).recovery capture = 0 := by
  decide
-- 211.93(7): the carbon reports not filed: actual nil, the whole credit recovered.
example : ({ outage with reportsFiled := false } : Period).recovery capture = 375000000 := by decide

-- Commercial operations from March 15, 2026: the first period ends December 31, 2030; from November 1, 2031.
example : firstPeriodEnd ⟨2026, 3, 15⟩ = ⟨2030, 12, 31⟩ ∧ firstPeriodEnd ⟨2026, 11, 1⟩ = ⟨2031, 12, 31⟩ := by decide
example : periodEnds ⟨2026, 3, 15⟩ = [⟨2030, 12, 31⟩, ⟨2035, 12, 31⟩, ⟨2040, 12, 31⟩, ⟨2045, 12, 31⟩] := by decide

-- (9): a $1,000,000 compressor credited at 50%, sold at arm's length for $600,000: $300,000.
def sale : Disposal :=
  { expenditure := 100000000, rateBp := 5000, proceeds := 60000000, value := 80000000, armsLength := true,
    capitalCost := 100000000 }
example : sale.tax = 30000000 := by decide
-- To a related buyer: fair market value, $400,000; sold above cost: capped at cost, $500,000.
example : ({ sale with armsLength := false } : Disposal).tax = 40000000 := by decide
example : ({ sale with proceeds := 120000000 } : Disposal).tax = 50000000 := by decide
-- $100,000 already recovered for it under (4): $200,000.
example : ({ sale with earlier := 10000000 } : Disposal).tax = 20000000 := by decide
-- (11): the whole project sold with the joint election: nothing.
example : ({ sale with elected := true } : Disposal).tax = 0 := by decide

-- (12) to (16): a partnership's $900,000 tax, a one-third member.
example : memberTax 90000000 1 3 false false 0 = 30000000 := by decide
example : memberTax 90000000 1 3 false true 20000000 = 20000000 := by decide
example : memberTax 90000000 1 3 true false 0 = 90000000 := by decide

-- 211.93: $2,000,000 for a missing knowledge sharing report; 4% of credits, at most $1,000,000, for disclosure.
example : knowledgePenalty true = 200000000 := by decide
example : disclosurePenalty true false 1000000000 = 40000000 ∧ disclosurePenalty true false 5000000000 = 100000000 := by
  decide
example : disclosurePenalty true true 5000000000 = 0 := by decide

example : (explain outage capture).conclusion = true := by decide

end Canteen.Tests.CcusRecovery
