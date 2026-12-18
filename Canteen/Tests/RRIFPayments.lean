import Canteen.ITA.S146_3.RRIFPayments

/-!
# Tests: RRIF payments, spousal attribution and the fund on death (146.3(5) to (6.3))

Constructed examples.
-/

namespace Canteen.Tests.RRIFPayments

open Canteen Canteen.ITA Canteen.ITA.RRIFPayments

-- Anita's spousal RRIF has a $6,000 minimum. Her husband Raj paid a $10,000 spousal RRSP premium last year. She takes
-- $20,000: $14,000 is over the minimum, so $10,000 (the premium) is Raj's income and $10,000 hers.
def anita : Payment := { amount := 2000000, minimum := 600000, spousalPremiums := 1000000 }
example : attributed anita = 1000000 ∧ annuitant anita = 1000000 := by decide

-- Taking just the minimum attributes nothing.
example : attributed { anita with amount := 600000 } = 0 := by decide

-- A second $5,000 later in the year, after $6,000 already taken: only the $5,000 is attributed.
example : attributed { anita with amount := 500000, earlierInYear := 600000 } = 500000 := by decide

-- Separated, or Raj non-resident: Anita includes it all.
example : annuitant { anita with separated := true } = 2000000 := by decide
example : annuitant { anita with excepted := true } = 2000000 := by decide

-- Raj dies with $300,000 in his RRIF, designated to his adult daughter. The fund grows to $310,000 before it is paid
-- out, so only 300/310 of the designated benefit comes off his final return: $290,322.58, leaving $9,677.42.
def raj : Death := { fmvAtDeath := 30000000, designated := 30000000, paidOut := 31000000 }
example : designatedDeduction raj = 29032258 ∧ deathInclusion raj = 967742 := by decide

-- If instead the fund falls to $250,000 before all of it is paid to the estate, the $50,000 loss is deductible in the
-- final return.
example : postDeathLoss 30000000 0 0 25000000 = 5000000 := by decide

-- Had the fund not grown, all $300,000 would come off: nothing left in the final return.
example : deathInclusion { raj with paidOut := 30000000 } = 0 := by decide

#guard !(explain anita).conclusion

end Canteen.Tests.RRIFPayments
