import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S91.ForeignAccrualPropertyIncome

/-!
# The FAPI of a foreign affiliate that becomes resident in Canada: Regulations 5907(13) to (15)

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-5907-13-15.txt`):

**5907(13)** For 128.1(1)(d)(ii) (a foreign affiliate of a Canadian taxpayer becoming resident in Canada, whose FAPI for
its year ending just before includes a prescribed amount), the prescribed amount is X + Y. **X** is the excess of
(a) A − B − (C − D) + (E − F), where A is the affiliate's taxable surplus at the end of that year, B its net earnings
from FAPI included in A, C the increase in its underlying foreign tax had its 128.1(1)(b) deemed dispositions been
actual, D the foreign tax otherwise added for those gains, E the decrease for the losses on them, and F the foreign tax
refunds otherwise deducted for those losses; over (b) [(G − H) × (J − 1)] + K, where G = L + (C − D) − (E − F)
with L its underlying foreign tax (each difference only if positive), H the part of L for FAPI net earnings, J the
taxpayer's relevant tax factor, and K the excess of the 92(1)(a) additions over the 92(1)(b) deductions to the
taxpayer's shares of the affiliate in earlier years. **Y** is the excess of (a) P − (Q − R) + (S − T), the hybrid
surplus adjusted the same way with hybrid underlying tax (Q, R for gains, S, T for losses), over (b)
[U × (V − 0.5)] + (W × 0.5), where U = U.1 + (Q − R) − (S − T) with U.1 its hybrid underlying tax, V the relevant tax
factor and W the amount in (a).

**(14)** C and Q are, for each country, the excess of the tax the notional actual disposition would have attracted
there over the part a tax treaty would have relieved (on a disposition just after). **(15)** E and S are the same for
refunds on losses.

The surplus accounts, the notional taxes and their treaty-relieved parts, and the 92(1) amounts are given. The relevant
tax factor is in tenths (`ForeignAccrualPropertyIncome.factorTenths`); amounts are rounded down to the cent.
-/

namespace Canteen.ITA.ImmigratingAffiliate

open Canteen Canteen.ITA

/-- (14), (15): one country's notional tax (or refund) on the notional actual dispositions, and the part a treaty
would have relieved. -/
structure Notional where
  amount : Cents
  treatyRelieved : Cents := 0
  deriving Repr, DecidableEq

def Notional.excess (n : Notional) : Cents := n.amount - n.treatyRelieved

def total (ns : List Notional) : Cents := (ns.map Notional.excess).sum

/-- The affiliate's accounts at the end of the year ending just before it becomes resident. -/
structure Accounts where
  /-- A, B. -/
  taxableSurplus : Int
  fapiNetEarnings : Cents := 0
  /-- C (gains, by country), D; E (losses), F. -/
  gainTax : List Notional := []
  gainTaxAdded : Cents := 0
  lossRefund : List Notional := []
  lossRefundDeducted : Cents := 0
  /-- L, H. -/
  underlyingForeignTax : Cents := 0
  fapiUnderlyingTax : Cents := 0
  /-- K: the 92(1)(a) additions and 92(1)(b) deductions in earlier years. -/
  additions92 : Cents := 0
  deductions92 : Cents := 0
  /-- P; Q, R; S, T; U.1. -/
  hybridSurplus : Int := 0
  hybridGainTax : List Notional := []
  hybridGainTaxAdded : Cents := 0
  hybridLossRefund : List Notional := []
  hybridLossRefundDeducted : Cents := 0
  hybridUnderlyingTax : Cents := 0
  deriving Repr, DecidableEq

def pos (x : Int) : Int := max x 0

/-- X(a): A − B − (C − D) + (E − F). -/
def Accounts.xa (a : Accounts) : Int :=
  a.taxableSurplus - a.fapiNetEarnings - ((total a.gainTax : Int) - a.gainTaxAdded)
    + ((total a.lossRefund : Int) - a.lossRefundDeducted)

/-- G = L + M − N. -/
def Accounts.g (a : Accounts) : Int :=
  a.underlyingForeignTax + pos ((total a.gainTax : Int) - a.gainTaxAdded) - pos ((total a.lossRefund : Int) - a.lossRefundDeducted)

/-- X(b): [(G − H) × (J − 1)] + K, with J in tenths. -/
def Accounts.xb (a : Accounts) (jTenths : Nat) : Int :=
  (a.g - a.fapiUnderlyingTax) * ((jTenths : Int) - 10) / 10 + pos ((a.additions92 : Int) - a.deductions92)

def Accounts.x (a : Accounts) (jTenths : Nat) : Int := pos (pos a.xa - pos (a.xb jTenths))

/-- Y(a) = W: P − (Q − R) + (S − T). -/
def Accounts.ya (a : Accounts) : Int :=
  a.hybridSurplus - ((total a.hybridGainTax : Int) - a.hybridGainTaxAdded)
    + ((total a.hybridLossRefund : Int) - a.hybridLossRefundDeducted)

/-- U = U.1 + U.2 − U.3. -/
def Accounts.u (a : Accounts) : Int :=
  a.hybridUnderlyingTax + pos ((total a.hybridGainTax : Int) - a.hybridGainTaxAdded)
    - pos ((total a.hybridLossRefund : Int) - a.hybridLossRefundDeducted)

/-- Y(b): [U × (V − 0.5)] + (W × 0.5), with V in tenths. -/
def Accounts.yb (a : Accounts) (vTenths : Nat) : Int := a.u * ((vTenths : Int) - 5) / 10 + pos a.ya / 2

def Accounts.y (a : Accounts) (vTenths : Nat) : Int := pos (pos a.ya - pos (a.yb vTenths))

/-- (13): the prescribed amount X + Y, for a taxpayer that is (or is not) a general corporation. -/
def prescribed (a : Accounts) (generalCorporation : Bool) : Cents :=
  let f := ForeignAccrualPropertyIncome.factorTenths generalCorporation
  (a.x f + a.y f).toNat

/-- 128.1(1)(d)(ii): the affiliate's FAPI for that year, with the prescribed amount included. -/
def withPrescribed (x : ForeignAccrualPropertyIncome.Affiliate) (a : Accounts) (generalCorporation : Bool) :
    ForeignAccrualPropertyIncome.Affiliate :=
  { x with propertyIncome := x.propertyIncome + prescribed a generalCorporation }

def explain (a : Accounts) (generalCorporation : Bool) : Finding :=
  ⟨decide (prescribed a generalCorporation > 0), [
    ⟨s!"Prescribed FAPI on becoming resident: {formatCents (prescribed a generalCorporation)}.",
      "ITR 5907(13)-(15); ITA 128.1(1)(d)"⟩], []⟩

/-! ## Truths -/

/-- Treaty relief never makes a notional tax negative, and never more than the notional tax counts. -/
theorem excess_le (n : Notional) : n.excess ≤ n.amount := Nat.sub_le _ _

/-- With no surplus and nothing else, nothing is prescribed. -/
theorem empty_nil (b : Bool) : prescribed { taxableSurplus := 0 } b = 0 := by
  cases b <;> decide

/-- A deficit never produces a prescribed amount on its own. -/
theorem deficit_nil (d : Int) (h : d ≤ 0) (b : Bool) : prescribed { taxableSurplus := d } b = 0 := by
  have hx : pos (Accounts.xa { taxableSurplus := d }) = 0 := by
    simp [pos, Accounts.xa, total]; omega
  have hX : ∀ f, Accounts.x { taxableSurplus := d } f = 0 := by
    intro f; unfold Accounts.x; rw [hx]; unfold pos; omega
  have hY : ∀ f, Accounts.y { taxableSurplus := d } f = 0 := by
    intro f; simp [Accounts.y, Accounts.ya, Accounts.yb, Accounts.u, pos, total]
  simp [prescribed, hX, hY]

/-- `explain` concludes whether there is a prescribed amount. -/
theorem explain_sound (a : Accounts) (b : Bool) :
    (explain a b).conclusion = decide (prescribed a b > 0) := rfl

end Canteen.ITA.ImmigratingAffiliate
