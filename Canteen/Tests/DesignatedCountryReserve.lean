import Canteen.ITA.S20.DesignatedCountryReserve

/-!
# Tests: a bank's prescribed reserve for designated-country exposures, ITR 8000 to 8006

Constructed examples.
-/

namespace Canteen.Tests.DesignatedCountryReserve

open Canteen Canteen.ITA Canteen.ITA.DesignatedCountryReserve

-- A $10 million sovereign loan made at par, reported in the total exposure, $1 million specifically reserved.
def sovereign : Loan :=
  ⟨.loan, 1000000000, none, 1000000000, 1000000000, none, 100000000, 0, 0, true, false, false, false, false⟩
-- A $10 million loan bought after August 1990 for $4 million, reported as an exposure.
def bought : Loan :=
  ⟨.loan, 1000000000, none, 400000000, 400000000, none, 0, 0, 0, false, true, true, false, false⟩

/-! ## The formula -/

-- 45% of $10 million less the $1 million reserve: $3.5 million.
example : formula [sovereign] = 350000000 := by decide
-- 45% × ($4M + $6M) − $6M: −$1.5 million.
example : bought.discount = 600000000 ∧ formula [bought] = -150000000 := by decide
-- Together: 45% × $20M − ($6M + $1M) = $2 million.
example : formula [sovereign, bought] = 200000000 := by decide
-- $2 million written off and $500,000 recovered: C grows by $1.5 million.
example : formula [{ sovereign with writeOffs := 200000000, recoveries := 50000000 }] = 200000000 := by decide
-- Recoveries above write-offs do not reduce C.
example : formula [{ sovereign with writeOffs := 10000000, recoveries := 50000000 }] = 350000000 := by decide

/-! ## 8000(a) -/

def bank : Bank := ⟨true, 300000000, false, [sovereign, bought], []⟩
-- The formula gives $2 million, the annual report $3 million: $2 million.
example : bank.exposureAmount = 200000000 ∧ bank.prescribedReserve = 200000000 := by decide
-- Reported provisions of $1.5 million cap it.
example : { bank with reportedProvisions := 150000000 }.prescribedReserve = 150000000 := by decide
example : bank.forLendingReserves = some 200000000 := by decide
-- Not a bank: nil.
example : { bank with isBank := false }.prescribedReserve = 0 := by decide
-- A loan neither in the total exposure nor reported: out.
def domestic : Loan := { bought with afterAugust1990 := false }
example : ({ bank with loans := [sovereign, domestic] } : Bank).prescribedReserve = 300000000 := by decide

/-! ## 8000(a.1): the Mexican bonds -/

-- A $5 million Collateralized Par Bond bought for $3.5 million: 45% × $5M − $1.5M = $750,000, added uncapped.
def brady : Loan :=
  ⟨.loan, 500000000, none, 350000000, 350000000, none, 0, 0, 0, false, true, true, true, false⟩
def withBrady : Bank := { bank with loans := [sovereign, bought, brady] }
example : withBrady.specifiedAmount = 75000000 ∧ withBrady.prescribedReserve = 275000000 := by decide
-- 8002(c): it was in inventory last year at $4 million: A uses that.
example : formula [{ brady with inventoryValue := some 400000000 }] = 97500000 := by decide

/-! ## 8002, 8003 -/

-- (a): a preferred share with $8 million of its issue price outstanding, bought for $6 million.
def pref : Loan := { bought with form := .share 800000000, costOnAcquisition := 600000000, amortizedCost := 600000000 }
example : pref.discount = 200000000 := by decide
-- (b): taken in exchange for a $12 million loan sold at a loss: its principal is $12 million.
example : ({ bought with exchangedFor := some 1200000000 } : Loan).discount = 800000000 := by decide
-- 8003: elected, and the sovereign loan was bought from a stranger in 1987: out.
example : ({ sovereign with preNovember1988ArmsLength := true } : Loan).exposure true = false := by decide
example : ({ sovereign with preNovember1988ArmsLength := true } : Loan).exposure false = true := by decide

/-! ## 8005 -/

-- A subsidiary buys at 40 cents a loan like the one the bank sold at a loss: deemed the bank's.
def subsidiaryLoan : RelatedLoan := ⟨{ bought with afterAugust1990 := false, reportedExposure := false }, true, true⟩
example : subsidiaryLoan.deepDiscount = true ∧ subsidiaryLoan.deemed = true := by decide
example : ({ bank with loans := [sovereign], related := [subsidiaryLoan] } : Bank).exposureAmount = 200000000 := by
  decide
-- At 60 cents: not deemed.
def sixty : RelatedLoan := { subsidiaryLoan with loan := { subsidiaryLoan.loan with costOnAcquisition := 600000000 } }
example : sixty.deemed = false := by decide

end Canteen.Tests.DesignatedCountryReserve
