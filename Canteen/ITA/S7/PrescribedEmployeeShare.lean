import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S7.StockOptions

/-!
# Prescribed shares for the stock option deduction: Regulation 6204

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-6204.txt`):

**6204(1)** For 110(1)(d)(i.1), a share is a prescribed share when sold or issued if (a) under its terms or any agreement
about it or its issue, (i) its dividends are not limited to a maximum or fixed at a minimum, (ii) nor is its
entitlement on dissolution or winding-up, (iii) it cannot be converted into or exchanged for any security other than a
prescribed share of the corporation or of a non-arm's length corporation, (iv) the holder cannot cause it to be
redeemed, acquired or cancelled by the corporation or a specified person (except on such a conversion), (v) no one is
obliged, absolutely or contingently, to reduce its paid-up capital (except on such a conversion), and (vi) neither the
corporation nor a specified person has a right or obligation to redeem, acquire or cancel it for more than about its
fair market value; (b) the corporation or a specified person cannot reasonably be expected, within two years, to
redeem, acquire or cancel it or reduce its paid-up capital, other than on (i) the amalgamation of a wholly-owned
subsidiary, (ii) an 88(1) winding-up, (iii) an 84(2) distribution, or (iv) a conversion into a prescribed share; and (c)
its terms or agreements cannot reasonably be expected to be changed within two years so that it would not be
prescribed. **(2)** (a), (b) Dividend and liquidation entitlements determined (all or substantially all) by those of
another share meeting (1) are not limited; (c) a right or obligation to redeem, acquire or cancel the share is
disregarded if the holder deals at arm's length with the corporation and its non-arm's length corporations, its
principal purpose is to protect the holder against loss (paying no more than the holder's adjusted cost base) or to
give the holder a market (paying no more than fair market value), and no part of the amount is determined by the
profits of the corporation or a non-arm's length corporation while the holder owns the share. **(3), (4)** A specified
person is a non-arm's length person (not because of a 251(5)(b) right from a bid for all or substantially all the
shares, and reading the Act without 256(9)) or a partnership or trust of which the corporation or such a person is a
member or beneficiary.

The share's terms, the expectations, and who is a specified person are given.
-/

namespace Canteen.ITA.PrescribedEmployeeShare

open Canteen

/-- An entitlement (to dividends or on liquidation). -/
inductive Entitlement where
  | open
  /-- Limited to a maximum or fixed at a minimum. -/
  | capped
  /-- 6204(2)(a), (b): all or substantially all determined by another share meeting (1). -/
  | tracksQualifying
  deriving Repr, DecidableEq, Inhabited

def Entitlement.ok : Entitlement → Bool
  | .capped => false
  | _ => true

/-- What the share can be converted into or exchanged for. -/
inductive Conversion where
  | none
  | prescribedShare
  | otherSecurity
  deriving Repr, DecidableEq, Inhabited

/-- A redemption, acquisition, cancellation or paid-up capital reduction expected within two years. -/
inductive Expected where
  | nothing
  | whollyOwnedAmalgamation
  | windingUp88
  | distribution84_2
  | prescribedConversion
  | other
  deriving Repr, DecidableEq, Inhabited

/-- (1)(b)(i) to (iv): the permitted events. -/
def Expected.ok : Expected → Bool
  | .other => false
  | _ => true

/-- (2)(c): a put or call protecting an arm's length holder. -/
structure Protection where
  holderArmsLength : Bool := true
  /-- Protects against loss with the price at most the holder's ACB, or provides a market at most fair market value. -/
  priceWithinLimit : Bool := true
  /-- Any part of the price determined by the profits of the corporation or a non-arm's length corporation. -/
  profitLinked : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Protection.disregarded (p : Protection) : Bool := p.holderArmsLength && p.priceWithinLimit && !p.profitLinked

structure Share where
  dividends : Entitlement := .open
  liquidation : Entitlement := .open
  conversion : Conversion := .none
  /-- (iv): the holder can cause the corporation or a specified person to redeem, acquire or cancel it. -/
  retractable : Bool := false
  /-- (v): an obligation to reduce paid-up capital. -/
  pucReduction : Bool := false
  /-- (vi): a right or obligation of the corporation or a specified person to acquire it for more than fair market
  value. -/
  callAboveValue : Bool := false
  /-- (2)(c): the put or call, if it protects an arm's length holder. -/
  protection : Option Protection := none
  /-- (1)(b). -/
  expected : Expected := .nothing
  /-- (1)(c): terms expected to change within two years so that it would not be prescribed. -/
  amendmentExpected : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (2)(c): rights to redeem, acquire or cancel disregarded. -/
def Share.rightsDisregarded (s : Share) : Bool := s.protection.any (·.disregarded)

/-- 6204(1)(a). -/
def Share.termsOk (s : Share) : Bool :=
  s.dividends.ok && s.liquidation.ok && s.conversion != .otherSecurity && !s.pucReduction &&
    (s.rightsDisregarded || (!s.retractable && !s.callAboveValue))

/-- 6204(1): a prescribed share. -/
def Share.prescribed (s : Share) : Bool := s.termsOk && s.expected.ok && !s.amendmentExpected

/-- 110(1)(d)(i.1): the stock option facts with the prescribed-share condition decided by the share's terms. -/
def withShare (f : StockOptions.Facts) (s : Share) : StockOptions.Facts := { f with prescribedShare := s.prescribed }

def explain (s : Share) : Finding :=
  let what := if s.prescribed then "a" else "not a"
  ⟨s.prescribed, [
    ⟨s!"Terms: entitlements open {s.dividends.ok && s.liquidation.ok}, no other conversion {s.conversion != .otherSecurity}, no put, PUC reduction or call above value (or protected): {s.termsOk}.",
      "ITR 6204(1)(a), (2)"⟩,
    ⟨s!"No unpermitted redemption or change expected within two years: {s.expected.ok && !s.amendmentExpected}; {what} prescribed share.",
      "ITR 6204(1)(b), (c)"⟩], []⟩

/-! ## Truths -/

/-- A share with capped dividends is never prescribed. -/
theorem capped_dividends (s : Share) (h : s.dividends = .capped) : s.prescribed = false := by
  simp [Share.prescribed, Share.termsOk, h, Entitlement.ok]

/-- A retractable share is prescribed only if the put is a protective one for an arm's length holder. -/
theorem retractable_needs_protection (s : Share) (hr : s.retractable = true) (hp : s.rightsDisregarded = false) :
    s.prescribed = false := by
  simp [Share.prescribed, Share.termsOk, hr, hp]

/-- A share expected to be redeemed within two years other than on a permitted event is never prescribed. -/
theorem expected_redemption (s : Share) (h : s.expected = .other) : s.prescribed = false := by
  simp [Share.prescribed, h, Expected.ok]

/-- A plain common share is prescribed. -/
theorem common_prescribed : ({} : Share).prescribed = true := rfl

/-- Without a prescribed share there is no 110(1)(d) deduction (unless 110(1)(d.1) applies). -/
theorem no_d (f : StockOptions.Facts) (s : Share) (h : s.prescribed = false) :
    StockOptions.qualifiesD (withShare f s) = false := by
  simp [StockOptions.qualifiesD, withShare, h]

/-- `explain` concludes whether the share is prescribed. -/
theorem explain_sound (s : Share) : (explain s).conclusion = s.prescribed := rfl

end Canteen.ITA.PrescribedEmployeeShare
