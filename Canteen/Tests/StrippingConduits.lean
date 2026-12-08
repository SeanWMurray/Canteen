import Canteen.ITA.S212.StrippingConduits

/-!
# Tests: 212.1(2), (3)(b) to (d), (5) to (7), 214(18)

Constructed examples.
-/

namespace Canteen.Tests.StrippingConduits

open Canteen Canteen.ITA Canteen.ITA.StrippingConduits

-- 212.1(2): $300,000 of paid-up capital ground; a later redemption pays non-residents $500,000 of 84(3) dividends,
-- $200,000 more than without the grind: $200,000 restored.
example : pucAddBack 500000_00 300000_00 300000_00 = 200000_00 := by decide

-- (3)(b): a non-resident holds 20 shares, its 16-year-old daughter 10, its holding company 15, an unrelated friend 30:
-- 45 are its; with two others holding 10 of 100, a group of three controls (55).
example : attributedShares [(.self, 20), (.minorChildOrSpouse, 10), (.controlledCorporation, 15), (.other, 30)] = 45 := by decide
example : groupControl 3 55 100 = true ∧ groupControl 6 55 100 = false ∧ groupControl 3 50 100 = false := by decide

-- (6)(b): a partnership in which a non-resident holds 40% sells Canadian shares worth $1,000,000 to a related Canadian
-- corporation for $900,000 of cash and a $100,000 note: the non-resident sells $400,000 of shares for $400,000.
def nr : Interest := { value := 400_00, allInterests := 1000_00 }
example : nr.sharesTraded 1000000_00 1000000_00 = (400000_00, 400000_00) := by decide
-- (6)(d): of 10,000 common shares the partnership holds, 4,000 are the non-resident's, for connection.
example : nr.sharesOwned 10000 = 4000 := by decide
-- (7): a 10% discretionary interest set up to avoid 212.1(1.1): the whole.
example : ({ value := 100_00, allInterests := 1000_00, discretionaryAvoidance := true } : Interest).sharesOwned 10000 = 10000 := by decide
-- (6)(a): a non-resident sells its trust units (worth $2,000,000, $1,500,000 of it from Canadian shares) for $2,000,000
-- cash: $1,500,000 of shares sold, for $1,500,000.
example : saleThroughInterest 2000000_00 1500000_00 2000000_00 = (1500000_00, 1500000_00) := by decide

-- 214(18): $1,000,000 of interest to a foreign parent, $300,000 denied by 18.4(4): $300,000 a dividend, $700,000
-- interest.
example : hybridSplit 1000000_00 300000_00 = (300000_00, 700000_00) := by decide

example : (explain nr 1000000_00 1000000_00).conclusion = true := by decide

end Canteen.Tests.StrippingConduits
