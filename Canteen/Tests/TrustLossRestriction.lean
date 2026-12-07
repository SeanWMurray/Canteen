import Canteen.ITA.S251_2.TrustLossRestriction

/-!
# Tests: 251.2(1), (2)(b), (3) to (7)

Constructed examples.
-/

set_option maxRecDepth 4000

namespace Canteen.Tests.TrustLossRestriction

open Canteen Canteen.ITA Canteen.ITA.TrustLossRestriction

-- (2)(b): a business trust with losses, created in 2015; an arm's length buyer acquires 60% of the units in 2026: an
-- event; 45%: none.
example : event ⟨2015, 1, 1⟩ ⟨2026, 5, 1⟩ 3000 3000 6000 6000 .other = true := by decide
example : event ⟨2015, 1, 1⟩ ⟨2026, 5, 1⟩ 3000 3000 4500 4500 .other = false := by decide
-- A majority of the capital interests alone is enough.
example : majority 2000 5100 = true := by decide

-- (3)(a): a father's units passed to his son (affiliated): no event; (b): a redemption leaving a beneficiary affiliated
-- before with a majority: none; one not affiliated: an event.
example : event ⟨2015, 1, 1⟩ ⟨2026, 5, 1⟩ 3000 3000 6000 6000 (.affiliatedAcquisition true) = false := by decide
example : event ⟨2015, 1, 1⟩ ⟨2026, 5, 1⟩ 3000 3000 6000 6000 (.variation false) = true := by decide
-- (c): the units rolled into a fresh holding trust for its units, not controlled by anyone: none.
example : (Cause.toFreshEntity true true false).excepted = true := by decide
-- (f): units of a listed investment fund trading on the exchange: none.
example : (Cause.fundTrading true false).excepted = true ∧ (Cause.fundTrading true true).excepted = false := by decide
-- (5)(a)(iii): an affiliation created to meet the exception: ignored.
example : affiliationCounts true true = false := by decide

-- (4)(a): the 70% unitholder is bought by an unrelated corporation: an event; (b): a corporation winds up and three
-- unrelated shareholders together get 80% of the units: an event; one of them already affiliated and a majority: none.
example : subsidiaryEvent true false false = true ∧ subsidiaryEvent true true false = false := by decide
example : distributionEvent 3 false false 8000 8000 = true ∧ distributionEvent 3 true false 8000 8000 = false := by decide

-- (1): a trust holding 25% of a company's shares that are 8% of its equity value and none of its debt: still a fund; a
-- trust owning a rental building: not.
example : ({ holdings := [(2500, 800, 0)] } : Fund).investmentFund = true := by decide
example : ({ holdings := [(2500, 1500, 0)] } : Fund).investmentFund = false := by decide
example : ({ businessRealOrResourceProperty := true } : Fund).investmentFund = false := by decide
-- A trustee's discretion consistent with commercial practice and immaterial: still a fixed interest.
example : fixedInterest true true true true = true ∧ fixedInterest true true true false = false := by decide
-- A subsidiary: 51% held with affiliates; a buy-sell option contingent on death is not a specified right.
example : subsidiary 5100 = true ∧ specifiedRight true = false := by decide
-- (5)(b): 40% held, 5% bought to dodge the rule ignored, and a 20% option bought for that purpose exercised: 55%.
example : testedBp 4000 500 2000 = 5500 := by decide

-- (6): at the start of the day unless elected; (7): the return is due on the balance-due day.
example : eventAtStartOfDay false = true := by decide
example : returnDue ⟨2026, 7, 30⟩ = ⟨2026, 7, 30⟩ := by decide

example : (explain ⟨2015, 1, 1⟩ ⟨2026, 5, 1⟩ 3000 3000 6000 6000 .other).conclusion = true := by decide

end Canteen.Tests.TrustLossRestriction
