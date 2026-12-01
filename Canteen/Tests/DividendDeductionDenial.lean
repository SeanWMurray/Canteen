import Canteen.ITA.S112.DividendDeductionDenial

/-!
# Tests: the dividend deduction from non-residents (112(2)) and its denials (112(2.1) to (2.9))

Constructed examples, each a $100,000 taxable dividend received by a corporation.
-/

namespace Canteen.Tests.DividendDeductionDenial

open Canteen Canteen.ITA Canteen.ITA.DividendDeductionDenial

def plain : Facts := { amount := 10000000 }

-- 112(1): all of it.
example : deduction plain = 10000000 := by decide
-- 112(2): from a non-resident with a Canadian branch earning 60% of its taxable income in Canada: $60,000.
example : deduction { plain with nonResident := some { earnedInCanada := 6000000, ifResident := 10000000 } } = 6000000 := by decide
-- A foreign affiliate (not 112(2)): nothing.
example : deduction { plain with nonResident := some { qualifies := false, earnedInCanada := 6000000, ifResident := 10000000 } } = 0 := by decide

-- (2.1): a bank's term preferred share bought in its business: denied.
example : deduction { plain with institutionalTermPreferred := true } = 0 := by decide

-- (2.2): a share whose holder a bank has guaranteed against loss: denied.
def guaranteed : Facts := { plain with guarantee := some {} }
example : deduction guaranteed = 0 := by decide
-- (2.21)(a) a distress preferred share; (c) a listed share guaranteed by its issuer's group with the holder's group at 8%;
-- (d) an intra-group guarantee: allowed.
example : deduction { plain with guarantee := some { distress := true } } = 10000000 ∧
    deduction { plain with guarantee := some { listedIssuerGuaranteed := true, groupShareBp := 800 } } = 10000000 ∧
    deduction { plain with guarantee := some { intraGroup := true } } = 10000000 := by decide
-- (2.21)(c) with the holder's group at 15%: denied.
example : deduction { plain with guarantee := some { listedIssuerGuaranteed := true, groupShareBp := 1500 } } = 0 := by decide
-- A guarantor that is not a financial institution: allowed.
example : deduction { plain with guarantee := some { byFinancialInstitution := false } } = 10000000 := by decide

-- (2.3): shares borrowed over the dividend date with the lender bearing the risk (judged a dividend rental arrangement).
def rented : Facts := { plain with dividendRental := .judged "J-DRA" true }
example : deduction rented = 0 ∧ (explain rented).reliesOn = ["J-DRA"] := by decide

-- (2.4)(b)(i), (2.5): preferred shares paid for with the investor's promissory note, the interest taxable to the issuer,
-- in a series reducing tax on investment income: denied.
def collateralized : Facts := { plain with collateral := some { investorObligation := true } }
example : deduction collateralized = 0 := by decide
-- The note is from a corporation related to the issuer: allowed.
example : deduction { plain with collateral := some { investorObligation := true, fromRelated := true } } = 10000000 := by decide
-- (2.5) not met (judged): allowed.
example : deduction { plain with collateral := some { investorObligation := true, taxReduction := .judged "J-112-2.5" false } } = 10000000 := by decide
-- An exempt share (issued before November 28, 1986, unchanged): allowed.
example : deduction { plain with collateral := some { securedUndertaking := true, exempt := true } } = 10000000 := by decide

end Canteen.Tests.DividendDeductionDenial
