import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S95.AffiliateStatus
import Canteen.ITA.S95.ParticipatingPercentage
import Canteen.ITA.Reg5900.SurplusAccounts

/-!
# Surplus entitlement percentage, surplus adjustments on share trades and acquisitions of control, and the tax-free
# surplus balance: Regulation 5905(1), (5.2) to (5.7), (10) to (14)

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-5905-1-5.2-5.7-10-14.txt`):

**5905(13)** A Canadian corporation's surplus entitlement percentage in an affiliate is (a) its equity percentage in it
where every corporation relevant to that percentage has one class of issued shares and there is no cross-holding; (b)
otherwise, the total of the surplus entitlements of its shares in respect of the affiliate over the affiliate's net
surplus. **(10)** A share's surplus entitlement in respect of an affiliate is the part of the dividend it would receive,
if the corporation that issued it paid out its net surplus (each lower-tier affiliate having first paid out its own,
from the bottom up), that relates to the particular affiliate's net surplus. **(11)** (a) Cross-holdings are dealt with
reasonably, as a series of actual dividends would; (b) a class receives what it might reasonably be expected to be paid
of the net surplus; (c) a nil net surplus is replaced by the greater of retained earnings and 25% of total assets.
**(14)** Equity percentages here do not run through corporations resident in Canada.

**5905(1)** When shares of an affiliate are acquired or disposed of and the corporation's surplus entitlement percentage
in it (or in a lower-tier affiliate) changes, its opening surplus and deficit accounts and underlying taxes become A × B
/ C: the amount times the percentage before over the percentage after (unless 5905(3)(a), (5) or (5.1) applies).

**5905(5.5)** The tax-free surplus balance is (a) exempt surplus less any hybrid and taxable deficits; (a.1) hybrid
surplus less the (5.7) amount, where the hybrid surplus is no more than A × (B − 0.5) + 0.5 × C (A the hybrid underlying
tax, B the relevant tax factor, C the hybrid surplus); and (b) the lesser of the underlying foreign tax times (relevant
tax factor − 1) and the taxable surplus less (A) both exempt and hybrid deficits, (B) an exempt deficit less hybrid
surplus, or (C) a hybrid deficit less exempt surplus. **(5.7)** That amount is the exempt and taxable deficits together,
the exempt deficit alone, or the taxable deficit less exempt surplus. **(5.6)** The accounts are those 5902(1)(a)(i)
would use at that time.

**5905(5.2)** When control of a Canadian corporation is acquired, each affiliate's exempt surplus is reduced by (A + B −
C) / D: A its tax-free surplus balance times the corporation's surplus entitlement percentage, B the cost amount of its
shares of the affiliate (**(5.3)** after 111(4)), C their fair market value plus any 5908(6)(b) amount, and D the
surplus entitlement percentage. **(5.4)** For the 88(1)(d)(ii)(B) bump, the prescribed amount on a share of an affiliate
is its tax-free surplus balance when control was last acquired times the surplus entitlement percentage that share alone
gives.

Each class's dividend of the net surplus (with what lower-tier affiliates would pass up), retained earnings and total
assets are given in `ParticipatingPercentage.ShareClass` and `Corp` (with `distributed` and `arrears` nil); the accounts
are `SurplusAccounts.Accounts` (deficits negative); the relevant tax factor is in tenths (40 or 19). Percentages are in
parts per million; each subtraction stops at nil and each proportion is rounded toward nil.
-/

namespace Canteen.ITA.SurplusEntitlement

open Canteen
open Canteen.ITA.AffiliateStatus (ppm directEquity World)
open Canteen.ITA.ParticipatingPercentage (Corp Holding)
open Canteen.ITA.SurplusAccounts (Accounts)

/-! ## Surplus entitlement percentage, 5905(10) to (14) -/

structure Facts where
  /-- Corporation i + 1 is `corps[i]`; the Canadian corporation is 0. -/
  corps : List Corp
  /-- All holdings, the Canadian corporation's included. -/
  holdings : List Holding
  /-- (14): corporations resident in Canada (other than the Canadian corporation). -/
  canadian : List Nat := []
  /-- (13)(a)(ii): a cross-holding among the affiliates. -/
  crossHolding : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Facts.corp (f : Facts) (t : Nat) : Option Corp := if t = 0 then none else f.corps[t - 1]?

def Facts.simple (f : Facts) : Bool := f.corps.all (·.classes.length == 1) && !f.crossHolding

def Facts.owned (f : Facts) (p t : Nat) (k : Corp) : List Nat :=
  (List.range k.classes.length).map (fun i =>
    ((f.holdings.filter (fun h => h.owner == p && h.corp == t)).map (fun h => h.owned.getD i 0)).sum)

/-- Each direct percentage: 95(4) in the simple case, otherwise each class's share of the net surplus ((10), (11)). -/
def Facts.direct (f : Facts) (p t : Nat) : Nat :=
  match f.corp t with
  | none => 0
  | some k =>
    if p = t then 0
    else if f.simple then k.ordinaryDirect (f.owned p t k)
    else k.prescribedDirect (f.owned p t k)

/-- (13), (14): the surplus entitlement percentage, in parts per million. -/
def Facts.sep (f : Facts) (affiliate : Nat) : Nat :=
  (⟨f.corps.length + 1, f.direct⟩ : World).equityVia (fun c => f.canadian.contains c) f.corps.length 0 affiliate

/-! ## Opening accounts when the percentage changes, 5905(1) -/

/-- A × B / C. -/
def scale (a : Int) (before after : Nat) : Int := if after = 0 then 0 else a * before / after

def scaleNat (a : Cents) (before after : Nat) : Cents := if after = 0 then 0 else a * before / after

/-- (1): each opening account and underlying tax. -/
def reprorate (a : Accounts) (before after : Nat) : Accounts :=
  { exempt := scale a.exempt before after, taxable := scale a.taxable before after,
    hybrid := scale a.hybrid before after, taxableUft := scaleNat a.taxableUft before after,
    hybridUft := scaleNat a.hybridUft before after }

/-! ## The tax-free surplus balance, 5905(5.5) to (5.7) -/

def surplus (x : Int) : Nat := x.toNat
def deficit (x : Int) : Nat := (-x).toNat

/-- (5.7). -/
def amount57 (a : Accounts) : Nat :=
  if a.exempt < 0 && a.taxable < 0 then deficit a.exempt + deficit a.taxable
  else if a.exempt < 0 then deficit a.exempt
  else if a.taxable < 0 then deficit a.taxable - surplus a.exempt
  else 0

/-- (5.5)(a). -/
def exemptPart (a : Accounts) : Nat := surplus a.exempt - (deficit a.hybrid + deficit a.taxable)

/-- (5.5)(a.1): only where 0.5 × hybrid surplus is no more than (factor − 0.5) × hybrid underlying tax. -/
def hybridPart (a : Accounts) (factorTenths : Nat) : Nat :=
  if 5 * surplus a.hybrid ≤ a.hybridUft * (factorTenths - 5) then surplus a.hybrid - amount57 a else 0

/-- (5.5)(b)(ii)(A) to (C). -/
def taxableOffset (a : Accounts) : Nat :=
  if a.exempt < 0 && a.hybrid < 0 then deficit a.exempt + deficit a.hybrid
  else if a.exempt < 0 then deficit a.exempt - surplus a.hybrid
  else if a.hybrid < 0 then deficit a.hybrid - surplus a.exempt
  else 0

/-- (5.5)(b). -/
def taxablePart (a : Accounts) (factorTenths : Nat) : Nat :=
  min (a.taxableUft * (factorTenths - 10) / 10) (surplus a.taxable - taxableOffset a)

/-- (5.5): the tax-free surplus balance. -/
def taxFreeSurplus (a : Accounts) (factorTenths : Nat := 40) : Nat :=
  exemptPart a + hybridPart a factorTenths + taxablePart a factorTenths

/-! ## Acquisition of control, 5905(5.2) to (5.4) -/

/-- (5.2): the amount included in B(v) of exempt surplus (a reduction), with the percentage in parts per million. -/
def controlReduction (tfsb : Nat) (sep : Nat) (cost fairMarketValue amount5908 : Cents) : Cents :=
  if sep = 0 then 0 else (tfsb * sep / ppm + cost - (fairMarketValue + amount5908)) * ppm / sep

/-- (5.2): the exempt surplus immediately before the acquisition of control. -/
def afterControl (a : Accounts) (factorTenths sep : Nat) (cost fairMarketValue amount5908 : Cents) : Accounts :=
  { a with exempt := a.exempt -
      controlReduction (taxFreeSurplus a factorTenths) sep cost fairMarketValue amount5908 }

/-- (5.4)(a): the prescribed amount for the 88(1)(d)(ii)(B) bump on a share. -/
def bumpAmount (tfsbAtControl shareSep : Nat) : Cents := tfsbAtControl * shareSep / ppm

/-! ## Truths -/

theorem same_percentage (a : Accounts) (s : Nat) (hx : a.exempt = 0) :
    (reprorate a s s).exempt = 0 := by
  simp [reprorate, scale, hx]

theorem no_deficits_exempt (a : Accounts) (hh : 0 ≤ a.hybrid) (ht : 0 ≤ a.taxable) :
    exemptPart a = a.exempt.toNat := by
  simp [exemptPart, surplus, deficit]; omega

theorem taxable_le_uft (a : Accounts) (k : Nat) : taxablePart a k ≤ a.taxableUft * (k - 10) / 10 := Nat.min_le_left _ _

theorem value_covers (tfsb sep : Nat) (cost fmv x : Cents) (h : tfsb * sep / ppm + cost ≤ fmv + x) :
    controlReduction tfsb sep cost fmv x = 0 := by
  unfold controlReduction; split
  · rfl
  · rw [Nat.sub_eq_zero_of_le h]; simp

def explain (a : Accounts) (factorTenths : Nat := 40) : Finding :=
  ⟨decide (0 < taxFreeSurplus a factorTenths),
    [⟨s!"Tax-free surplus balance of {formatCents (taxFreeSurplus a factorTenths)}: exempt " ++
      s!"{formatCents (exemptPart a)}, hybrid {formatCents (hybridPart a factorTenths)}, taxable " ++
      s!"{formatCents (taxablePart a factorTenths)}.", "ITR 5905(5.5) to (5.7)"⟩], []⟩

end Canteen.ITA.SurplusEntitlement
