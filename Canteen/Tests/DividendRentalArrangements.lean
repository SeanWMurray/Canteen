import Canteen.ITA.S112.DividendRentalArrangements

/-!
# Tests: dividend rental arrangements, DRA shares, synthetic equity arrangements and specified hedging transactions,
# 248(1), 260(6.2)

Constructed examples.
-/

namespace Canteen.Tests.DividendRentalArrangements

open Canteen Canteen.ITA Canteen.ITA.DividendRentalArrangements

def owned : Share := { owned := true, deductionEntitled := true }

-- A bank holds Canadian shares and enters into a total return swap with a counterparty for all their return: a
-- synthetic equity arrangement on a DRA share, so a dividend rental arrangement.
def swap : Arrangement := {}
def bank : Facts := { share := owned, arrangements := [swap] }
example : bank.synthetic = true ∧ bank.rental = true := by decide
-- The same swap entered into by an affiliate that did not know, and ought not to have known: none.
example : ({ bank with arrangements := [{ party := .connected }] } : Facts).rental = false := by decide
-- A short position entered into only to offset its own synthetic long position on the share: excluded.
example : ({ bank with arrangements := [{ offsetsLong := true }] } : Facts).rental = false := by decide
-- A purchase agreement under which the counterparty takes control of the issuer: excluded.
example : ({ bank with arrangements := [{ controlAcquisition := true }] } : Facts).rental = false := by decide

-- A dealer's own hedge of shares it holds, on which 260(6)(a) would give a deduction: a specified hedging transaction.
def hedge : Arrangement := { byDealer := true, dealerDeduction := true }
example : ({ share := owned, arrangements := [hedge] } : Facts).hedged = true := by decide
-- A swap that only halves the risk: neither.
def halfHedge : Arrangement := { eliminatesRisk := false, eliminatesRiskAlone := false }
example : ({ share := owned, arrangements := [halfHedge] } : Facts).rental = false := by decide

-- A plain holding, no arrangement, but bought mainly for a dividend whose risk a seller keeps: (a).
example : ({ share := owned, mainlyForDividend := true, otherBearsRisk := true } : Facts).rental = true := by decide
-- On a prescribed share, (a) does not apply.
def bought : Facts := { share := owned, mainlyForDividend := true, otherBearsRisk := true }
example : ({ bought with excludedDividend := true } : Facts).rental = false := by decide
-- A share the person does not own and on which it gets no dividend or deduction: not a DRA share.
example : ({ share := {}, arrangements := [swap] } : Facts).rental = false := by decide

-- 260(6.2): $900,000 of compensation owed, $1,000,000 of identified dividends: $900,000; $300,000 deducted under
-- 260(6.1) leaves $600,000.
example : dealerDeduction 900000_00 0 1000000_00 = 900000_00 := by decide
example : dealerDeduction 900000_00 300000_00 1000000_00 = 600000_00 := by decide

-- Lent shares worth $1,000,000 against cash collateral of at least $960,000, the borrower keeping the interest: fully
-- collateralized; $940,000 is not.
example : fullyCollateralized 960000_00 1000000_00 true = true := by decide
example : fullyCollateralized 940000_00 1000000_00 true = false := by decide

example : (explain bank).conclusion = true := by decide

end Canteen.Tests.DividendRentalArrangements
