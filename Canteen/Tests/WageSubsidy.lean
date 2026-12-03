import Canteen.ITA.S125_7.WageSubsidy

/-!
# Tests: the Canada emergency wage subsidy, 125.7

Constructed examples.
-/

namespace Canteen.Tests.WageSubsidy

open Canteen Canteen.ITA Canteen.ITA.WageSubsidy

-- Weekly pay: $1,000 with a $1,000 baseline; $2,000; a non-arm's length owner-manager at $1,000 with a $1,000
-- baseline; a non-arm's length relative hired in 2020 (no baseline).
def w1 : Week := { remuneration := 100000, baseline := 100000 }
def w2 : Week := { remuneration := 200000, baseline := 200000 }
def owner : Week := { remuneration := 100000, baseline := 100000, armsLength := false }
def relative : Week := { remuneration := 100000, baseline := 0, armsLength := false }

-- First period: March 2020 revenue $100,000 against $300,000 in March 2019, within 85%.
def p1 : Period := { number := 1, revenue := ⟨10000000, 30000000⟩, remitted := 10000, claimed := 100000000 }
example : p1.qualifies = true := by decide
-- (2) A(a): 75% of $1,000; $847 for the $2,000 employee; 75% of baseline for the owner-manager; nothing for the
-- relative. Less the $100 10% subsidy deemed remitted under 153(1.02).
example : w1.amount p1 = 75000 ∧ w2.amount p1 = 84700 ∧ owner.amount p1 = 75000 ∧ relative.amount p1 = 0 := by decide
example : subsidy p1 [w1, w2, owner, relative] = 224700 := by decide
-- Revenue down only 10%: not a qualifying entity, unless (9)(a) it qualified for the period before.
example : subsidy { p1 with number := 2, revenue := ⟨27000000, 30000000⟩ } [w1] = 0 := by decide
example : subsidy { p1 with number := 2, revenue := ⟨27000000, 30000000⟩, precedingQualified := true } [w1] = 65000 := by
  decide
-- (6): revenue deferred to qualify: no subsidy.
example : subsidy { p1 with manipulated := true } [w1] = 0 := by decide

-- Eighth period: October 2020 revenue down 40%, the three months before down 70%: base 0.8 × 40% = 32%, top-up the
-- lesser of 25% and 1.25 × (70% − 50%), 57% in all.
def p8 : Period :=
  { number := 8, revenue := ⟨6000000, 10000000⟩, threeMonth := ⟨3000000, 10000000⟩, claimed := 100000000 }
example : p8.rrp = 4000 ∧ p8.base = 3200 ∧ p8.topUpRrp = 7000 ∧ p8.topUp = 2500 := by decide
-- (E + F) × G: 57% of $1,000; of the $1,129 cap for the $2,000 employee; nothing for the relative.
example : w1.amount p8 = 57000 ∧ w2.amount p8 = 64353 ∧ relative.amount p8 = 0 := by decide
-- (9)(b): revenue down only 20% in October but 40% in September: 40% is used.
example : ({ p8 with revenue := ⟨8000000, 10000000⟩, preceding := ⟨6000000, 10000000⟩ } : Period).rrp = 4000 := by decide

-- Fifth period: a 20% decline is below 30%, so only (E + F) × G (24%); a 50% decline gives the greater (a) amount.
def p5 : Period := { number := 5, revenue := ⟨8000000, 10000000⟩, claimed := 100000000 }
example : w1.amount p5 = 24000 := by decide
example : w1.amount { p5 with revenue := ⟨5000000, 10000000⟩ } = 75000 := by decide

-- The 22nd period, a 60% decline: 60% for a tourism or hospitality entity; for others with a prior year revenue
-- decline of 55%, the lesser of 50% and 1.6 × 10% + 10%; nothing with a prior year decline of 40%.
example : basePct 22 6000 true 0 = 6000 ∧ basePct 22 6000 false 5500 = 2600 ∧ basePct 22 6000 false 4000 = 0 := by decide
-- The 27th: half the decline, or 0.8 × 10% + 5%.
example : basePct 27 6000 true 0 = 3000 ∧ basePct 27 6000 false 5500 = 1300 := by decide
-- The 18th and 21st at a 30% decline: 0.875 × 20% and 0.25 × 20%; a 50% decline in the 11th to 17th: 40%.
example : basePct 18 3000 false 0 = 1750 ∧ basePct 21 3000 false 0 = 500 ∧ basePct 12 5000 false 0 = 4000 := by decide
-- Top-up in the 11th to 17th period at a 75% decline: the lesser of 35% and 1.75 × 25%.
example : topUpPct 12 7500 = 3500 ∧ topUpPct 19 6000 = 750 ∧ topUpPct 22 9000 = 0 := by decide

-- An employee on leave with pay in the 10th period: the regulated $500 a week, plus the employer's $50 of EI and CPP.
def leave : Week := { remuneration := 100000, baseline := 100000, onLeave := true, leaveCap := 50000, contributions := 5000 }
example : subsidy { p8 with number := 10 } [leave] = 55000 := by decide
-- After the 19th period, D is nil.
example : subsidy { p8 with number := 20, threeMonth := ⟨0, 0⟩ } [leave] = 50000 := by decide

-- (2.01): a public company paying dividends to individuals; (5)(a): capped at the $500 claimed.
example : subsidy { p8 with publicDividends := true } [w1] = 0 := by decide
example : subsidy { p8 with claimed := 50000 } [w1] = 50000 := by decide
-- (9.2): the hiring subsidy of $600 exceeds the wage subsidy of $570: only it is paid.
example : choose 57000 60000 = (0, 60000) := by decide

example : (explain p8 [w1]).conclusion = true := by decide

end Canteen.Tests.WageSubsidy
