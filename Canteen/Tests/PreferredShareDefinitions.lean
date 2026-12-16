import Canteen.ITA.S248.PreferredShareDefinitions

/-!
# Tests: short-term, taxable and term preferred shares, taxable RFI shares, 248(1) and Regulation 6201

Constructed examples.
-/

namespace Canteen.Tests.PreferredShareDefinitions

open Canteen Canteen.ITA Canteen.ITA.PreferredShareDefinitions

def now : Date := ⟨2027, 3, 1⟩

-- A 5% cumulative preferred share issued in 2026, redeemable at the holder's option at $25 after three years.
def retractable : Share := { issued := ⟨2026, 1, 15⟩, dividend := { limited := true }, dividendPreference := true,
                             liquidation := { limited := true }, obligations := [{ earliest := ⟨2029, 1, 15⟩ }] }
example : retractable.shortTerm now = true ∧ retractable.taxable now = true := by decide
-- Retractable only after six years: not short-term, but still taxable preferred for its fixed dividend.
def sixYear : Share := { retractable with obligations := [{ earliest := ⟨2032, 1, 15⟩ }] }
example : sixYear.shortTerm now = false ∧ sixYear.taxable now = true := by decide
-- An agreement to buy the share at fair market value is disregarded.
example : ({ retractable with obligations := [{ earliest := ⟨2026, 6, 1⟩, agreementPrice := some .fairValue }] }
    : Share).shortTerm now = false := by decide
-- Redeemable only on the holder's death.
example : ({ retractable with obligations := [{ earliest := ⟨2026, 6, 1⟩, onlyOnDeath := true }] } : Share).shortTerm
    now = false := by decide

-- A common share: no fixed entitlements, no obligations: none of the kinds.
def common : Share := { issued := ⟨2020, 5, 1⟩ }
def holder : Holder := { acquired := ⟨2020, 5, 1⟩ }
example : common.taxable now = false ∧ termPreferred common holder now = false := by decide
-- A common share whose dividends track another plain share: (c) keeps it out.
def tracking : Share := { common with dividend := { limited := true, tracksOther := true }, dividendPreference := true }
example : tracking.taxable now = false := by decide

-- A share convertible within two years into a fixed-rate preferred share that would itself be short-term.
def convertible : Share :=
  { common with issued := ⟨2026, 1, 1⟩, conversion := some { earliest := ⟨2027, 1, 1⟩, intoShortTerm := true } }
example : convertible.shortTerm now = true := by decide
-- Convertible only into common shares, with cash for fractions: not caught; the same cash in an avoidance series is.
def conv : Conversion := { earliest := ⟨2027, 1, 1⟩, otherConsideration := true, fractionsOnly := true }
example : ({ common with issued := ⟨2026, 1, 1⟩, conversion := some conv } : Share).taxable now = false := by decide
def avoidConv : Share :=
  { common with issued := ⟨2026, 1, 1⟩, conversion := some { conv with fractionAvoidance := true } }
example : avoidConv.taxable now = true := by decide

-- A bank guarantees a holder against loss on a share issued in 2026: short-term, taxable and term preferred.
def guaranteed : Share := { common with issued := ⟨2026, 1, 1⟩, guarantees := [{}] }
example : guaranteed.shortTerm now = true ∧ termPreferred guaranteed holder now = true := by decide
-- A guarantee by an individual: not short-term (h), but still taxable (b)(iv).
def personal : Share := { common with issued := ⟨2026, 1, 1⟩, guarantees := [{ byIndividual := true }] }
example : personal.shortTerm now = false ∧ personal.taxable now = true := by decide

-- A distress share issued in 2025 in place of defaulted bank debt: excluded for five years.
def distress : Share := { retractable with issued := ⟨2025, 1, 1⟩, distress := true }
example : distress.taxable now = false ∧ termPreferred distress holder now = false := by decide
example : distress.taxable ⟨2030, 6, 1⟩ = true := by decide

-- A grandfathered share issued in July 1987 under an earlier agreement: not taxable preferred; changing its terms in
-- 2026 re-issues it.
def old : Share :=
  { retractable with issued := ⟨1987, 7, 1⟩, grandfatheredBasis := true, obligations := [{ earliest := ⟨1990, 1, 1⟩ }] }
example : old.taxable now = false := by decide
example : ({ old with modified := some ⟨2026, 6, 1⟩, obligations := [{ earliest := ⟨2028, 1, 1⟩ }] } : Share).shortTerm
    now = true := by decide

-- A corporation whose articles end its existence in 2029: shares issued in 2026 are short-term (f).
example : ({ common with issued := ⟨2026, 1, 1⟩, existenceLimitedFive := true } : Share).shortTerm now = true := by
  decide

-- A listed retractable preferred share held by an ordinary corporation with 2% of the class: prescribed (6201(2)), so
-- not a term preferred share; with 12% of the class it is one.
def listedHolder : Holder := { acquired := ⟨2026, 2, 1⟩, listed := true, groupPpm := 20000 }
example : prescribedTerm sixYear listedHolder now = true ∧ termPreferred sixYear listedHolder now = false := by decide
example : termPreferred sixYear { listedHolder with groupPpm := 120000 } now = true := by decide
-- A bank holding 6% with a post-1987 acquisition, on a share that is not taxable preferred: not prescribed.
def plainPref : Share := { common with obligations := [{ earliest := ⟨2040, 1, 1⟩, onlyOnDeath := true }] }
def bankHolder : Holder := { listedHolder with restrictedFI := true, rfiGroupPpm := 60000, postDec1987Dividend := true }
example : prescribedTerm plainPref bankHolder now = false := by decide
-- A dealer's underwriting inventory of 15%: prescribed.
def dealer : Holder := { listedHolder with groupPpm := 150000, dealer := true, underwriting := true }
example : prescribedTerm sixYear dealer now = true := by decide
-- A specified financial institution controlling the issuer: term (b).
example : termPreferred common { holder with sfiControl := true } now = true := by decide

-- A 1985 fixed-dividend preferred share held by a bank: a taxable RFI share unless its holding is small (6201(4)).
def rfiShare : Share := { issued := ⟨1985, 1, 1⟩, dividend := { limited := true }, dividendPreference := true }
def bank : Holder := { acquired := ⟨1985, 1, 1⟩, restrictedFI := true }
example : taxableRfi rfiShare bank now = true := by decide
example : taxableRfi rfiShare { bank with listed := true, lastAcquisitionPpm := 40000 } now = false := by decide
example : taxableRfi rfiShare { bank with listed := true, lastAcquisitionPpm := 80000, postDec1987Dividend := true }
    now = true := by decide

example : (explain retractable holder now).conclusion = true := by decide

end Canteen.Tests.PreferredShareDefinitions
