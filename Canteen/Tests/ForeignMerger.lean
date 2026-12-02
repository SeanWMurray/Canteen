import Canteen.ITA.S87.ForeignMerger

/-!
# Tests: foreign mergers, 87(8) to (8.2), and 87(10)

A Canadian investor holds shares of a U.S. corporation (cost $100,000) that merges into another U.S. corporation; it
receives shares worth $250,000. Constructed examples.
-/

namespace Canteen.Tests.ForeignMerger

open Canteen Canteen.ITA Canteen.ITA.ForeignMerger

def merger : Merger := {}
def investor : Holder := { adjustedCostBase := 10000000, valueReceived := 25000000 }

-- 87(8): the shares roll over: no gain, the new shares cost $100,000.
example : gain merger investor = 0 ∧ newCost merger investor = 10000000 := by decide
-- Electing out: a $150,000 gain.
example : gain merger { investor with electsOut := true } = 15000000 := by decide
-- Cash as well as shares: no rollover.
example : gain merger { investor with onlyShares := false } = 15000000 := by decide
-- (8.1)(a): not substantially all the property (judged): not a foreign merger.
example : gain { merger with property := .judged "J-87-8.1" false } investor = 15000000 := by decide
example : (explain { merger with property := .judged "J-87-8.1" false } investor).reliesOn = ["J-87-8.1"] := by decide

-- 87(10): a listed share exchanged and redeemed 30 days after the amalgamation is deemed listed; 90 days, not.
example : deemedListed true true 30 = true ∧ deemedListed true true 90 = false := by decide

end Canteen.Tests.ForeignMerger
