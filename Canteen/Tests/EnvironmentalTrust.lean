import Canteen.ITA.S211_6.EnvironmentalTrust

/-!
# Tests: 211.6, 107.3, 127.41, 12(1)(z.1), (z.2), 20(1)(ss), (tt)

Constructed examples.
-/

namespace Canteen.Tests.EnvironmentalTrust

open Canteen Canteen.ITA Canteen.ITA.EnvironmentalTrust

-- A mine reclamation trust created in 2015, required by a provincial order of 2015, holding deposits and government
-- bonds.
def mineTrust : Trust where
  created := ⟨2015, 4, 1⟩
  requiredBy := some ⟨2015, 9, 1⟩
  holdings := [⟨some "a", false⟩, ⟨some "b", false⟩]

example : mineTrust.qualifies = true := by decide
-- Required only by an order made two years after creation: not qualifying.
example : ({ mineTrust with requiredBy := some ⟨2017, 6, 1⟩ } : Trust).qualifies = false := by decide
-- A 1990 trust under a law of December 1995: qualifying (January 1, 1996 is later than a year after creation).
example : ({ mineTrust with created := ⟨1990, 3, 1⟩, requiredBy := some ⟨1995, 12, 31⟩ } : Trust).qualifies = true := by decide
-- Well reclamation, borrowing, or listed shares issued by a contributor: excluded.
example : ({ mineTrust with site := .well } : Trust).qualifies = false := by decide
example : ({ mineTrust with borrows := true } : Trust).qualifies = false := by decide
example : ({ mineTrust with holdings := [⟨some "c", true⟩] } : Trust).qualifies = false := by decide
-- Listed shares of an unconnected issuer are allowed after 2011, but not for an unelected pre-2012 trust.
example : ({ mineTrust with holdings := [⟨some "c", false⟩] } : Trust).qualifies = true := by decide
example : ({ mineTrust with created := ⟨2005, 1, 1⟩, requiredBy := some ⟨2005, 6, 1⟩, holdings := [⟨some "c", false⟩] } : Trust).qualifies = false := by decide
example : ({ mineTrust with created := ⟨2005, 1, 1⟩, requiredBy := some ⟨2005, 6, 1⟩, holdings := [⟨some "c", false⟩], electedNewRules := true } : Trust).qualifies = true := by decide
-- A pipeline: only for a trust created after 2011.
example : Site.pipeline.qualifying true = true ∧ Site.pipeline.qualifying false = false := by decide

-- 211.6(2): $400,000 of income at 15%: $60,000.
example : currentRateBp = 1500 := by decide
example : tax true false 400000_00 = 60000_00 := by decide
example : tax true true 400000_00 = 0 := by decide

-- 107.3(1): shared 3:1 between two mining companies.
example : shares 400000_00 [3, 1] = [300000_00, 100000_00] := by decide
-- (2): bonds costing $90,000 worth $100,000 distributed: $10,000 gain, cost $100,000.
example : distribute 90000_00 100000_00 = (10000_00, 100000_00) := by decide
-- (3): a 75% beneficiary of $2,000,000 of property when the trust ceases to qualify: $1,500,000.
example : ceaseReceipt 2000000_00 7500 = 1500000_00 := by decide

-- 12(1)(z.1), (z.2), 20(1)(ss), (tt): a beneficiary's share of $300,000, $50,000 received, an interest sold for
-- $200,000 of which $150,000 is the buyer's assumption of the reclamation obligation, and $500,000 contributed.
def miner : Beneficiary := { share := 300000_00, received := 50000_00, disposalConsideration := 200000_00, assumedObligation := 150000_00, contributions := 500000_00 }
example : miner.inclusions = 400000_00 ∧ miner.deductions = 500000_00 := by decide

-- 127.41: the 3/4 beneficiary's credit is 3/4 of the $60,000: $45,000; with $20,000 of Part I tax, $20,000 deducted
-- and $25,000 refunded.
example : credit [(60000_00, 300000_00, 400000_00)] [] = 45000_00 := by decide
example : deduction 45000_00 45000_00 20000_00 = 20000_00 := by decide
example : refund false 45000_00 20000_00 45000_00 = 25000_00 := by decide
example : refund true 45000_00 20000_00 45000_00 = 0 := by decide
-- Through a partnership: a $5,000 share added.
example : credit [(60000_00, 300000_00, 400000_00)] [5000_00] = 50000_00 := by decide

example : (explain mineTrust 400000_00).conclusion = true := by decide

end Canteen.Tests.EnvironmentalTrust
