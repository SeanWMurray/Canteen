import Canteen.ITA.S12.DerivativeForwards

/-!
# Tests: derivative forward agreements, 248(1), 12(1)(z.7), 20(1)(xx), 53(1)(s), (t), 53(2)(w), (x)

Constructed examples.
-/

namespace Canteen.Tests.DerivativeForwards

open Canteen Canteen.ITA Canteen.ITA.DerivativeForwards

-- A three-year agreement to buy units of a fund, at a price set by the return of a bond fund the taxpayer never owns:
-- a derivative forward agreement.
def buy : Agreement := { purchase := true, termDays := 1095, otherUnderlying := true }
example : buy.isDfa = true := by decide
-- A 90-day agreement is not; nor a sale whose arrangement leaves the taxpayer at risk.
example : ({ buy with termDays := 90 } : Agreement).isDfa = false := by decide
example : ({ buy with purchase := false } : Agreement).isDfa = false := by decide
-- (b)(i): a forward on a Canadian bank's shares from a financial institution, priced on the shares alone, is not,
-- unless it is to turn their dividends into capital gain.
def bank : Agreement := { purchase := true, termDays := 365, otherUnderlying := false, canadianSecurity := true,
                          fromTaxIndifferentOrFI := true }
example : bank.isDfa = false ∧ ({ bank with incomeConversionPurpose := true } : Agreement).isDfa = true := by decide

-- 12(1)(z.7)(i): settled in 2027, the units are worth $1,300,000 and cost $1,000,000, all of it from the bond fund's
-- return: $300,000 is income, and the units' cost base rises to $1,300,000 (53(1)(s)).
def gain : Facts := { agreement := buy, startYear := 2025, finalSettlementYear := some 2027,
                      settlements := [⟨2027, true, 1300000_00, 1000000_00, 300000_00⟩] }
example : gain.inclusion 2027 = 300000_00 ∧ gain.deduction 2027 = 0 ∧ gain.acbAdjustment 2027 = 300000_00 := by decide

-- 20(1)(xx): a partial settlement in 2026 at a $200,000 loss and $50,000 of gains before: A is capped at the $50,000
-- included until final settlement in 2027, when the rest is deducted.
def mixed : Facts := { agreement := buy, startYear := 2025, finalSettlementYear := some 2027,
                       settlements := [⟨2025, true, 550000_00, 500000_00, 50000_00⟩,
                                       ⟨2026, true, 300000_00, 500000_00, 200000_00⟩] }
example : mixed.inclusion 2025 = 50000_00 ∧ mixed.deduction 2025 = 0 := by decide
example : mixed.deduction 2026 = 50000_00 ∧ mixed.deduction 2027 = 150000_00 := by decide
-- If the deduction were a main reason for the agreement, it stays capped at the inclusions.
example : ({ mixed with deductionPurpose := true } : Facts).deduction 2027 = 0 := by decide
-- 53: +50,000 − 200,000 through 2027.
example : mixed.acbAdjustment 2027 = -150000_00 := by decide

-- 12(1)(z.7)(ii): a sale agreement hedging most of the risk on shares for two years, at a price that includes $80,000
-- of yield from an index: income of $80,000 on the $1,080,000 proceeds against a $1,000,000 value.
def sell : Agreement := { purchase := false, termDays := 730, otherUnderlying := true, eliminatesRisk := true }
def sale : Facts := { agreement := sell, startYear := 2025, finalSettlementYear := some 2026,
                      settlements := [⟨2026, false, 1000000_00, 1080000_00, 80000_00⟩] }
example : sale.inclusion 2026 = 80000_00 := by decide

example : (explain gain 2027).conclusion = true := by decide

end Canteen.Tests.DerivativeForwards
