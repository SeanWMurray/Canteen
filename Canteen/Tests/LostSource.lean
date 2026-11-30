import Canteen.ITA.S20.LostSource

/-!
# Tests: borrowed money after the source of income is lost (20.1)

An investor borrowed $100,000 to buy shares, now worth $30,000. Constructed examples.
-/

namespace Canteen.Tests.LostSource

open Canteen Canteen.ITA Canteen.ITA.LostSource

def shares : Property := { borrowed := 10000000, value := 3000000, proceeds := some 3000000, outstanding := 10000000 }

-- (1)(b)(i): sold at value for $30,000: $70,000 of the loan is deemed still used to earn income from the shares.
example : shares.accountedFor = 3000000 ∧ shares.continuing = 7000000 := by decide
-- (ii): sold for $10,000 though worth $30,000: still $30,000 accounted for.
example : ({ shares with proceeds := some 1000000 } : Property).continuing = 7000000 := by decide
-- (iii): the buyer assumes $10,000 of the loan as part of the $30,000: $70,000, while $90,000 is outstanding.
example : ({ shares with reduction := 1000000, outstanding := 9000000 } : Property).continuing = 7000000 := by decide
-- (iv): kept, though the investor stops holding them to earn income, worth $40,000: $60,000.
example : ({ shares with proceeds := none, value := 4000000 } : Property).continuing = 6000000 := by decide
-- Only while outstanding: after repaying $50,000 of the loan, $50,000.
example : ({ shares with outstanding := 5000000 } : Property).continuing = 5000000 := by decide
-- Real property: not reached.
example : ({ shares with eligible := false } : Property).continuing = 0 := by decide

-- (2): a business closes with $200,000 of borrowing. The truck is sold for $50,000; equipment worth $80,000, used 60%
-- in the business, is taken for personal use ((3)(a), (b)): $48,000. $102,000 is still deemed used in the business.
def disposals : List Disposal := [⟨"truck", 5000000, 1, 1⟩, ⟨"equipment", 8000000, 3, 5⟩]
example : allocate 20000000 disposals = [5000000, 4800000] ∧ remaining 20000000 disposals = 10200000 := by decide
-- $10,000 of interest on the $200,000: $5,100 deductible.
example : deductibleInterest 1000000 (remaining 20000000 disposals) 20000000 = 510000 := by decide
-- Disposals worth more than the borrowing: nothing left.
example : remaining 20000000 [⟨"building", 30000000, 1, 1⟩] = 0 := by decide

end Canteen.Tests.LostSource
