import Canteen.ITA.S110_6.PrescribedShares

/-!
# Tests: shares outside the dividend test for the capital gains deduction, Regulation 6205

Constructed examples.
-/

namespace Canteen.Tests.PrescribedShares

open Canteen Canteen.ITA Canteen.ITA.PrescribedShares

-- Plain common shares of an owner-managed company: prescribed, so 110.6(8) cannot deny the deduction for gains on
-- them, however few dividends were paid.
def common : Share := {}
example : common.prescribed = true ∧ dividendTestApplies common true = false := by decide

-- Retractable preferred shares with a fixed dividend: not prescribed, and the test applies.
def pref : Share := { terms := { dividends := .cappedFlooredOrFixed, rights := [{ byHolder := true }] } }
example : pref.prescribed = false ∧ dividendTestApplies pref true = true := by decide
-- Common shares with a put to the corporation: not prescribed; the same put in a unanimous shareholder agreement among
-- the controlling shareholders is ignored, unless its purpose is avoidance.
example : ({ terms := { rights := [{ byHolder := true }] } } : Share).prescribed = false := by decide
example : ({ terms := { rights := [{ byHolder := true, unanimousAgreement := true }] } } : Share).prescribed = true :=
  by decide
def avoiding : Share := { terms := { rights := [{ byHolder := true, unanimousAgreement := true, avoidance := true }] } }
example : avoiding.prescribed = false := by decide
-- (4)(f): an employee's share bought back at fair market value under the share purchase plan: still prescribed.
example : ({ terms := { rights := [{ byHolder := false, employeePlan := true }] } } : Share).prescribed = true := by
  decide
-- Non-voting shares whose dividends are a multiple of the common's: (4)(a)(i), prescribed. Convertible into preferred
-- shares: not.
example : ({ terms := { dividends := .tracksOpen } } : Share).prescribed = true ∧
    ({ terms := { conversion := .other } } : Share).prescribed = false := by decide
-- A guarantee that the holder will not lose money: not prescribed.
example : ({ terms := { undertaking := some { byHolder := false } } } : Share).prescribed = false := by decide

-- (2)(a): a freeze. Dad takes fixed-value preferred shares so growth goes to new common shares held by a family trust
-- for his children: the preferred shares are prescribed. If an arm's length investor also holds common shares, not.
def freeze : Freeze := { issuedToFamily := true, mainPurposeGrowth := true, ownersAtIssue := [.familyTrust],
                         ownersAtEnd := [.familyTrust] }
def frozen : Share := { pref with freeze := some freeze }
example : frozen.prescribed = true := by decide
example : ({ pref with freeze := some { freeze with ownersAtIssue := [.familyTrust, .other],
                                                     ownersAtEnd := [.familyTrust, .other] } } : Share).prescribed
    = false := by decide
-- Employees holding the common shares count too.
def staffFreeze : Share := { pref with freeze := some { freeze with ownersAtIssue := [.originalHolder, .employee] } }
example : staffFreeze.prescribed = true := by decide

-- (2)(b), (3): a mutual fund corporation's shares are prescribed, unless its value comes primarily from connected
-- corporations (and it is not an investment corporation).
example : ({ pref with mutualFund := true } : Share).prescribed = true ∧
    ({ pref with mutualFund := true, valueFromConnected := true } : Share).prescribed = false ∧
    ({ mutualFund := true, valueFromConnected := true, investmentCorporation := true } : Share).prescribed = true := by
  decide

-- (4)(c): common shares exchanged on an amalgamation for identical shares of equal value keep their status; new
-- preferred shares that differ take their own.
example : amalgamationShare true false true true = true ∧ amalgamationShare true false false true = false := by decide

example : (explain common).conclusion = true := by decide

end Canteen.Tests.PrescribedShares
