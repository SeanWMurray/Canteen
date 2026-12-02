import Canteen.ITA.S219.BranchTax

/-!
# Tests: the branch tax, 219

A U.S. corporation's Canadian branch earns $1,000,000 of taxable income earned in Canada and pays $260,000 of federal and
provincial tax; it claims a $200,000 investment allowance (of $300,000 allowed). Constructed examples.
-/

namespace Canteen.Tests.BranchTax

open Canteen Canteen.ITA Canteen.ITA.BranchTax

def branch : Facts := { taxableIncomeEarnedInCanada := 100000000, taxes := 26000000, baseWithout := 100000000, allowanceClaimed := 20000000, allowanceMaximum := 30000000 }

-- $1,000,000 less $260,000 of taxes and the $200,000 allowance: $540,000 at 25%.
example : base branch = 54000000 ∧ tax branch = 13500000 := by decide
-- Under the Canada–U.S. convention: 5%, after a $500,000 exemption.
example : tax { branch with rateBp := 500, treatyExemption := 50000000 } = 200000 := by decide
-- (g): next year, the allowance is added back.
example : additions { branch with priorAllowance := allowance branch } = 120000000 := by decide
-- (j): no allowance if not carrying on business in Canada at year end.
example : base { branch with carryingOnAtYearEnd := false } = 74000000 := by decide
-- (l): business property worth $2,000,000 transferred to a Canadian subsidiary for $1,500,000 of paid-up capital.
example : transferDeduction { branch with transfers := [{ fairMarketValue := 200000000, pucIncrease := 150000000, proceeds := 200000000 }] } = 50000000 := by
  decide
-- (2): a transportation company.
example : tax { branch with exempt := true } = 0 := by decide

end Canteen.Tests.BranchTax
