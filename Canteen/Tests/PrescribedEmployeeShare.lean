import Canteen.ITA.S7.PrescribedEmployeeShare

/-!
# Tests: prescribed shares for the stock option deduction (Regulation 6204)

Constructed examples.
-/

namespace Canteen.Tests.PrescribedEmployeeShare

open Canteen Canteen.ITA Canteen.ITA.PrescribedEmployeeShare

-- Common shares of a public company: prescribed.
example : ({} : Share).prescribed = true := by decide
-- Non-voting shares whose dividends follow the common shares: not limited, so prescribed.
example : ({ dividends := .tracksQualifying, liquidation := .tracksQualifying } : Share).prescribed = true := by decide
-- Preferred shares with an 8% fixed dividend: not prescribed; with a fixed redemption amount on liquidation: not.
example : ({ dividends := .capped } : Share).prescribed = false := by decide
example : ({ liquidation := .capped } : Share).prescribed = false := by decide
-- Convertible into debentures: not prescribed; into other common shares: prescribed.
example : ({ conversion := .otherSecurity } : Share).prescribed = false := by decide
example : ({ conversion := .prescribedShare } : Share).prescribed = true := by decide

-- A private company's employee shares with a put to the company at fair market value, the employee at arm's length,
-- the purpose to give a market: the put is disregarded, so prescribed.
def withPut : Share := { retractable := true, protection := some {} }
example : withPut.prescribed = true := by decide
-- The same put at a formula based on earnings: not disregarded, not prescribed.
example : ({ withPut with protection := some { profitLinked := true } } : Share).prescribed = false := by decide
-- An employee related to the controlling shareholder: not at arm's length, not prescribed.
example : ({ withPut with protection := some { holderArmsLength := false } } : Share).prescribed = false := by decide
-- A put at more than fair market value: not prescribed.
example : ({ withPut with protection := some { priceWithinLimit := false } } : Share).prescribed = false := by decide
-- A put with no protection claimed: not prescribed.
example : ({ retractable := true } : Share).prescribed = false := by decide
-- A company call at fair market value (no call above value): prescribed; at a premium: not.
example : ({ callAboveValue := true } : Share).prescribed = false := by decide

-- Redemption expected within two years: on a wholly-owned amalgamation or an 88(1) winding-up, still prescribed; a
-- planned buyback, not.
example : ({ expected := .whollyOwnedAmalgamation } : Share).prescribed = true := by decide
example : ({ expected := .windingUp88 } : Share).prescribed = true := by decide
example : ({ expected := .other } : Share).prescribed = false := by decide
example : ({ amendmentExpected := true } : Share).prescribed = false := by decide
example : ({ pucReduction := true } : Share).prescribed = false := by decide

-- The stock option: $50,000 benefit; with a prescribed share the deduction is $25,000, without one, nothing.
def option : StockOptions.Facts :=
  { acquired := ⟨2026, 3, 1⟩, valueAtAcquisition := 8000000, exercisePrice := 3000000 }
example : StockOptions.deduction (withShare option {}) = 2500000 := by decide
example : StockOptions.deduction (withShare option { dividends := .capped }) = 0 := by decide

#guard (explain {}).conclusion
#guard !(explain { conversion := .otherSecurity }).conclusion

end Canteen.Tests.PrescribedEmployeeShare
