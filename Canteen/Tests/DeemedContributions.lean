import Canteen.ITA.S94.DeemedContributions

/-!
# Tests: 94(2)

Constructed examples.
-/

namespace Canteen.Tests.DeemedContributions

open Canteen Canteen.ITA Canteen.ITA.DeemedContributions

-- (a), (b): a Canadian owner sells a patent at $100,000 below value to a company the offshore trust owns: $100,000.
example : (Transaction.valueShift 100000_00).amount = 100000_00 := by decide
-- (c): restricted property lent to a holding company whose shares the trust holds, to avoid tax: its value.
example : (Transaction.intermediary 750000_00 true true).amount = 750000_00 ∧
    (Transaction.intermediary 750000_00 true false).amount = 0 := by decide
-- (d), (e): guaranteeing a $2,000,000 bank loan to the trust: $2,000,000.
example : (Transaction.guarantee 2000000_00).amount = 2000000_00 := by decide
-- (f), (h): managing the trust's portfolio for free, worth $60,000: $60,000; an exempt service: nil.
example : (Transaction.service 60000_00 false).amount = 60000_00 ∧ (Transaction.service 60000_00 true).amount = 0 := by decide
-- (q): buying a fixed interest worth $40,000 from another beneficiary: $40,000. (v): a bank loan on market terms:
-- nil. (s): a promoter's required units within 24 months: nil.
example : (Transaction.fixedInterestPurchase 40000_00).amount = 40000_00 ∧ (Transaction.sfiLoan 5000000_00).amount = 0 ∧
    (Transaction.promoterUnits 10000_00 true).amount = 0 := by decide

-- (k), (l), (n): a non-resident uncle transfers $500,000 at the Canadian nephew's direction to avoid 94: both
-- contribute; a controlled foreign affiliate's transfer at a resident's direction: both; a partnership's: with its
-- members.
example : contributors "uncle" [("nephew", .directed true)] = ["uncle", "nephew"] := by decide
example : contributors "uncle" [("nephew", .directed false)] = ["uncle"] := by decide
example : contributors "CFA" [("owner", .foreignAffiliate true true)] = ["CFA", "owner"] := by decide
example : contributors "LP" [("A", .throughEntity), ("B", .throughEntity)] = ["LP", "A", "B"] := by decide

-- (r), (t): sold to an arm's length buyer on arm's length terms: no longer a contribution.
example : stillContribution true true = false ∧ stillContribution true false = true := by decide

example : total [.guarantee 2000000_00, .service 60000_00 false, .sfiLoan 1000000_00] = 2060000_00 := by decide

example : (explain (.guarantee 2000000_00)).conclusion = true := by decide

end Canteen.Tests.DeemedContributions
