import Canteen.ITA.S104.EstateBenefits

/-!
# Tests: benefits flowing through an estate (104(7.02) to (7.2), (27) to (28))

Constructed examples.
-/

namespace Canteen.Tests.EstateBenefits

open Canteen Canteen.ITA Canteen.ITA.EstateBenefits

-- Joe's estate receives his $200,000 RPP lump sum and designates it to his widow Ana: she may roll it to her RRSP.
example : applies true true .rppLumpSum .spouse = .rrspRollover60j := by decide
-- A share to his dependent disabled daughter qualifies for the 60(l) rollover (RRSP or RDSP); to his 12-year-old grandson,
-- for an annuity to 18.
example : applies true true .rppLumpSum .dependentInfirmChild = .rollover60l := by decide
example : applies true true .rppLumpSum .minorChild = .minorAnnuity60l := by decide
-- His pension annuity payments shared with Ana are pension income for her pension credit.
example : applies true true .pensionAnnuity .spouse = .pensionIncomeCredit := by decide
-- His DPSP lump sum designated to Ana may be rolled over too; to his adult son it is ordinary income.
example : applies true true .dpspLumpSum .spouse = .rrspRollover60j := by decide
example : applies true true .dpspLumpSum .other = .ordinary := by decide
-- If the estate is not a graduated rate estate, or does not designate, nothing flows through.
example : applies false true .rppLumpSum .spouse = .ordinary := by decide
-- His employer's $10,000 death benefit paid via the estate to Ana is hers for the exclusion.
example : applies true false .deathBenefit .spouse = .deathBenefitExclusion := by decide

-- The estate pays a $50,000 bequest to a charity credited to Joe's final return: it cannot also deduct it under 104(6).
example : deduction7_02 8000000 5000000 = 3000000 := by decide

-- A commercial trust giving one unitholder 60% of capital but 10% of income, for that purpose, loses its 104(6)(b)
-- deduction; a family trust does not.
example : deduction7_1 false true 10000000 = 0 := by decide
example : deduction7_1 true true 10000000 = 10000000 := by decide
-- Selling a right bought to avoid that rule for $30,000 with a $5,000 cost amount: $25,000 is income.
example : inclusion7_2 true false 3000000 500000 = 2500000 := by decide

#guard (explain true true .rppLumpSum .spouse).conclusion

end Canteen.Tests.EstateBenefits
