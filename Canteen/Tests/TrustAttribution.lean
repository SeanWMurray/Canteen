import Canteen.ITA.S74.TrustAttribution

/-!
# Tests: property lent or transferred to a trust (74.3)

A parent lends a portfolio to a family trust whose beneficiaries include the parent's spouse and a minor child. The
trust earns $10,000 from the portfolio. Constructed examples.
-/

namespace Canteen.Tests.TrustAttribution

open Canteen Canteen.ITA Canteen.ITA.TrustAttribution

def spouse : Beneficiary := { name := "the spouse", included := 600000, designated := 300000 }
def child : Beneficiary := { name := "the minor child", included := 300000, designated := 200000 }
def family : Facts := { trustIncome := 1000000, taxableGains := 500000, allowableLosses := 100000, beneficiaries := [spouse, child] }

-- (a): each designated person's 12(1)(m) amount is within their share of the $10,000: all of it is attributed.
example : income family spouse = 600000 ∧ income family child = 300000 := by decide
-- Only $6,000 earned from the portfolio (the rest from other property): shared $4,000 and $2,000.
def lean6 : Facts := { family with trustIncome := 600000 }
example : income lean6 spouse = 400000 ∧ income lean6 child = 200000 := by decide
-- The child is a designated person for only part of the year: left out of the spouse's denominator.
def partYear : Facts := { lean6 with beneficiaries := [spouse, { child with throughout := false }] }
example : income partYear spouse = 600000 ∧ income partYear { child with throughout := false } = 200000 := by decide
-- (b): $5,000 of taxable gains less $1,000 of allowable losses; the 104(21) designations, $3,000 and $2,000, are within it.
example : gain family spouse = 300000 ∧ gain family child = 200000 := by decide
-- Net gains of only $2,500: the spouse's $3,000 designation is cut to $2,500.
example : gain { family with taxableGains := 350000 } spouse = 250000 := by decide
-- Nothing included from the trust: nothing attributed.
example : income { family with beneficiaries := [{ spouse with included := 0 }] } { spouse with included := 0 } = 0 := by decide

end Canteen.Tests.TrustAttribution
