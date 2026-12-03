import Canteen.ITA.S125_7.RecoveryHiring

/-!
# Tests: the Canada recovery hiring program, 125.7(2.2)

Constructed examples.
-/

namespace Canteen.Tests.RecoveryHiring

open Canteen Canteen.ITA Canteen.ITA.WageSubsidy Canteen.ITA.RecoveryHiring

-- The 17th period (June 2021), revenue down 5%: a CCPC that has grown its payroll since the 14th period.
def p17 : Period := { number := 17, revenue := ⟨9500000, 10000000⟩, claimed := 100000000 }
def ccpc : Entity := {}
-- Current weeks: $1,000; $1,500 (capped at $1,129); a non-arm's length relative paid $1,000 with a $500 baseline; an
-- employee on leave with pay. Base weeks: $1,000.
def current : List Week :=
  [{ remuneration := 100000, baseline := 100000 }, { remuneration := 150000, baseline := 150000 },
   { remuneration := 100000, baseline := 50000, armsLength := false },
   { remuneration := 100000, baseline := 100000, onLeave := true }]
def base : List Week := [{ remuneration := 100000, baseline := 100000 }]
example : total current = 262900 ∧ total base = 100000 := by decide
-- 50% of the $1,629 growth.
example : subsidy ccpc p17 current base = 81450 := by decide
-- The 20th period: 40%; the 21st: 30%.
example : subsidy ccpc { p17 with number := 20, revenue := ⟨8000000, 10000000⟩ } current base = 65160 := by decide
example : rate 21 = 3000 := by decide
-- The 18th period with revenue down only 8%: not over 10%, so not a qualifying recovery entity.
example : subsidy ccpc { p17 with number := 18, revenue := ⟨9200000, 10000000⟩ } current base = 0 := by decide
-- A non-CCPC corporation, or a partnership 60% held by public corporations: nothing.
example : subsidy { nonCcpcCorporation := true } p17 current base = 0 := by decide
example : subsidy { outsideInterests := 600, allInterests := 1000 } p17 current base = 0 := by decide
-- No growth: nothing.
example : subsidy ccpc p17 base current = 0 := by decide
-- (9.2): the wage subsidy of $500 against this $814.50: only the hiring subsidy is paid.
example : choose 50000 (subsidy ccpc p17 current base) = (0, 81450) := by decide

example : (explain ccpc p17 current base).conclusion = true := by decide

end Canteen.Tests.RecoveryHiring
