import Canteen.ITA.S128.CorporateBankruptcy

/-!
# Tests: a bankrupt corporation (128(1))

Constructed examples.
-/

namespace Canteen.Tests.CorporateBankruptcy

open Canteen Canteen.ITA Canteen.ITA.CorporateBankruptcy

-- (d): a December year end; the corporation makes an assignment in bankruptcy on June 15, 2026. Its year ends on
-- June 14 and a new one begins on June 15.
def y : Years := { bankrupt := ⟨2026, 6, 15⟩, yearStart := ⟨2026, 1, 1⟩, yearEnd := ⟨2026, 12, 31⟩ }
#guard y.cutShort && y.endOfCurrent == ⟨2026, 6, 14⟩ && y.nextStart == ⟨2026, 6, 15⟩
-- A bankruptcy on March 1 does not cut short a year that ended on February 28.
def feb : Years := { bankrupt := ⟨2026, 3, 1⟩, yearStart := ⟨2025, 3, 1⟩, yearEnd := ⟨2026, 2, 28⟩ }
#guard !feb.cutShort && feb.endOfCurrent == ⟨2026, 2, 28⟩
-- A bankruptcy on January 1, 2028 ends the year on December 31, 2027.
#guard ({ bankrupt := ⟨2028, 1, 1⟩, yearStart := ⟨2027, 7, 1⟩, yearEnd := ⟨2028, 6, 30⟩ } : Years).endOfCurrent ==
    ⟨2027, 12, 31⟩

-- (e): $80,000 of tax unpaid; the trustee holds $50,000 of the bankrupt's property. The corporation owes $80,000, the
-- trustee $50,000; after $30,000 is paid, $50,000 each.
def l : Liability := { unpaid := 8000000, trusteeHolds := 5000000 }
example : l.corporation = 8000000 ∧ l.trustee = 5000000 := by decide
example : { l with paid := 3000000 }.corporation = 5000000 ∧ { l with paid := 3000000 }.trustee = 5000000 := by decide
-- With $70,000 paid, both owe $10,000.
example : { l with paid := 7000000 }.trustee = 1000000 := by decide

-- (f): not associated in a year ending while it is a bankrupt; associated as usual otherwise.
example : canBeAssociated true = false ∧ canBeAssociated false = true := by decide

-- (g): losses of $200,000 (2022) and $150,000 (2024); an absolute discharge granted in its 2027 year. Nothing is
-- deductible in 2027 or 2028; in 2026, before the discharge, both are.
def d : Discharge := { absoluteIn := some 2027, losses := [⟨2022, 20000000⟩, ⟨2024, 15000000⟩] }
example : d.available 2027 = 0 ∧ d.available 2028 = 0 := by decide
example : d.available 2026 = 35000000 := by decide
-- A loss of the discharge year itself survives.
example : ({ d with losses := [⟨2027, 4000000⟩] } : Discharge).available 2028 = 4000000 := by decide
-- No discharge (a conditional discharge, or none yet): the losses remain.
example : ({ d with absoluteIn := none } : Discharge).available 2028 = 35000000 := by decide

-- (c): the trustee runs the business and earns $60,000: it is the corporation's income, not the trustee's.
example : ({ fromTrustee := 6000000, other := 500000 } : Income).corporation = 6500000 := by decide
example : estateIsTrust = false := by decide

#guard (explain y d 2027).conclusion

end Canteen.Tests.CorporateBankruptcy
