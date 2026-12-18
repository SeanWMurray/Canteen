import Canteen.ITA.S74.AttributionLimits

/-!
# Tests: reaching and limiting attribution (74.5(6) to (13))

Constructed examples.
-/

namespace Canteen.Tests.AttributionLimits

open Canteen Canteen.ITA Canteen.ITA.AttributionLimits

-- Raj gives $100,000 to his brother, who lends it to Raj's wife: deemed Raj's loan to his wife (74.5(6)).
example : mayAttribute { recipient := .designated, route := .thirdParty } = true := by decide
-- The same money ending up with Raj's adult friend: not reached.
example : mayAttribute { recipient := .other, route := .thirdParty } = false := by decide

-- Raj guarantees his wife's bank loan to buy shares: deemed his loan (74.5(7)). If Raj pays her interest, it does not
-- count as her paying it, so the 74.5(2) loan exception fails.
example : mayAttribute { recipient := .designated, route := .guarantee } = true := by decide
example : interestPaid 500000 500000 = 0 := by decide

-- A back-to-back loan to a holding corporation his wife controls, which is not a small business corporation: reached.
-- To her active small business corporation: not.
example : reached { recipient := .corporation false, route := .thirdParty } = true := by decide
example : reached { recipient := .corporation true, route := .thirdParty } = false := by decide

-- A transfer to a family trust for his children is deemed made to them (74.5(9)).
example : mayAttribute { recipient := .designated, route := .trust } = true := by decide

-- Excepted: a deductible spousal RRSP premium, an RDSP contribution, spousal support, and a TFSA gift within room.
example : [Kind.spousalRrsp, .rdsp, .deductiblePayment, .registeredAccount true].all
    (fun k => !mayAttribute { recipient := .designated, kind := k }) = true := by decide

-- Raj's wife, in a higher bracket, lends to him so her income is attributed to her and taxed lower: not allowed.
example : mayAttribute { recipient := .designated, reverseAttribution := true } = false := by decide

-- Dividends on shares Raj gave his 16-year-old that are split income: taxed under 120.4, not attributed.
example : mayAttribute { recipient := .designated, splitIncome := true } = false := by decide

#guard (explain { recipient := .designated, route := .guarantee }).conclusion

end Canteen.Tests.AttributionLimits
