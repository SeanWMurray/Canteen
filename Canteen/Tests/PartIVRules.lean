import Canteen.ITA.S186.PartIVRules

/-!
# Tests: 186(1.1), (3), (6)

Constructed examples.
-/

namespace Canteen.Tests.PartIVRules

open Canteen Canteen.ITA Canteen.ITA.PartIVRules

-- 186(3): a public company controlled by a family: a subject corporation; a widely held one: not; a private company: not
-- (it is caught as private).
example : subjectCorporation true false true = true ∧ subjectCorporation true false false = false := by decide
example : assessable true 60000_00 = 60000_00 ∧ assessable false 60000_00 = 0 := by decide

-- 186(1)(a): $60,000 of portfolio dividends: $23,000; also taxed under Part IV.1: $6,000 off.
example : ({ amount := 60000_00 } : Dividend).taxPayable = 23000_00 := by decide
example : ({ amount := 60000_00, partIV1 := true } : Dividend).taxPayable = 17000_00 := by decide
-- (b): a connected payer's $50,000 dividend carrying $19,000 of its refund: $19,000; with Part IV.1: $13,300.
example : ({ amount := 50000_00, connected := true, refundShare := 19000_00 } : Dividend).taxPayable = 19000_00 := by decide
example : ({ amount := 50000_00, connected := true, refundShare := 19000_00, partIV1 := true } : Dividend).taxPayable
    = 13300_00 := by decide
example : partIVTax [{ amount := 60000_00 }, { amount := 50000_00, connected := true, refundShare := 19000_00 }]
    = 42000_00 := by decide

-- 186(6): a 40% partner in a partnership receiving $100,000 of dividends on 10,000 shares: $40,000 and 4,000 shares.
example : memberDividends 100000_00 4000 = 40000_00 ∧ memberShares 10000 40000_00 100000_00 = 4000 := by decide

example : (explain [{ amount := 60000_00 }]).conclusion = true := by decide

end Canteen.Tests.PartIVRules
