import Canteen.ITA.S212.RoyaltyWithholding

/-!
# Tests: 212(1)(d), (16)

Constructed examples.
-/

namespace Canteen.Tests.RoyaltyWithholding

open Canteen Canteen.ITA Canteen.ITA.RoyaltyWithholding

-- A Canadian software company pays a US parent $400,000 for the right to use a patent in Canada: $100,000 at 25%, or
-- $40,000 at a 10% treaty rate.
example : tax .useInCanada [] 400000_00 = 100000_00 ∧ tax .useInCanada [] 400000_00 10 = 40000_00 := by decide
-- A royalty to an author for publishing a novel: excluded (vi).
example : tax .otherRentOrRoyalty [.culturalCopyright] 50000_00 = 0 := by decide
-- Consulting fees fixed in advance, or contingent but for negotiating a contract: not within (iii).
example : (Kind.services false false).within = false ∧ (Kind.services true true).within = false := by decide
-- Fees of 3% of the payer's sales for technical services: within (iii).
example : tax (.services true false) [] 90000_00 = 22500_00 := by decide
-- An oil royalty on Canadian production: within (v); an instalment on farmland sold: not.
example : (Kind.production false).within = true ∧ (Kind.production true).within = false := by decide
-- Rent on a US warehouse used by a Canadian company's US branch: excluded (ix).
example : taxable .otherRentOrRoyalty [.tangibleOutsideCanada] = false := by decide
-- 212(16): 60-day rental of rolling stock from a resident of a country giving similar relief: excluded; without it:
-- taxable.
example : taxable .useInCanada [.railwayRollingStock true true false] = false := by decide
example : taxable .useInCanada [.railwayRollingStock true false false] = true := by decide

example : (explain .useInCanada [] 400000_00).conclusion = true := by decide

end Canteen.Tests.RoyaltyWithholding
