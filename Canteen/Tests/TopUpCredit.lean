import Canteen.ITA.S118.TopUpCredit

/-!
# Tests: the top-up tax credit (118(11))

Constructed examples.
-/

namespace Canteen.Tests.TopUpCredit

open Canteen Canteen.ITA Canteen.ITA.TopUpCredit

-- In 2026 Gail, with large medical expenses and tuition, claims $10,000 of credits at 14% and gives $1,000 to charity.
-- The first bracket is $58,523: tax on it at 14% is $8,193.22. A is $10,000 + $28 = $10,028; the excess, $1,834.78,
-- earns 7.14%: $131.
def gail : Facts := { year := 2026, credits := 1000000, donationCredit := 14000, threshold := 5852300 }
example : donationPart gail = 2800 := by decide
example : bracketTax gail = 819322 := by decide
example : topUp gail = 13100 := by decide

-- In 2025 (rate 14.5%, first bracket $57,375, factor 3.45%) the same credits give $58.98.
example : topUp { gail with year := 2025, threshold := 5737500 } = 5898 := by decide

-- Someone whose credits are within first-bracket tax gets nothing; nor does anyone in 2024 or 2031.
example : topUp { gail with credits := 300000 } = 0 := by decide
example : topUp { gail with year := 2024 } = 0 := by decide
example : topUp { gail with year := 2031 } = 0 := by decide

#guard (explain gail).conclusion

end Canteen.Tests.TopUpCredit
