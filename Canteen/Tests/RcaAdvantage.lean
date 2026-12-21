import Canteen.ITA.S207_5.RcaAdvantage

/-!
# Tests: retirement compensation arrangements, prohibited investment, advantage and strip taxes

Constructed examples.
-/

namespace Canteen.Tests.RcaAdvantage

open Canteen Canteen.ITA Canteen.ITA.RcaAdvantage

-- In 2025 an RCA trust buys $200,000 of shares of a company its specified beneficiary controls, not realizing they are
-- prohibited: a $100,000 tax. Sold in 2026, the tax is refunded.
def shares : Prohibited := { fmv := 20000000, taxYear := 2025, disposedIn := some 2026, knew := false }
example : prohibitedTax shares = 10000000 := by decide
example : refund shares = 10000000 := by decide

-- Sold only in 2027, no refund; unless the Minister allowed until 2027.
def late : Prohibited := { shares with disposedIn := some 2027 }
example : refund late = 0 := by decide
def lateOk : Prohibited := { late with extendedTo := some 2027 }
example : refund lateOk = 10000000 := by decide

-- The beneficiary knew: no refund.
def knowing : Prohibited := { shares with knew := true }
example : refund knowing = 0 := by decide

-- A $50,000 loan to the beneficiary's spouse and a $30,000 strip: $80,000 of tax.
example : (([Advantage.loan 5000000, .strip 3000000]).map advantageTax).sum = 8000000 := by decide

-- The beneficiary assented to the loan only: jointly liable for $50,000 of the $80,000.
example : jointLiability 8000000 5000000 = 5000000 := by decide

-- $80,000 paid from the trust, $30,000 waived: $50,000 is deemed distributed for the refundable tax.
example : deemedDistribution 8000000 0 3000000 = 5000000 := by decide

example : (explain [shares] []).conclusion = true := by decide
