import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S84.Redemption

/-!
# Insurers buying their shares on mutualization: section 139

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-139.txt`):

**139** Where an insurance corporation that is a Canadian corporation applies an amount to pay for its own shares
purchased or acquired under a mutualization proposal under Division III of Part VI of the *Insurance Companies Act*,
or under a provincial law of its incorporating province converting it into a mutual corporation by purchasing its
shares, (a) section 15 does not include any part of the amount in a shareholder's income, and (b) no part of it is
deemed paid to shareholders for 138(7), or received as a dividend for section 84.

So the whole amount a shareholder receives is proceeds of disposition of its shares. Whether the purchase is under a
qualifying mutualization proposal is given.
-/

namespace Canteen.ITA.Mutualization

open Canteen Canteen.ITA

/-- A purchase of an insurer's shares. -/
structure Purchase where
  /-- The redemption or purchase, as `Redemption` would see it. -/
  shares : Redemption.Facts
  /-- An insurance corporation that is a Canadian corporation. -/
  canadianInsurer : Bool := true
  /-- Under a mutualization proposal under the Insurance Companies Act, or a provincial conversion law. -/
  mutualization : Bool := true
  deriving Repr, DecidableEq

/-- Section 139 applies. -/
def Purchase.applies (p : Purchase) : Bool := p.canadianInsurer && p.mutualization

/-- 139(b): the dividend the holder is deemed to receive under section 84 (none if section 139 applies). -/
def Purchase.dividend (p : Purchase) : Cents := if p.applies then 0 else Redemption.dividend p.shares

/-- 139(a): the amount section 15 includes as a benefit (none if section 139 applies; `benefit` is what section 15
would otherwise include). -/
def Purchase.benefit (p : Purchase) (benefit : Cents) : Cents := if p.applies then 0 else benefit

/-- 139(b): the amount deemed paid to shareholders for 138(7) (none if section 139 applies). -/
def Purchase.paidToShareholders (p : Purchase) (otherwise : Cents) : Cents := if p.applies then 0 else otherwise

/-- The holder's proceeds of disposition: everything received, less any section 84 dividend. -/
def Purchase.proceeds (p : Purchase) : Cents := Redemption.received p.shares - p.dividend

def Purchase.disposition (p : Purchase) : CapitalGains.Disposition :=
  { description := p.shares.description, proceeds := p.proceeds, adjustedCostBase := p.shares.adjustedCostBase }

def explain (p : Purchase) : Finding :=
  let c := formatCents
  ⟨p.applies, [
    ⟨if p.applies then s!"Mutualization: no dividend or benefit; proceeds of {c p.proceeds}."
      else s!"Not a mutualization: a dividend of {c p.dividend} under section 84.", "ITA 139, 84(3)"⟩], []⟩

/-! ## Truths -/

/-- On a mutualization the shareholder has no deemed dividend. -/
theorem no_dividend (p : Purchase) (h : p.applies = true) : p.dividend = 0 := by simp [Purchase.dividend, h]

/-- On a mutualization the whole amount received is proceeds of disposition. -/
theorem all_proceeds (p : Purchase) (h : p.applies = true) : p.proceeds = Redemption.received p.shares := by
  simp [Purchase.proceeds, Purchase.dividend, h]

/-- Otherwise the ordinary redemption rules give the same proceeds as `Redemption` (with nothing caught by 55(2)). -/
theorem otherwise_redemption (p : Purchase) (h : p.applies = false) :
    p.proceeds = Redemption.proceeds p.shares := by
  simp [Purchase.proceeds, Purchase.dividend, h, Redemption.proceeds]

/-- No section 15 benefit on a mutualization. -/
theorem no_benefit (p : Purchase) (b : Cents) (h : p.applies = true) : p.benefit b = 0 := by
  simp [Purchase.benefit, h]

/-- `explain` concludes whether section 139 applies. -/
theorem explain_sound (p : Purchase) : (explain p).conclusion = p.applies := rfl

end Canteen.ITA.Mutualization
