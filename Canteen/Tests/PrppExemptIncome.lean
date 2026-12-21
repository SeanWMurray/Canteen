import Canteen.ITA.S147_5.PrppExemptIncome

/-!
# Tests: pooled registered pension plans, contributions from income exempt under the Indian Act

Constructed examples.
-/

namespace Canteen.Tests.PrppExemptIncome

open Canteen Canteen.ITA Canteen.ITA.PrppExemptIncome

-- Dana earns $20,000 off reserve and $50,000 on reserve (exempt, reported). Dana contributes $6,000 to a PRPP, $4,000
-- of it out of the exempt pay, and has $9,000 of unused room under (33) against $5,000 normally. Dana designates as
-- much as allowed.
def dana : Facts :=
  { earnedIncome := 2000000, exemptIncome := 5000000, reported := true, contributions := 600000, fromExempt := 400000,
    returned := 0, roomUnder33 := 900000, room := 500000, designationSought := 1000000 }
example : earnedForPrpp dana = 7000000 := by decide
example : nonDeductible dana = 400000 := by decide
-- Cap: lesser of $4,000 of room and the $2,000 of other contributions.
example : designationCap dana = 200000 := by decide
example : exemptIncomeContributionAmount dana = 600000 := by decide
example : deductibleContributions dana = 0 := by decide

-- Choosing to designate only $500 leaves $1,500 deductible.
def danaSmall : Facts := { dana with designationSought := 50000 }
example : deductibleContributions danaSmall = 150000 := by decide

-- Had the exempt pay not been reported, it would add nothing to earned income.
def unreportedDana : Facts := { dana with reported := false }
example : earnedForPrpp unreportedDana = 2000000 := by decide

-- A $1,000 contribution made in error and returned is deemed not made.
def danaReturned : Facts := { dana with returned := 100000 }
example : netContributions danaReturned = 500000 := by decide
example : designationCap danaReturned = 100000 := by decide

example : (explain dana).conclusion = true := by decide
