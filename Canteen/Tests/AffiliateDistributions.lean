import Canteen.ITA.S90.AffiliateDistributions

/-!
# Tests: 90(1) to (5), (6.1), (6.11), (8.01), (8.1) and 92(1.1) to (6)

Constructed examples.
-/

namespace Canteen.Tests.AffiliateDistributions

open Canteen Canteen.ITA Canteen.ITA.AffiliateDistributions

-- 90(2), (5): a $500,000 pro rata dividend is a dividend; a $300,000 redemption is not; a $200,000 paid-up capital
-- reduction with the election is a qualifying return of capital; a $100,000 non-pro-rata payment is not a dividend.
def ds : List Distribution := [{ amount := 500000_00 }, { amount := 300000_00, occasion := .redemption },
  { amount := 200000_00, electedReturnOfCapital := true }, { amount := 100000_00, proRata := false }]
example : inclusion ds = 500000_00 := by decide
-- (3), (4): the election needs a related Canadian sister company holding the affiliate to join.
example : electionValid true [true] = true ∧ electionValid true [false] = false := by decide

-- (6.11): on winding up a partnership taxpayer, a 40% partner carries 40% of the $1,000,000 earlier inclusion.
example : successorShare 1000000_00 40 100 = 400000_00 := by decide
-- (8.01): a partnership borrower one of whose members is related to the creditor: not at arm's length.
example : armsLength true [true, false] = false := by decide

-- (8.1): average peak upstream deposits $1,000,000,000 (A $900,000,000), excess liquidity $500,000,000 over $200,000,000
-- of Canadian indebtedness (B $300,000,000), last year A $800,000,000 and B $300,000,000 (C $500,000,000): $100,000,000
-- deemed loaned.
example : bankDeemedLoan 1000000000_00 500000000_00 200000000_00 800000000_00 300000000_00 = 100000000_00 := by decide
-- A $150,000,000 negative amount repays earlier deemed loans of $100,000,000 then $100,000,000: nil and $50,000,000 left.
example : repay 150000000_00 [100000000_00, 100000000_00] = [0, 50000000_00] := by decide

-- 92(2): a $1,000,000 share; a $300,000 pre-acquisition surplus dividend with $20,000 of foreign tax: $720,000.
example : ({ cost := 1000000_00, preAcquisition := 300000_00, foreignTax := 20000_00 } : Share).adjustedCostBase =
    720000_00 := by decide

-- 92(4): a member deducted $200,000 under 113(1)(d) on partnership dividends ($10,000 foreign tax); it sells half its
-- interest: $95,000 added to proceeds.
example : interestAddition 200000_00 10000_00 0 50 100 = 95000_00 := by decide
-- 92(5), (6): the partnership sells the share: the rest, $95,000, is a gain.
example : shareGain 200000_00 10000_00 95000_00 = 95000_00 := by decide

example : (explain ds).conclusion = true := by decide

end Canteen.Tests.AffiliateDistributions
