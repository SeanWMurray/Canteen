import Canteen.ITA.S97.PartnershipTransfers

/-!
# Tests: 97(1), (3) to (5), 100(1.3) to (1.5), 102

Constructed examples.
-/

namespace Canteen.Tests.PartnershipTransfers

open Canteen Canteen.ITA Canteen.ITA.PartnershipTransfers

-- 97(1): a partner contributes land worth $500,000 without electing: both sides at $500,000.
example : withoutElection true 500000_00 200000_00 = (500000_00, 500000_00) := by decide

-- 97(3): after buying Target, Target drops its inventory into a partnership before the wind-up and bump: no election.
def series : BumpSeries := ⟨true, true, true, true, true, true⟩
example : series.blocks = true ∧ ({ series with ineligibleProperty := false } : BumpSeries).blocks = false := by decide

-- 97(4): equipment with a $100,000 capital cost and $60,000 UCC rolled in at $60,000: the partnership's capital cost is
-- $100,000 with $40,000 of CCA deemed claimed (so recapture is preserved).
example : preserved true 100000_00 60000_00 = ⟨100000_00, 40000_00⟩ ∧ (preserved true 100000_00 60000_00).ucc = 60000_00 := by decide
-- Proceeds above cost: the proceeds.
example : preserved true 100000_00 120000_00 = ⟨120000_00, 0⟩ := by decide
-- (5): a mechanic's tools (original cost $8,000 ignoring 8(7)) rolled in at $3,000.
example : preserved true 8000_00 3000_00 = ⟨8000_00, 5000_00⟩ := by decide

-- 100(1.3): selling an interest to a non-resident where 95% of the property is used in Canadian branches: excepted;
-- 85%: not.
example : peException true 95_00 100_00 95_00 100_00 = true ∧ peException true 85_00 100_00 95_00 100_00 = false := by decide
-- (1.4), (1.5): a partner's interest worth $1,000,000 diluted to $400,000 by a pension fund's subscription, to avoid
-- 100(1): a $600,000 gain.
example : dilutionGain true true 1000000_00 400000_00 = 600000_00 ∧ dilutionGain false true 1000000_00 400000_00 = 0 := by decide

-- 102: residents and a Canadian member partnership: Canadian; a US LLC member: not.
example : canadianPartnership [.person true, .partnership true] = true ∧ canadianPartnership [.person true, .person false] = false := by decide

example : (explain true 100000_00 60000_00).conclusion = true := by decide

end Canteen.Tests.PartnershipTransfers
