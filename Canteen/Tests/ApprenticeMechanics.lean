import Canteen.ITA.S8.ApprenticeMechanics

/-!
# Tests: apprentice mechanics' tools (8(1)(r), 8(6), (7))

Constructed examples; the Canada employment amount is taken as $1,433.
-/

namespace Canteen.Tests.ApprenticeMechanics

open Canteen Canteen.ITA Canteen.ITA.ApprenticeMechanics

-- Theo, a first-year apprentice mechanic earning $30,000, must buy $9,000 of tools. B is the greater of $2,433 and
-- 5% of $30,000 ($1,500): $2,433. He may deduct $6,567, and claims $4,000, carrying $2,567 forward.
def theo : Year :=
  { toolCost := 900000, employmentAmount := 143300, apprenticeIncome := 3000000, income := 3000000, claim := 400000 }
example : threshold theo = 243300 := by decide
example : available theo = 656700 := by decide
example : deduction theo = 400000 := by decide
example : carryForward theo = 256700 := by decide

-- Next year, now licensed and no longer an apprentice, he buys nothing but claims the $2,567 carried.
def theoNext : Year :=
  { toolCost := 0, employmentAmount := 143300, apprenticeIncome := 0, carried := 256700, income := 5500000,
    claim := 256700 }
example : deduction theoNext = 256700 := by decide

-- A senior apprentice earning $60,000 has a $3,000 threshold (5%), so $2,500 of tools gives nothing.
def senior : Year :=
  { toolCost := 250000, employmentAmount := 143300, apprenticeIncome := 6000000, income := 6000000, claim := 250000 }
example : deduction senior = 0 := by decide

-- For capital cost allowance, a $9,000 tool set with L = $6,567 and M = $9,000 has a cost of $2,433.
example : adjustedCost 900000 656700 900000 = 243300 := by decide

example : (explain theo).conclusion = true := by decide
