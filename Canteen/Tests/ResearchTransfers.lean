import Canteen.ITA.S127.ResearchTransfers

/-!
# Tests: SR&ED expenditure limits across groups, transfers of qualified expenditures, 127(10.4) to (25)

Constructed examples.
-/

namespace Canteen.Tests.ResearchTransfers

open Canteen Canteen.ITA Canteen.ITA.ResearchTransfers

-- (10.3), (10.4): an agreed $2,000,000 within a $3,000,000 group limit; agreements totalling $3,500,000 fail, and the
-- Minister's $1,500,000 allocation applies; no agreement and no allocation: nil.
example : memberLimit (some 2000000_00) 3000000_00 3000000_00 none = 2000000_00 := by decide
example : memberLimit (some 2000000_00) 3500000_00 3000000_00 (some 1500000_00) = 1500000_00 := by decide
example : memberLimit none 0 3000000_00 none = 0 := by decide
example : ministerValid [1500000_00, 1500000_00] 3000000_00 = true ∧ ministerValid [1500000_00] 3000000_00 = false := by
  decide

-- (10.5)(b): a 146-day year: 40% of a $3,000,000 limit; a 360-day year: all of it.
example : prorated 3000000_00 146 = 1200000_00 ∧ prorated 3000000_00 360 = 3000000_00 := by decide
-- (10.5)(a): the second year ending in the calendar year keeps the first's $3,000,000.
example : sameCalendarYear 3000000_00 1000000_00 true = 3000000_00 := by decide

-- (10.64)(c), (e): revenue of $30,000,000, $20,000,000 over 182 days, and $40,000,000: averages $36,703,296.70.
example : annualized 20000000_00 182 = 40109890_10 := by decide
example : averageRevenue [(30000000_00, 365), (20000000_00, 182), (40000000_00, 365)] = 36703296_70 := by decide
-- Only two years: averaged over two.
example : averageRevenue [(30000000_00, 365), (40000000_00, 365)] = 35000000_00 := by decide
-- Four years: the last three.
example : averageRevenue [(90000000_00, 365), (30000000_00, 365), (30000000_00, 365), (30000000_00, 365)] = 30000000_00 :=
  by decide

-- (13): a $500,000 pool; $300,000 specified, $250,000 of contract payments for the non-arm's length work: $250,000.
def agreement : Agreement := { specified := 300000_00, contractPayments := 250000_00 }
example : agreement.transferred 500000_00 300000_00 = 250000_00 ∧ agreement.received 500000_00 300000_00 = 250000_00 :=
  by decide
-- Two agreements of $300,000 each against the $500,000 pool: each nil.
example : agreement.transferred 500000_00 600000_00 = 0 := by decide
-- (15): filed late: nil. (16): arranged: the transferor still deducts, the transferee adds nothing.
def late : Agreement := { agreement with timely := false }
def arranged : Agreement := { agreement with arranged := true }
example : late.transferred 500000_00 300000_00 = 0 := by decide
example : arranged.transferred 500000_00 300000_00 = 250000_00 ∧ arranged.received 500000_00 300000_00 = 0 := by decide

-- (14): $250,000 of identifications against a $300,000 salary expenditure: valid; current expenditures $800,000 less
-- $250,000.
example : identificationsValid 300000_00 [200000_00, 50000_00] = true ∧
    identificationsValid 300000_00 [200000_00, 150000_00] = false := by decide
example : transferorCurrent 800000_00 250000_00 = 550000_00 := by decide

-- (21): a $400,000 grant to a parent for work its subsidiary did, $100,000 already applied, the subsidiary's qualified
-- expenditures $250,000: $250,000 of assistance to the subsidiary; $350,000 of expenditures: $300,000.
example : deemedAssistance 250000_00 400000_00 100000_00 false = 250000_00 := by decide
example : deemedAssistance 350000_00 400000_00 100000_00 false = 300000_00 := by decide
example : deemedAssistance 350000_00 400000_00 100000_00 true = 0 := by decide

-- (24), (25)
example : qualifiedExpenditure true true true = false ∧ qualifiedExpenditure true true false = true := by decide
example : contractPayment false true true = true ∧ contractPayment false true false = false := by decide

example : (explain agreement 500000_00 300000_00).conclusion = true := by decide

end Canteen.Tests.ResearchTransfers
