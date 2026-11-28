import Canteen.ITA.S83.CapitalDividendRules

/-!
# Tests: capital dividends on shares bought for them, and late elections (83(2.1) to (4))

Constructed examples.
-/

namespace Canteen.Tests.CapitalDividendRules

open Canteen Canteen.ITA Canteen.ITA.CapitalDividendRules

-- (2.1): an arm's length buyer acquires shares of Cashco to be paid its capital dividend account: taxable.
def bought : Facts := { mainPurpose := .judged "J-83" true }
example : taxable bought = true := by decide
#guard (explain bought).reliesOn == ["J-83"]
-- No such purpose: a capital dividend.
example : taxable { bought with mainPurpose := .fact false } = false := by decide
-- (2.2): to an individual, where the account is substantially all from Cashco's own gains: excepted.
example : taxable { bought with recipient := .individual, substantiallyAllClean := .judged "J-SUB" true } = false := by decide
-- (2.4): to a related corporation, the account substantially all from a purchased corporation's pre-relationship
-- account: caught.
example : taxable { bought with recipient := .relatedCorporation, substantiallyAllClean := .judged "J-SUB" false } = true := by decide
-- (2.3): distributing life insurance proceeds: excepted.
example : taxable { bought with lifeInsuranceDistribution := .fact true } = false := by decide

-- 83(3), (4): a $100,000 dividend payable 2024-03-15, elected on 2025-01-10: 10 months or parts. 1% a year is
-- $833.33; $500 a year is $416.66: the penalty is $416.66.
def late : LateElection := { payable := ⟨2024, 3, 15⟩, madeOn := ⟨2025, 1, 10⟩, dividend := 10000000 }
example : monthsOrParts late.payable late.madeOn = 10 ∧ late.penalty = 41666 ∧ late.valid = true := by decide +kernel
-- A $10,000 dividend, three months exactly: 1% a year, $25.
example : ({ late with madeOn := ⟨2024, 6, 15⟩, dividend := 1000000 } : LateElection).penalty = 2500 := by decide +kernel
-- Without the directors' authorization first: not valid.
example : ({ late with authorized := false } : LateElection).valid = false := by decide

end Canteen.Tests.CapitalDividendRules
