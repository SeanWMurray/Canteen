import Canteen.ITA.S80.SettlementRules

/-!
# Tests: when a debt is settled, and whose debt it is (80(2)(a), (k), (l), (n) to (p))

Constructed examples.
-/

namespace Canteen.Tests.SettlementRules

open Canteen Canteen.ITA Canteen.ITA.SettlementRules

-- (a): Opco's lender forgives the loan: settled. Left to the lender's heir by will: not settled.
example : Ending.extinguished.settled = true ∧ Ending.bequest.settled = false := by decide
example : Ending.convertedToExcludedShare.settled = false ∧ Ending.outstanding.settled = false := by decide

-- (k): a US$1,000,000 loan issued when US$1 cost C$1.25, settled for US$600,000 when it cost C$1.40: the forgiven amount
-- is US$400,000 at the issue rate, C$500,000 (not C$560,000).
def usd : ForeignObligation := { principal := 100000000, paid := 60000000, issueRate := 12500, settlementRate := 14000 }
example : usd.forgiven = 50000000 := by decide
example : usd.atSettlementRate = 56000000 := by decide
-- Paid in full: nothing forgiven, whatever the rates.
example : ({ usd with paid := 100000000 } : ForeignObligation).forgiven = 0 := by decide

-- (l): the parent pays $300,000 of Opco's bank loan under its guarantee, and Opco must repay it: Opco's debt to the parent
-- is a commercial obligation issued when the bank loan was, in the same circumstances.
def bankLoan : Obligation := { issuedOn := 700, circumstances := "a term loan for equipment", principal := 50000000 }
example : reimbursement bankLoan 30000000 true = some { bankLoan with principal := 30000000 } := by decide
-- No legal obligation to repay (the guarantor gave up its claim): no new obligation.
example : reimbursement bankLoan 30000000 false = none := by decide

-- (n): a corporate partner's loan, treated under its terms as the partnership's debt, is forgiven: the partnership issued it.
def partnerLoan : Facts := { ending := .extinguished, member := true, partnershipDebt := true }
example : issuer partnerLoan = .partnership := by decide
-- (o): one of three co-borrowers is released, the others not: its one-third share, $200,000 of $600,000, is its own debt,
-- settled now; the $400,000 left is never settled for it later.
def released : Facts := { partnerLoan with releasedAlone := true }
example : issuer released = .debtor := by decide
example : settledNow released 60000000 20000000 = 20000000 ∧ leftForOthers released 60000000 20000000 = 40000000 := by decide
-- Released with all the others: the whole obligation is settled.
example : settledNow partnerLoan 60000000 20000000 = 60000000 := by decide

-- (p): the deceased's business loan, which the estate is liable for, is forgiven a year after death: the estate issued it.
def estateLoan : Facts := { ending := .extinguished, estateLiable := true }
example : issuer estateLoan = .estate := by decide
example : (explain estateLoan).conclusion = true := by decide

end Canteen.Tests.SettlementRules
