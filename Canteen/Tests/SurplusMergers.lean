import Canteen.ITA.Reg5900.SurplusMergers

/-!
# Tests: surplus on foreign mergers and Canadian amalgamations, and cost base added when an exempt deficit is pushed
# down, Regulation 5905(3), (5.1), (7.5) to (7.7)

Constructed examples.
-/

namespace Canteen.Tests.SurplusMergers

open Canteen Canteen.ITA Canteen.ITA.SurplusMergers
open Canteen.ITA.SurplusAccounts (Accounts)

-- 5905(3): two wholly owned affiliates merge abroad. One has $800,000 of exempt surplus and $100,000 of taxable
-- surplus with $20,000 of underlying foreign tax; the other a $300,000 exempt deficit and $50,000 of taxable surplus
-- with $10,000. The merged affiliate opens with $500,000 exempt, $150,000 taxable and $30,000 of tax.
def p1 : Part := ⟨{ exempt := 800000_00, taxable := 100000_00, taxableUft := 20000_00 }, 1000000, 1000000⟩
def p2 : Part := ⟨{ exempt := -300000_00, taxable := 50000_00, taxableUft := 10000_00 }, 1000000, 1000000⟩
example : (opening [p1, p2]).exempt = 500000_00 ∧ (opening [p1, p2]).taxable = 150000_00 ∧
    (opening [p1, p2]).taxableUft = 30000_00 := by decide
-- If the deficit were $900,000, the merged affiliate would open with a $100,000 exempt deficit.
example : (opening [p1, { p2 with accounts := { exempt := -900000_00 } }]).exempt = -100000_00 := by decide

-- (3)(b): Canco held 100% of the first and 50% of the second; it holds 75% of the merged affiliate. The first
-- predecessor's $800,000 counts as 800,000 × 100 / 75 and the second's deficit as 300,000 × 50 / 75.
def q1 : Part := { p1 with sepAfter := 750000 }
def q2 : Part := ⟨{ exempt := -300000_00 }, 500000, 750000⟩
example : (opening [q1, q2]).exempt = 106666666 - 20000000 := by decide

-- 5905(5.1): two Canadian corporations amalgamate; each held half of an affiliate with $400,000 of exempt surplus in
-- respect of each (its whole surplus, at 50% each). The new corporation holds 100%: 200,000 × 50 / 100 twice.
def half : Part := ⟨{ exempt := 400000_00 }, 500000, 1000000⟩
example : (opening [half, half]).exempt = 400000_00 := by decide

-- (7.6): a $300,000 (7.2)(a) reduction. Holdco's share of Midco (holding Opco) carries a 50% percentage in Opco; a
-- subordinate's share of Opco carries 20%.
def push : Facts := { pushDownApplies := true, reduction := 300000_00,
                      directShares := [{ holder := "Holdco", sepIfOnly := 500000 }],
                      subordinateShares := [{ holder := "Sub", sepIfOnly := 200000 }] }
example : push.directAdditions = [150000_00] ∧ push.subordinateAdditions = [60000_00] := by decide
-- Where 5908(11)(c) governs, nothing is added here.
example : ({ push with overridden := true } : Facts).directAdditions = [0] := by decide

-- (7.7): a 92(1.1)(a) adjustment of $150,000 is the prescribed amount; under (b), the 5908(12) amount.
example : prescribedAmount .a 150000_00 90000_00 = 150000_00 := by decide
example : prescribedAmount .b 150000_00 90000_00 = 90000_00 := by decide

example : (explain [p1, p2]).conclusion = true := by decide

end Canteen.Tests.SurplusMergers
