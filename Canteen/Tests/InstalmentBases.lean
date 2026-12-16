import Canteen.ITA.S157.InstalmentBases

/-!
# Tests: corporate instalment bases, Regulation 5301

Constructed examples.
-/

namespace Canteen.Tests.InstalmentBases

open Canteen Canteen.ITA Canteen.ITA.InstalmentBases

-- (1), (2): $120,000 of tax last year and $96,000 the year before, both full years.
def prior : List TaxYear := [⟨365, 120000_00⟩, ⟨365, 96000_00⟩]
example : firstBase prior = 120000_00 ∧ secondBase prior = 96000_00 := by decide
-- (3): a 146-day short year with $20,000 of tax annualizes to $50,000; the last full year's $96,000 is greater.
example : firstBase [⟨146, 20000_00⟩, ⟨365, 96000_00⟩] = 96000_00 := by decide

-- (4)(a): two predecessors, $60,000 and $40,000 for full last years (first bases $50,000 and $45,000): $100,000 and
-- $95,000. (5): if the second's last year ran 73 days with $5,000 of tax ($25,000 annualized), its $45,000 counts.
def p1 : Predecessor := ⟨⟨365, 60000_00⟩, 50000_00⟩
def p2 : Predecessor := ⟨⟨365, 40000_00⟩, 45000_00⟩
example : amalgamatedFirst [p1, p2] = 100000_00 ∧ amalgamatedSecond [p1, p2] = 95000_00 := by decide
example : amalgamatedFirst [p1, ⟨⟨73, 5000_00⟩, 45000_00⟩] = 105000_00 := by decide
-- (4)(b): a 100-day first year with $30,000 of tax ($109,500 annualized) against a $100,000 first-year base.
example : secondYearFirst ⟨100, 30000_00⟩ 100000_00 = 109500_00 := by decide

-- (6): a subsidiary with bases of $24,000 and $18,000 is wound up four complete months into the parent's year; the
-- parent's own bases are $60,000 and $50,000.
def sub : Absorbed := ⟨24000_00, 18000_00, 4⟩
example : thisYear ⟨60000_00, 50000_00⟩ sub false = ⟨84000_00, 68000_00⟩ := by decide
-- (7): instalments due before the wind-up use the parent's own bases.
example : thisYear ⟨60000_00, 50000_00⟩ sub true = ⟨60000_00, 50000_00⟩ := by decide
-- The next year: 24,000 × 4 / 12 = $8,000 on the first base, and all $24,000 on the second.
example : nextYear ⟨70000_00, 60000_00⟩ sub = ⟨78000_00, 84000_00⟩ := by decide

example : (explain prior).conclusion = true := by decide

end Canteen.Tests.InstalmentBases
