import Canteen.ITA.S104.TrustForeignIncome

/-!
# Tests: flowing a trust's foreign income and tax to beneficiaries (104(22) to (22.4))

Constructed examples.
-/

namespace Canteen.Tests.TrustForeignIncome

open Canteen Canteen.ITA Canteen.ITA.TrustForeignIncome

-- The Lee family trust earns $10,000 of US dividends with $1,500 of US withholding tax, pays all of it to Amy ($6,000) and
-- Ben ($4,000), and designates accordingly. Amy is deemed to have paid $900 of US tax and Ben $600; the trust keeps no
-- US income or tax.
def us : Source := { income := 1000000, tax := 150000 }
def amy : Designation := { beneficiary := "Amy", amount := 600000 }
def ben : Designation := { beneficiary := "Ben", amount := 400000 }
example : flowedIncome us [amy, ben] amy = 600000 := by decide
example : flowedTax us [amy, ben] amy = 90000 := by decide
example : flowedTax us [amy, ben] ben = 60000 := by decide
example : trustIncome us [amy, ben] = 0 := by decide
example : trustTax us [amy, ben] = 0 := by decide

-- If only $4,000 goes to Ben and the rest stays in the trust, the trust keeps $6,000 of income and $900 of tax.
example : trustIncome us [ben] = 600000 := by decide
example : trustTax us [ben] = 90000 := by decide

-- Designating $12,000 in all is over the income: nothing flows.
example : flowedIncome us [{ amy with amount := 800000 }, ben] ben = 0 := by decide
-- A trust not resident in Canada cannot designate.
example : flowedTax { us with resident := false } [amy, ben] amy = 0 := by decide
-- An amount not included in the beneficiary's income cannot be designated to them.
def amyOut : Designation := { amy with included := false }
example : flowedIncome us [amyOut, ben] amyOut = 0 := by decide

#guard (explain us [amy, ben]).conclusion

end Canteen.Tests.TrustForeignIncome
