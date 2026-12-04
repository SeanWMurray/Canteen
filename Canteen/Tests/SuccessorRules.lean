import Canteen.ITA.S66.SuccessorRules

/-!
# Tests: section 66.7, foreign and pre-1972 successor pools and the original and predecessor owner rules

Constructed examples.
-/

namespace Canteen.Tests.SuccessorRules

open Canteen Canteen.ITA Canteen.ITA.SuccessorRules

-- (1): a $500,000 pre-1972 pool against $300,000 of income from the property, $100,000 already used by other
-- successor deductions: $200,000.
def old : Cede := { remaining := 500000_00, income := 300000_00, otherDeductions := 100000_00 }
example : old.deduction = 200000_00 := by decide
-- Income above the pool: the pool.
example : ({ remaining := 50000_00, income := 300000_00 } : Cede).deduction = 50000_00 := by decide

-- (2): $1,000,000 of foreign exploration and development expenses, $40,000 of production income and $250,000 of
-- designated Canadian production income: the designation is capped at 10% of the pool ($100,000), so $140,000.
def fede : Foreign := { pool := 1000000_00, income := 40000_00, designated := 250000_00 }
example : fede.fedeA = 1000000_00 ∧ fede.designatedPart fede.fedeA = 100000_00 ∧ fede.fede = 140000_00 := by decide
-- $60,000 of the room already used for the owner's other properties: $40,000 of designation, so $80,000.
example : ({ fede with otherTenPct := 60000_00 } : Foreign).fede = 80000_00 := by decide
-- An 80(8) reduction of $950,000 leaves a pool of $50,000 and $5,000 of designation room: $45,000.
example : ({ fede with reductions80_8 := 950000_00 } : Foreign).fede = 45000_00 := by decide

-- (2.3): a $2,000,000 cumulative foreign resource expense, $200,000 receivable: 30% of $1,800,000 is $540,000; income
-- of $500,000 plus designated $80,000 (room $54,000): $554,000, so $540,000.
def fre : Foreign := { pool := 2000000_00, receivables := 200000_00, income := 500000_00, designated := 80000_00 }
example : fre.freA = 540000_00 ∧ fre.freB = 554000_00 ∧ fre.fre = 540000_00 := by decide
-- Bought in the year from a related owner (not by amalgamation): nil.
example : ({ fre with nonArmsLengthInYear := true } : Foreign).fre = 0 := by decide

-- (2.1), (2.2): $90,000 sourced to a country with $200,000 of the $300,000 specified expenses: $60,000.
example : sourced 90000_00 200000_00 300000_00 = 60000_00 ∧ sourced 90000_00 0 0 = 0 := by decide

-- (6), (7), (8): all the properties: applies; some only, no election: not; elected: applies; a vertical amalgamation:
-- not; before 1985, all the business property.
example : ({ allResourceProperties := true } : Acquisition).applies = true ∧ ({} : Acquisition).applies = false ∧
    ({ elected := true } : Acquisition).applies = true ∧
    ({ elected := true, vertical := true } : Acquisition).applies = false ∧
    ({ before1985 := true, allBusinessProperty := true } : Acquisition).applies = true := by decide

-- (9): $70,000 that would become exploration expense, against a $50,000 development pool: $50,000 moves.
example : reclassify 70000_00 50000_00 10000_00 = (0, 60000_00) := by decide

-- (10.1): a 40% wind-up share of a $1,000,000 property: $400,000; income: lesser of $250,000 actual and 40% of $500,000.
example : portion 1000000_00 40 100 = 400000_00 ∧ amalgamatedIncome 250000_00 500000_00 40 100 = 200000_00 := by decide

-- (11): an acquisition to avoid the limits before an acquisition of control is ignored.
example : deemedNotAcquired true true = true ∧ deemedNotAcquired false true = false := by decide

-- (12), (12.1): two dispositions transferring $300,000 and $200,000 (with $100,000 designated on the second); the owner
-- claimed $250,000 and would have included $0: specified $250,000; deemed claimed from the pools $250,000 then $0.
example : specified [(300000_00, 0), (200000_00, 100000_00)] 250000_00 0 = 250000_00 := by decide
example : deemedClaimed 250000_00 [300000_00, 100000_00] = [250000_00, 0] := by decide
example : successorBase 300000_00 250000_00 = 50000_00 ∧ ownerPool 500000_00 300000_00 = 200000_00 := by decide

-- (14), (15), (15.1): a predecessor keeps the year's (3) deduction, its (4) deduction only at arm's length, never (2).
example : predecessorKeeps .exploration false = true ∧ predecessorKeeps .development false = false ∧
    predecessorKeeps .development true = true ∧ predecessorKeeps .fede true = false := by decide

-- (16): transfers [successor, outside, successor, successor]: only the two latest prior owners count.
example : recognized [true, false, true, true] = 2 ∧ recognized [true, true] = 2 ∧ recognized [false] = 0 := by decide

-- (17)
example : barred true true = true ∧ barred false true = false := by decide

example : (explain fre).conclusion = true := by decide

end Canteen.Tests.SuccessorRules
