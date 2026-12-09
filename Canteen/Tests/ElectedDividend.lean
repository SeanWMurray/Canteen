import Canteen.ITA.Reg5900.ElectedDividend

/-!
# Tests: the surplus a 93(1) elected dividend comes from, Regulation 5902(1), (2)(b), (5), (6)

Constructed examples.
-/

namespace Canteen.Tests.ElectedDividend

open Canteen Canteen.ITA Canteen.ITA.ElectedDividend

-- Canco sells all its shares of an affiliate at a $5,000,000 gain and elects $3,000,000 under 93(1). The affiliate has
-- $2,000,000 of exempt surplus and $1,500,000 of taxable surplus with $300,000 of underlying foreign tax: its net
-- surplus, $3,500,000, would all go to the shares sold.
def sale : Facts := { accounts := { exempt := 2000000_00, taxable := 1500000_00, taxableUft := 300000_00 },
                      netSurplus := 3500000_00, entitlement := 3500000_00, elected := 3000000_00 }
example : sale.whole = 3000000_00 := by decide
-- Exempt surplus first, then $1,000,000 of taxable surplus.
example : sale.electedParts = ⟨2000000_00, 0, 1000000_00, 0⟩ := by decide
-- The accounts fall by the same amounts, and the underlying foreign tax by the $200,000 applicable.
example : sale.after.exempt = 0 ∧ sale.after.taxable = 500000_00 ∧ sale.after.taxableUft = 100000_00 := by decide

-- Selling a quarter of the shares, with a $875,000 election: the whole dividend is grossed up to $3,500,000, and the
-- elected quarter takes $500,000 of exempt and $375,000 of taxable surplus. With a 25% surplus entitlement percentage
-- the factor is 400%, so the accounts are reduced by the whole of what the whole dividend would have taken.
def quarter : Facts := { sale with entitlement := 875000_00, elected := 875000_00, particularSep := 250000 }
example : quarter.whole = 3500000_00 := by decide
example : quarter.electedParts = ⟨500000_00, 0, 375000_00, 0⟩ := by decide
example : quarter.factor = 4000000 := by decide
example : quarter.after.exempt = 0 ∧ quarter.after.taxable = 0 := by decide

-- A disposition by an affiliate in which Canco has 60%, of shares of an affiliate in which it also has 60%: factor
-- 100%.
example : ({ sale with receivedByCorporation := false, receiverSep := 600000, particularSep := 600000 } : Facts).factor
    = 1000000 := by decide

-- (5): due June 30, 2027; an old return due in 1985 gets until December 31, 1989.
example : deadline ⟨2027, 6, 30⟩ = ⟨2027, 6, 30⟩ ∧ deadline ⟨1985, 6, 30⟩ = ⟨1989, 12, 31⟩ := by decide
-- (6): a 93(1.11) deemed election: the lesser of the $5,000,000 gain and the $3,500,000 entitlement.
example : deemedAmount 5000000_00 3500000_00 = 3500000_00 := by decide

example : (explain sale).conclusion = true := by decide

end Canteen.Tests.ElectedDividend
