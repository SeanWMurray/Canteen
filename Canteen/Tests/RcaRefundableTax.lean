import Canteen.ITA.S207_5.RcaRefundableTax

/-!
# Tests: the refundable tax on retirement compensation arrangements (207.5, 207.6, 207.7)

Constructed examples.
-/

namespace Canteen.Tests.RcaRefundableTax

open Canteen Canteen.ITA Canteen.ITA.RcaRefundableTax

-- An employer contributes $200,000 to an RCA trust in its first year, which earns $10,000: the refundable tax is
-- $105,000, all payable.
def year1 : Totals := { contributions := 20000000, income := 1000000, losses := 0, distributions := 0 }
example : refundableTax year1 = 10500000 := by decide
example : tax 0 (refundableTax year1) = 10500000 := by decide

-- In year two it pays the retired executive $60,000 and earns $8,000: refundable tax $79,000 ($100,000 + $9,000 −
-- $30,000), so $26,000 is refunded.
def year2 : Totals := { contributions := 20000000, income := 1800000, losses := 0, distributions := 6000000 }
example : refundableTax year2 = 7900000 := by decide
example : refund 10500000 (refundableTax year2) true = 2600000 := by decide

-- Filed four years late: no refund.
example : refund 10500000 (refundableTax year2) false = 0 := by decide

-- A custodian holding $20,000 cash, a bond with $50,000 principal worth $48,000 and $30,000 of listed shares elects:
-- $100,000.
example : electedRefundableTax 2000000 [(5000000, 4800000)] 3000000 = 10000000 := by decide

example : (explain 0 year1).conclusion = true := by decide
