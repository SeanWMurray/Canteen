import Canteen.ITA.S80.SyntheticDispositions

/-!
# Tests: 80.6, 248(1) "synthetic disposition arrangement", 40(3.14)

Constructed examples.
-/

namespace Canteen.Tests.SyntheticDispositions

open Canteen Canteen.ITA Canteen.ITA.SyntheticDispositions

-- A founder holding listed shares (cost $1,000,000, worth $5,000,000) enters a two-year total return swap and collar
-- locking in their value: deemed disposed of for $5,000,000, a $4,000,000 gain, new cost $5,000,000.
def collar : Arrangement := { byTaxpayer := true, eliminatesRiskAndOpportunity := true, periodYearOrMore := true }
example : collar.isSynthetic = true := by decide
example : deemedGain collar [] 5000000_00 1000000_00 = 4000000_00 := by decide
example : newCost collar [] 5000000_00 1000000_00 = 5000000_00 := by decide
-- A nine-month hedge: no deemed disposition.
example : deemedDisposition { collar with periodYearOrMore := false } [] = false := by decide
-- Hedging only half the upside does not eliminate substantially all the opportunity for gain.
example : deemedDisposition { collar with eliminatesRiskAndOpportunity := false } [] = false := by decide
-- The shares are sold under the arrangement within the year (80.6(2)(e)), or are mark-to-market property: excepted.
example : deemedDisposition collar [.disposedWithinYear] = false := by decide
example : newCost collar [.markToMarket] 5000000_00 1000000_00 = 1000000_00 := by decide
-- A spouse enters the swap: synthetic only if for that effect.
def spouse : Arrangement := { collar with byTaxpayer := false, byNonArmsLength := true }
example : spouse.isSynthetic = false ∧ ({ spouse with forThatEffect := true } : Arrangement).isSynthetic = true := by
  decide

-- 40(3.14): a general partner of a limited liability partnership is not a limited partner; one with a put protecting
-- it from loss, or a shell existing to limit liability, is.
example : ({} : Member).isLimitedPartner = false := by decide
example : ({ protected_ := true } : Member).isLimitedPartner = true := by decide
example : ({ existsToLimitLiability := true } : Member).isLimitedPartner = true := by decide

example : (explain collar [] 5000000_00 1000000_00).conclusion = true := by decide

end Canteen.Tests.SyntheticDispositions
