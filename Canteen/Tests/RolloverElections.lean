import Canteen.ITA.S85.RolloverElections

/-!
# Tests: 85(6) to (9), 212.2

Constructed examples.
-/

namespace Canteen.Tests.RolloverElections

open Canteen Canteen.ITA Canteen.ITA.RolloverElections

-- 85(7), (8): a business worth $1,000,000 rolled in at $200,000, the election 10 months late: the lesser of $20,000
-- and $1,000: $1,000.
example : penalty 1000000_00 200000_00 10 = 1000_00 := by decide
-- 36 months late: $3,600.
example : penalty 1000000_00 200000_00 36 = 3600_00 := by decide
-- A small gap, $10,000, 10 months late: $250.
example : penalty 210000_00 200000_00 10 = 250_00 := by decide
-- 85(7.1): accepted 90 months late: capped at $8,000.
example : penalty 1000000_00 200000_00 90 = 8000_00 := by decide
example : (Status.late true).valid = true ∧ (Status.justAndEquitable false true).valid = false ∧ Status.tooLate.valid = false := by decide
-- 85(9): $3,600 assessed, $3,000 paid with the election: $600 owing.
example : balanceOwing 3600_00 3000_00 = 600_00 := by decide

-- 212.2: a non-resident sells demutualization shares worth $5,000,000 (paid-up capital $1,000,000) to a Canadian
-- dealer who expects the insurer to buy them back: a $4,000,000 dividend. Outside such a series: none.
def sale : Disposition := { demutualizationSeries := true, proceeds := 5000000_00, classValue := 5000000_00, classPuc := 1000000_00 }
example : sale.dividend = 4000000_00 := by decide
example : ({ sale with demutualizationSeries := false } : Disposition).dividend = 0 := by decide
-- Half the class sold for $2,500,000: $2,000,000.
example : ({ sale with proceeds := 2500000_00 } : Disposition).dividend = 2000000_00 := by decide

example : (explain 1000000_00 200000_00 10).conclusion = true := by decide

end Canteen.Tests.RolloverElections
