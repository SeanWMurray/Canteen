import Canteen.ITA.S161.LateTax

/-!
# Tests: interest and penalties on a corporation's late tax, 161(1), (2), (2.2); 162(1), (2); 163.1; 235; 248(11)

Constructed examples, at a 5% basic rate (9% on amounts owed). The year runs from day 0 to day 364; the balance-due
day is day 455.
-/

namespace Canteen.Tests.LateTax

open Canteen Canteen.ITA Canteen.ITA.LateTax

set_option maxRecDepth 8000

example : owedRate 5 = 9 := by decide
-- 248(11): $100,000 for a year at 9% compounded daily (each day rounded down): $109,414.30.
example : grow 9 10000000 365 = 10941430 := by decide

-- Quarterly instalments of $25,000.
def quarterly : List (Nat × Cents) := [(90, 2500000), (181, 2500000), (273, 2500000), (364, 2500000)]

-- Nothing paid for two quarters, then $75,000 with the third and $25,000 with the fourth: the first two instalments
-- are paid late, $1,725.95 of interest, which the offset does not reduce.
def catchUp : List (Nat × Cents) := [(273, 7500000), (364, 2500000)]
example : allocate quarterly catchUp =
    [(90, some 273, 2500000), (181, some 273, 2500000), (273, some 273, 2500000), (364, some 364, 2500000)] := by decide
example : instalmentInterest 9 455 quarterly catchUp = 172595 ∧ ifNothingPaid 9 455 quarterly = 581116 ∧
    offset 9 455 catchUp = 400785 ∧ limited 9 455 quarterly catchUp = 172595 := by decide

-- 161(2.2): all $100,000 paid on day 200: the first two instalments were late ($804.03 of interest), but the early
-- payment of the last two more than offsets it.
example : instalmentInterest 9 455 quarterly [(200, 10000000)] = 80403 ∧ limited 9 455 quarterly [(200, 10000000)] = 0 :=
  by decide
-- Paid in full in advance: nothing.
example : limited 9 455 quarterly [(30, 10000000)] = 0 := by decide

-- 163.1: a large corporation pays none of twelve $100,000 monthly instalments: $70,412.46 of interest (balance-due
-- day 425), and a penalty of half the excess over 25% of it, $26,404.67.
def monthly : List (Nat × Cents) := (List.range 12).map fun i => (30 * (i + 1), 10000000)
example : limited 9 425 monthly [] = 7041246 ∧ instalmentPenalty 7041246 (ifNothingPaid 9 425 monthly) = 2640467 := by
  decide
-- Interest of $566.79 is under the $1,000 threshold.
example : instalmentPenalty 56679 581116 = 0 := by decide

-- 161(1): $50,000 unpaid at the balance-due day, $20,000 paid 91 days later, the rest 91 days after that: $1,839.96.
example : arrears 9 5000000 455 [(546, 2000000)] 637 = 183996 := by decide
-- Left unpaid for a year: $4,706.20.
example : arrears 9 5000000 455 [] 820 = 470620 := by decide

-- 162(1): $20,000 unpaid, 4 complete months late: 5% and 4%, $1,800. 162(2): 25 months late after a demand and an
-- earlier penalty: 10% and 2% for 20 months, half the tax.
example : filingPenalty 2000000 4 false false = 180000 ∧ filingPenalty 2000000 25 true true = 1000000 := by decide
-- A demand alone is not enough for 162(2).
example : filingPenalty 2000000 25 true false = 2000000 * 17 / 100 := by decide

-- 235: $500 million of taxable capital employed in Canada, 3 months late: $2,500 a month, $7,500.
example : largeCorporation 50000000000 0 3 = 750000 := by decide

end Canteen.Tests.LateTax
