import Canteen.ITA.S146_2.TaxFreeSavings

/-!
# Tests: TFSA contribution room, the excess TFSA amount and its tax (146.2, 207.01 to 207.03)

Constructed examples.
-/

namespace Canteen.Tests.TaxFreeSavings

open Canteen Canteen.ITA Canteen.ITA.TaxFreeSavings

-- The 2026 dollar limit: $5,000 indexed to $7,090 rounds to $7,000.
example : dollarLimit 2026 709000 = 700000 := by decide

-- Priya ends 2025 with $3,000 of room and withdrew $2,000 in 2025, so she may contribute $3,000 + $2,000 + $7,000 =
-- $12,000 in 2026. She contributes $10,000 in March and $5,000 in June, then withdraws $1,000 in September and $5,000 in
-- November.
def carry2025 : Carry := { room := 300000, distributions := 200000 }
def y2026 : Year :=
  { year := 2026, indexedLimit := 709000,
    events := [(3, .contribution 1000000), (6, .contribution 500000), (9, .distribution 100000),
      (11, .distribution 500000)] }

-- Her excess is $3,000 from June to September, $2,000 in October and November, and nil in December.
example : monthlyExcess carry2025 y2026 = [0, 0, 0, 0, 0, 300000, 300000, 300000, 300000, 200000, 200000, 0] := by
  decide
-- 1% a month: $30 for four months and $20 for two, $160 in all.
example : tax carry2025 y2026 = 16000 := by decide
-- Her room at the end of 2026 is $3,000 below nil; the $6,000 she withdrew returns in 2027 with the 2027 limit.
example : roomAtEnd carry2025 y2026 = -300000 := by decide
example : rooms carry2025 [y2026, { year := 2027, indexedLimit := 712000 }] = [-300000, 1000000] := by decide

-- The same contributions without the withdrawals: the $3,000 excess runs from June to December, $210 of tax.
example : tax carry2025 { y2026 with events := y2026.events.take 2 } = 21000 := by decide

-- A 17-year-old resident gets no room, but can still contribute up to D (the dollar limit for a resident).
example : ({ year := 2026, indexedLimit := 709000, adult := false } : Year).roomAddition = 0 := by decide
example : ({ year := 2026, indexedLimit := 709000, adult := false } : Year).excessAllowance = 700000 := by decide

-- A non-resident contributes $5,000 and withdraws it six months later: $50 a month, $300.
example : nonResidentTax 500000 6 = 30000 := by decide

-- After death: the TFSA held $50,000; the trust pays $30,000 and later $25,000. Only the $5,000 of growth after death is
-- income, on the second payment.
example : afterDeath 5000000 [⟨3000000, 0⟩, ⟨2500000, 0⟩] = [0, 500000] := by decide

-- A TFSA trust that carries on a day-trading business pays tax on that income only.
example : ({ businessIncome := 4000000, otherIncome := 900000 } : TrustYear).taxable = 4000000 := by decide

#guard !(explain carry2025 y2026).conclusion
#guard (explain carry2025 { year := 2026, indexedLimit := 709000 }).conclusion

end Canteen.Tests.TaxFreeSavings
