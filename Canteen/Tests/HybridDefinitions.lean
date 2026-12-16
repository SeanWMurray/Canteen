import Canteen.ITA.S18.HybridDefinitions

/-!
# Tests: Canadian and foreign ordinary income, exempt dealer compensation payments, 18.4(1)

Constructed examples.
-/

namespace Canteen.Tests.HybridDefinitions

open Canteen Canteen.ITA Canteen.ITA.HybridDefinitions

-- A Canadian corporation receives $1,000,000 of interest: all Canadian ordinary income; a $1,000,000 dividend it
-- deducts under 112: none.
example : (Direct.mk 1000000_00 0 0 0).amount = 1000000_00 := by decide
example : (Direct.mk 1000000_00 0 1000000_00 0).amount = 0 := by decide

-- A partnership earns $1,000,000 for the payment out of $4,000,000 of income from the source, of which Canadian
-- residents' shares are $3,000,000: $750,000.
example : (Partnership.mk 1000000_00 3000000_00 4000000_00 0).amount = 750000_00 := by decide

-- A controlled foreign affiliate's $1,000,000 of foreign accrual property income at an 80% participating percentage:
-- $800,000.
example : (ThroughFapi.mk 1000000_00 800000 ppm).amount = 800000_00 := by decide

-- A foreign lender taxed at 25% on $1,000,000: all of it.
def lender : Foreign := { included := 1000000_00, tax := 250000_00, rate := 250000, highestRate := 250000 }
example : lender.amount = 1000000_00 := by decide
-- Taxed at 5% where the top rate on such income is 25%: F takes out 80%, leaving $200,000.
example : ({ lender with tax := 50000_00, rate := 50000 } : Foreign).amount = 200000_00 := by decide
-- Half the tax refunded to its shareholder: E takes out $500,000.
example : ({ lender with refunded := 125000_00 } : Foreign).amount = 500000_00 := by decide
-- Under a controlled foreign company regime only, or at a nil rate: none.
example : ({ lender with excludedRegime := true } : Foreign).amount = 0 := by decide
example : ({ lender with nilRate := true } : Foreign).amount = 0 := by decide

-- A dealer's compensation payment from its regulated U.K. trading affiliate, dealing with local clients: exempt; under
-- a structured arrangement, or from an affiliate without a market presence: not.
example : ({} : DealerPayment).exempt = true := by decide
example : ({ structured := true } : DealerPayment).exempt = false := by decide
example : ({ marketPresence := false } : DealerPayment).exempt = false := by decide

example : hybridMismatchAmount (some (.transfer 300000_00)) = 300000_00 ∧ hybridMismatchAmount none = 0 := by decide

example : (explain lender).conclusion = true := by decide

end Canteen.Tests.HybridDefinitions
