import Canteen.ITA.S104.TrustDesignations

/-!
# Tests: income kept in a trust, the preferred beneficiary election and trusts for minors (104(12) to (18))

Constructed examples.
-/

namespace Canteen.Tests.TrustDesignations

open Canteen Canteen.ITA Canteen.ITA.TrustDesignations

-- A family trust earns $50,000, all payable equally to two adult children. It has a $30,000 non-capital loss from
-- earlier years, so it deducts only $20,000 under 104(6) and designates the rest under 104(13.1): each child may have
-- $15,000 designated and includes $10,000. With the loss the trust's taxable income is nil, so the designations stand.
def year : Year := { inclusions := 5000000, deducted := 2000000 }
example : cap131 year 2500000 5000000 = 1500000 := by decide
example : designation year 1500000 (cap131 year 2500000 5000000) = 1500000 := by decide
example : beneficiaryInclusion 2500000 1500000 = 1000000 := by decide

-- With only a $10,000 loss, the trust would have $20,000 of taxable income: the designations are invalid (104(13.3)).
example : designation { year with taxableIncome := 2000000 } 1500000 1500000 = 0 := by decide

-- Under (13.2), $8,000 of gains is designated to one child and $2,000 to the other, and the trust fixes C at $5,000:
-- the first child's 104(21) gains are reduced by up to $4,000.
example : cap132 { year with gainsPool := 500000 } 800000 1000000 = 400000 := by decide

-- Preferred beneficiary: the settlor's adult son, who qualifies for the disability tax credit, elects with the trust to
-- include $30,000 of the trust's $40,000 accumulating income. The trust deducts $30,000 under 104(12).
def son : Beneficiary := { disabledOrInfirm := true, family := true }
example : son.preferred = true := by decide
example : elected .other son 4000000 3000000 = 3000000 := by decide
example : deduction104_12 [3000000] 4000000 = 3000000 := by decide

-- If he had moved abroad, or were a nephew, he could not elect.
example : elected .other { son with residentAtYearEnd := false } 4000000 3000000 = 0 := by decide
example : elected .other { son with family := false } 4000000 3000000 = 0 := by decide

-- In a spousal trust while the settlor's widow is alive, only she can elect; the son cannot.
example : elected .lifeInterestAlive son 4000000 3000000 = 0 := by decide
example : elected .lifeInterestAlive { son with lifeBeneficiary := true } 4000000 3000000 = 3000000 := by decide

-- Accumulating income: $60,000 of income of which $20,000 could have been deducted under 104(6).
example : accumulatingIncome 6000000 2000000 = 4000000 := by decide

-- A trust holds $10,000 of income for a 15-year-old grandchild, vested under the trust's terms and payable at 25: it is
-- deemed payable to her. Vested by the trustees' discretion, or payable only at 45, it is not.
def grandchild : Minor := { under21 := true, vestedNonDiscretionary := true, unconditional := true }
example : deemedPayable grandchild 1000000 = 1000000 := by decide
example : deemedPayable { grandchild with vestedNonDiscretionary := false } 1000000 = 0 := by decide
example : deemedPayable { grandchild with unconditional := false } 1000000 = 0 := by decide

#guard (explain .other son 4000000 3000000).conclusion

end Canteen.Tests.TrustDesignations
