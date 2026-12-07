import Canteen.ITA.S131.FundSwitches

/-!
# Tests: 131(3) to (4.1), (8.01), (11)

Constructed examples.
-/

namespace Canteen.Tests.FundSwitches

open Canteen Canteen.ITA Canteen.ITA.FundSwitches

-- (3.1): a 2025 year, the return filed on time: interest from April 30, 2026; filed late on August 15, 2026: from
-- September 14, 2026, 30 days to October 14.
example : interestStart ⟨2025, 12, 31⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = ⟨2026, 4, 30⟩ := by decide
example : interestStart ⟨2025, 12, 31⟩ ⟨2026, 8, 15⟩ ⟨2026, 6, 30⟩ = ⟨2026, 9, 14⟩ := by decide
example : interestDays ⟨2025, 12, 31⟩ ⟨2026, 8, 15⟩ ⟨2026, 6, 30⟩ ⟨2026, 10, 14⟩ = 30 := by decide
-- (3.2): $1,200 of interest paid, $800 on the reduced refund: $400 payable.
example : overpaidInterest 1200_00 800_00 = 400_00 := by decide
-- (3): a $50,000 refund against a $20,000 liability: $20,000 applied, $30,000 paid.
example : applyRefund 50000_00 20000_00 = (20000_00, 30000_00) := by decide

-- (4): a redemption by a mutual fund corporation: no 84(3) dividend; (11)(c) an electing LSVCC: yes.
example : section84Applies true false = false ∧ section84Applies true true = true ∧ section84Applies false false = true := by decide

-- (4.1): switching from the Canadian equity class to the US equity class of a corporate-class fund: no rollover; a
-- $10,000 gain on shares costing $40,000 worth $50,000.
def classSwitch : Exchange := {}
example : classSwitch.rolloverAvailable = false := by decide
example : switch classSwitch 40000_00 50000_00 = (10000_00, 0) := by decide
-- (b): series F to series A of the same class and fund: rollover available.
example : ({ sameClass := true, sameProperty := true, singleFund := true } : Exchange).rolloverAvailable = true := by decide
-- (a): a fund merger exchanging the whole class for shares backed by the same portfolio, bona fide: available.
example : ({ reorganization := true, wholeClassExchanged := true, sameProperty := true } : Exchange).rolloverAvailable = true := by decide
-- Undertaken to qualify: not.
example : ({ reorganization := true, wholeClassExchanged := true, sameProperty := true, bonaFide := .judged "to-qualify" false } : Exchange).rolloverAvailable = false := by decide
-- Not a fund class: (4.1) does not touch it.
example : ({ fundClass := false } : Exchange).rolloverAvailable = true := by decide

-- (8.01): incorporated June 1, 2015, electing: a mutual fund corporation in 2016 until it qualifies on May 1, 2017.
example : deemedMutualFund (some ⟨2015, 6, 1⟩) (some ⟨2017, 5, 1⟩) true true true ⟨2016, 6, 1⟩ = true := by decide
example : deemedMutualFund (some ⟨2015, 6, 1⟩) (some ⟨2017, 5, 1⟩) true true true ⟨2017, 6, 1⟩ = false := by decide
-- Incorporated after March 21, 2016: no.
example : deemedMutualFund (some ⟨2016, 4, 1⟩) none true true true ⟨2016, 6, 1⟩ = false := by decide

-- (11): a prescribed LSVCC's capital dividend account and 111(1)(b) deductions count as nil.
example : lsvcc true ⟨30000_00, 70000_00⟩ = (0, 0, false) := by decide

example : (explain classSwitch 40000_00 50000_00).conclusion = true := by decide

end Canteen.Tests.FundSwitches
