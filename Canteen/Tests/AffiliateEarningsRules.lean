import Canteen.ITA.Reg5900.AffiliateEarningsRules

/-!
# Tests: designated-person dispositions, maximum deductions and foreign rollovers (Regulation 5907(2.02), (2.03), (5.1))

Constructed examples.
-/

namespace Canteen.Tests.AffiliateEarningsRules

open Canteen Canteen.ITA Canteen.ITA.AffiliateEarningsRules

-- A treaty-country affiliate sells a business to a sister affiliate for a $2,000,000 gain (exempt), taxed $300,000,
-- in a transaction whose purpose was to step up cost in exempt surplus: an avoidance transaction, so it is taxable
-- earnings of $1,700,000.
def sale : ExemptItem := { amount := 200000000, tax := 30000000, designatedDisposition := true, avoidance := true }
example : sale.split = (0, 170000000) := by decide
-- The same sale with a bona fide purpose: exempt.
example : ({ sale with avoidance := false } : ExemptItem).split = (170000000, 0) := by decide
-- To an arm's length buyer: exempt.
example : ({ sale with designatedDisposition := false } : ExemptItem).split = (170000000, 0) := by decide

-- A Cayman affiliate computing under Part I: for its 2025 year it claimed $50,000 of CCA when $80,000 was available:
-- $80,000 is taken. For a year ending June 30, 2011, the $50,000 actually claimed.
example : deduction ⟨2025, 12, 31⟩ 5000000 8000000 = 8000000 := by decide
example : deduction ⟨2011, 6, 30⟩ 5000000 8000000 = 5000000 := by decide
example : deduction ⟨2011, 8, 20⟩ 5000000 8000000 = 8000000 := by decide

-- A German affiliate moves a factory (ACB $3,000,000, bought 2015) to a sister under a German tax-free reorganization,
-- with $40,000 of costs: proceeds $3,040,000, no gain, the sister's cost $3,040,000 and acquisition date 2015.
def factory : Rollover := { acb := 300000000, outlays := 4000000, acquired := ⟨2015, 4, 1⟩, otherwise := 500000000 }
example : factory.proceeds = 304000000 := by decide
example : factory.gain = 0 := by decide
example : factory.transfereeAcquired ⟨2026, 1, 1⟩ = ⟨2015, 4, 1⟩ := by decide
-- If German law taxed it: the 95(2) proceeds of $5,000,000 and a $1,960,000 gain.
example : ({ factory with applies := false } : Rollover).gain = 196000000 := by decide

#guard (explain sale).conclusion

end Canteen.Tests.AffiliateEarningsRules
