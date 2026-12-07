import Canteen.ITA.S19.Advertising

/-!
# Tests: 19, 19.01, 19.1

Constructed examples.
-/

namespace Canteen.Tests.Advertising

open Canteen Canteen.ITA Canteen.ITA.Advertising

-- 19(5) look-through: a holding corporation owns 600 shares; a citizen holds $750,000 of its $1,000,000 of shares:
-- 450 attributed. A partnership owns 1,000; a member with 40% of business income and 25% of property income: 250.
example : throughHolding 600 750000_00 1000000_00 = 450 := by decide
example : throughPartnership 1000 [(40_00, 100_00), (25_00, 100_00)] = 250 := by decide
-- Nil income from a source: counts as $1,000,000, the member's deemed share given.
example : throughPartnership 1000 [(500000_00, 0)] = 500 := by decide

-- A Toronto daily owned by an Ontario corporation, its chair and 8 of 10 directors citizens, 80% Canadian-owned.
def daily : Newspaper := { holders := [.corporation true true 8000 (.other 8000 8000)] }
example : daily.canadian = true := by decide
-- 70% Canadian by value: not; a US-controlled listed company: not.
example : ({ holders := [.corporation true true 8000 (.other 8000 7000)] } : Newspaper).canadian = false := by decide
example : ({ holders := [.corporation true true 8000 (.listed true)] } : Newspaper).canadian = false := by decide
-- (8): a US investor with control in fact: not; (7): five months after, still Canadian; fourteen: not.
example : ({ daily with foreignInfluence := true } : Newspaper).canadian = false := by decide
example : ({ daily with foreignInfluence := true, previouslyCanadian := true, monthsSinceCeasing := 5 } : Newspaper).canadian = true := by decide
example : ({ daily with foreignInfluence := true, previouslyCanadian := true, monthsSinceCeasing := 14 } : Newspaper).canadian = false := by decide
-- (6): in a trust with a foreign beneficiary: not.
example : ({ daily with inTrust := true, beneficiariesQualify := false } : Newspaper).canadian = false := by decide

-- 19(1): a $20,000 ad in the daily: deductible; printed partly in Buffalo: still; printed in Mexico: not.
example : newspaperDeductible 20000_00 true {} daily = 20000_00 := by decide
example : newspaperDeductible 20000_00 true { printed := .unitedStatesAndCanada } daily = 20000_00 := by decide
example : newspaperDeductible 20000_00 true { printed := .elsewhere } daily = 0 := by decide
-- A US paper: not deductible, unless a twice-yearly special Canada edition (3); or the ad targets the US market.
def usPaper : Newspaper := { holders := [.other] }
example : newspaperDeductible 20000_00 true { publishedInCanada := false } usPaper = 0 := by decide
example : newspaperDeductible 20000_00 true { publishedInCanada := false, specialDevotedToCanada := true, specialPerYear := 2 } usPaper = 20000_00 := by decide
example : newspaperDeductible 20000_00 false { publishedInCanada := false } usPaper = 20000_00 := by decide

-- 19.01: $10,000 in a magazine with 85% original content: all; 60%: $5,000.
example : periodicalDeductible 10000_00 true 85 100 = 10000_00 ∧ periodicalDeductible 10000_00 true 60 100 = 5000_00 := by decide
example : periodicalDeductible 10000_00 true 80 100 = 10000_00 := by decide

-- 19.1: a border station in Bellingham selling to Vancouver: nothing; a Canadian station: all.
example : broadcastDeductible 30000_00 true .abroad = 0 ∧ broadcastDeductible 30000_00 true .canada = 30000_00 := by decide
example : broadcastDeductible 30000_00 true (.ship false) = 0 ∧ broadcastDeductible 30000_00 true (.ship true) = 30000_00 := by decide

example : (explain 20000_00 true {} daily).conclusion = true := by decide

end Canteen.Tests.Advertising
