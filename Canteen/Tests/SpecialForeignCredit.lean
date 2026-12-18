import Canteen.ITA.S127_54.SpecialForeignCredit

/-!
# Tests: the minimum tax special foreign tax credit (127.5, 127.54)

Constructed examples.
-/

namespace Canteen.Tests.SpecialForeignCredit

open Canteen Canteen.ITA Canteen.ITA.SpecialForeignCredit

-- Hugo realizes a $400,000 gain on US shares and pays $60,000 of US tax on it. His section 126 credit, computed on the
-- half-included gain, is $25,000. Foreign taxes are 2/3 of $60,000, $40,000; 20.5% of $400,000 is $82,000: the special
-- credit is $40,000.
def hugo : Facts := { foreignNonBusinessIncome := 40000000, nonBusinessIncomeTax := 6000000, section126 := 2500000 }
example : foreignTaxes hugo = 4000000 := by decide
example : credit hugo = 4000000 := by decide

-- His regular federal tax is $45,000 and his minimum amount $70,000: the minimum less the credit is $30,000, so the
-- regular $45,000 is payable.
example : taxPayable 4500000 7000000 hugo = 4500000 := by decide
-- With a minimum amount of $100,000 he pays $60,000.
example : taxPayable 4500000 10000000 hugo = 6000000 := by decide

-- With no foreign tax paid the special credit is the section 126 credit, here nil.
example : credit {} = 0 := by decide

-- A foreign branch earning $100,000 and paying $30,000 of business-income tax: 20.5%, $20,500, caps it.
example : credit { foreignBusinessIncome := 10000000, businessIncomeTax := 3000000 } = 2050000 := by decide

#guard (explain 4500000 10000000 hugo).conclusion
#guard !(explain 4500000 7000000 hugo).conclusion

end Canteen.Tests.SpecialForeignCredit
