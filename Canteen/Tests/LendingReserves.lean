import Canteen.ITA.S20.LendingReserves

/-!
# Tests: lenders' reserves and bad debts

Constructed examples.
-/

namespace Canteen.Tests.LendingReserves

open Canteen Canteen.ITA Canteen.ITA.LendingReserves

def bank : Lender := { financialInstitution := true, lendingBusiness := true }

-- (30): a $1,000,000 impaired loan at a 5% effective rate, impaired 73 days: 0.1 × 1,000,000 × 5% × 73/365 = $1,000.
def loan1 : Loan :=
  { amortizedCost := 1000000_00, impaired := true, reasonableReserve := 300000_00, carryingAmount := 1000000_00,
    effectiveRateBp := 500, daysImpaired := 73 }
example : loan1.adjustment = 1000_00 := by decide

-- (l)(ii)(D): a $400,000 GAAP allowance, $9,000 of earlier adjustments: 0.9M − N = 360,000 − 10,000 = $350,000; the
-- $300,000 reasonable reserve is lower, at 100%.
def year1 : Year := { lender := bank, loans := [loan1], gaapAllowance := 400000_00, priorAdjustments := 9000_00 }
example : year1.capII = 350000_00 ∧ year1.reserve = 300000_00 := by decide
-- A $360,000 reasonable reserve: capped at $350,000.
example : { year1 with loans := [{ loan1 with reasonableReserve := 360000_00 }] }.reserve = 350000_00 := by decide

-- (C), (2.4): a $200,000 prescribed reserve amount of which 50% is claimed: $100,000, and (D) at 50%: $150,000.
example : { year1 with prescribedReserve := some 200000_00, claimedPct := 50 }.reserve = 250000_00 := by decide

-- A mark-to-market loan or a loan not made in the ordinary course of a lender's business is not counted.
example : { year1 with loans := [{ loan1 with markToMarket := true }] }.reserve = 0 := by decide
def lender : Lender := { financialInstitution := false, lendingBusiness := true }
example : { year1 with lender := lender, loans := [{ loan1 with ordinaryCourse := false }] }.reserve = 0 := by decide
-- (27): the same loan bought at fair market value from a related lender that made it in the ordinary course: counted.
def bought : Year := { year1 with lender := lender, loans := [{ loan1 with ordinaryCourse := false, fromRelatedLender := true }] }
example : bought.reserve = 300000_00 := by decide
-- A manufacturer: no lenders' reserve.
example : { year1 with lender := { financialInstitution := false, lendingBusiness := false } }.reserve = 0 := by decide

-- (p)(ii): $250,000 of the loan established uncollectible.
example : { year1 with loans := [{ loan1 with uncollectible := 250000_00 }] }.uncollectible = 250000_00 := by decide

-- (l.1): a $500,000 reasonable reserve for letters of credit and a $500,000 GAAP reserve: 90%, $450,000; claiming
-- $100,000: $100,000.
example : creditRisk true 500000_00 500000_00 none = 450000_00 ∧ creditRisk true 500000_00 500000_00 (some 100000_00) = 100000_00 := by
  decide
-- 12(1)(d.1): it comes back in next year.
example : reversal 450000_00 = 450000_00 := by decide

example : (explain year1).conclusion = true := by decide

end Canteen.Tests.LendingReserves
