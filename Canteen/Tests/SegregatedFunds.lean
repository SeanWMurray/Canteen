import Canteen.ITA.S138_1.SegregatedFunds

/-!
# Tests: 138.1

Constructed examples.
-/

namespace Canteen.Tests.SegregatedFunds

open Canteen Canteen.ITA Canteen.ITA.SegregatedFunds

-- (7): a segregated fund policy in an RRSP: not; outside one: applies. (1)(c): US equities held for the Canadian
-- business: resident.
example : applies true = false ∧ applies false = true ∧ residentFor true = true := by decide

-- (1)(d): the insurer seeds the fund with $2,000,000 and later $500,000: its interest costs $2,500,000.
example : insurerInterestCost [2000000_00, 500000_00] = 2500000_00 := by decide

-- (1)(e), (6): $100,000 of premiums with a 4% load: the policyholder's interest costs $96,000; the acquisition fee is
-- the $4,000 load and a $1,000 surrender charge.
example : policyholderCost 100000_00 4000_00 = 96000_00 ∧ acquisitionFee 4000_00 0 1000_00 0 = 5000_00 := by decide

-- (1)(g): a $10,000 reset of the guarantee into the variable reserve; (h): $7,000 moved back to a fixed account.
example : transferIn 10000_00 = ⟨10000_00, 10000_00, 10000_00⟩ ∧ transferOutPremium 7000_00 = 7000_00 := by decide

-- (1)(i): a $5,000 fee, half the interest withdrawn, then all the rest: losses of $2,500 and $2,500.
example : feeLoss 5000_00 0 60000_00 120000_00 = 2500_00 := by decide
example : feeLosses 5000_00 [(60000_00, 120000_00), (65000_00, 65000_00)] 0 = [2500_00, 2500_00] := by decide

-- (3): a $30,000 gain shared 2:1: $20,000 and $10,000.
example : flowThrough [2, 1] 30000_00 = [20000_00, 10000_00] := by decide
-- (4): shares worth $80,000 costing $50,000: $65,000 may be designated; an unallocated $3,000 loss: superficial.
example : electedProceeds 80000_00 50000_00 65000_00 = some 65000_00 ∧ unallocatedLossSuperficial 3000_00 0 = 3000_00 := by decide
-- (2.1): a 2016 non-capital loss: nil.
example : lossAvailable 2016 8000_00 = 0 ∧ lossAvailable 2019 8000_00 = 8000_00 := by decide

-- (5): a policyholder's interest costing $50,000 redeemed for $40,000: a property worth $300,000 of the trust's
-- $1,200,000 has its $250,000 cost base reduced by $2,500.
example : baseAfter 250000_00 300000_00 1200000_00 [(50000_00, 40000_00)] = 247500_00 := by decide
-- Redeemed at a gain: no reduction.
example : baseAfter 250000_00 300000_00 1200000_00 [(50000_00, 60000_00)] = 250000_00 := by decide

example : (explain 5000_00 60000_00 120000_00).conclusion = true := by decide

end Canteen.Tests.SegregatedFunds
