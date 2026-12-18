import Canteen.ITA.S122_61.ChildBenefit

/-!
# Tests: the Canada child benefit and child disability benefit (122.61)

Constructed examples. The first use the Act's 2016 amounts; the last uses indexed amounts given for a later year.
-/

namespace Canteen.Tests.ChildBenefit

open Canteen Canteen.ITA Canteen.ITA.ChildBenefit

def base : Amounts := {}
def two : Children := { under6 := 1, sixTo17 := 1 }

-- A family earning $30,000 with a four-year-old and an eight-year-old: the full $6,400 + $5,400, $983.33 a month.
example : monthly base two 3000000 = 98333 := by decide

-- At $50,000, Q is 13.5% of $20,000 = $2,700: $9,100 a year, $758.33 a month.
example : q base two 5000000 = 270000 ∧ monthly base two 5000000 = 75833 := by decide

-- At $100,000, Q is $4,725 plus 5.7% of $35,000 = $6,720: $5,080 a year, $423.33 a month.
example : q base two 10000000 = 672000 ∧ monthly base two 10000000 = 42333 := by decide

-- If the eight-year-old qualifies for the disability tax credit, the $2,730 supplement is cut by 3.2% of $35,000, to
-- $1,610: $6,690 a year, $557.50 a month.
example : m base { two with disabled := 1 } 10000000 = 161000 := by decide
example : monthly base { two with disabled := 1 } 10000000 = 55750 := by decide

-- Shared custody of both children: half, $491.66 a month at $30,000.
example : sharedMonthly base two {} 3000000 = 49166 := by decide
-- Shared custody of the eight-year-old only: half of the two-child amount plus half of the one-child amount.
example : sharedMonthly base two { under6 := 1 } 3000000 = (98333 + 53333) / 2 := by decide

-- A high income ends the benefit: one child at $300,000.
example : monthly base { sixTo17 := 1 } 30000000 = 0 := by decide

-- With indexed amounts of $7,997 (under six), $6,748, thresholds of $37,487 and $81,222 and fixed amounts of $3,061,
-- $5,904, $8,310 and $10,059: one child under six at $60,000 loses 7% of $22,513, $1,575.91, leaving $535.09 a month.
def indexed : Amounts :=
  { under6 := 799700, sixTo17 := 674800, firstThreshold := 3748700, secondThreshold := 8122200,
    fixed1 := 306100, fixed2 := 590400, fixed3 := 831000, fixed4 := 1005900, disability := 341100 }
example : q indexed { under6 := 1 } 6000000 = 157591 ∧ monthly indexed { under6 := 1 } 6000000 = 53509 := by decide

#guard (explain base two 3000000).conclusion

end Canteen.Tests.ChildBenefit
