import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# 212(2.1), (5), (5.2), (5.3) and (19) to (23): securities lending dividends on foreign shares, film rentals, actors'
corporations, the securities dealers' tax, and interest coupon stripping

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-212-2.1-5-5.3-19-23.txt`):

**212(2.1)** Dividend withholding does not apply to a borrower's compensation payment deemed a dividend by 260(8)(a)(ii)
where the arrangement is fully collateralized or at arm's length and the lent security is a share of a non-resident
corporation. **(5)** A non-resident pays 25% on payments for the right to use motion picture films or television
programs (other than Canadian news) used or reproduced in Canada. **(5.2)** Where an actor's corporation pays tax under
(5.1) on a corporation payment, the actor payment it makes for the same services is taxed only on its excess. **(5.3)**
The Minister may reduce withholding causing undue hardship.

**(19)** A resident registered securities dealer pays, for each day, 1/365 × 25% × (A − B) × C: A the money provided by
non-residents as collateral or consideration under designated securities lending arrangements outstanding at day's
end; B the money it provided to non-residents for government securities so lent, plus the greater of 10 times its
capital employed and 20 times its required margin on government securities; C the prescribed rate; remitted by the 15th
of the next month. **(20)** A *designated securities lending arrangement* lends a government obligation, by a prescribed
financial institution or resident dealer, with money never above 110% of its value, not intended to last more than 270
days.

**(21), (22)** Where interest on a debt owed to a non-arm's-length non-resident (or a non-Canadian partnership), other
than a specified publicly offered debt obligation, is paid to an interest coupon holder taxed at a lower Part XIII rate,
the payer is deemed to pay the creditor interest of A × (B − C) / B: A the amount; B the creditor's rate; C the holder's.
**(23)** A *specified publicly offered debt obligation* is issued under a prospectus, without a main purpose of reducing
Part XIII tax.

Amounts, rates (basis points), days and the facts are given. Amounts round down to the cent.
-/

namespace Canteen.ITA.WithholdingRest

/-! ## Securities lending on foreign shares, (2.1) -/

def dividendExempt (deemedBy260 fullyCollateralized armsLength foreignShare : Bool) : Bool :=
  deemedBy260 && (fullyCollateralized || armsLength) && foreignShare

/-! ## Films and actors, (5), (5.2), (5.3) -/

/-- (5): 25% of the part of the payment relating to use or reproduction in Canada. -/
def filmTax (payment canadianPart : Cents) (canadianNews : Bool) : Cents :=
  if canadianNews then 0 else min payment canadianPart * 25 / 100

/-- (5.2): the actor payment taxed only on its excess over the corporation payment. -/
def actorTaxable (actorPayment corporationPayment : Cents) : Cents := actorPayment - corporationPayment

/-- (5.3): the Minister's lesser amount, never more than the required withholding. -/
def withholding (required : Cents) (ministerAmount : Option Cents) : Cents :=
  match ministerAmount with
  | some m => min m required
  | none => required

/-! ## The securities dealers' tax, (19), (20) -/

/-- (20): a designated securities lending arrangement. -/
def designated (qualifiedLender governmentObligation : Bool) (maxMoneyPct : Nat) (intendedDays : Nat) : Bool :=
  qualifiedLender && governmentObligation && decide (maxMoneyPct ≤ 110) && decide (intendedDays ≤ 270)

structure Day where
  /-- A: money received from non-residents under designated arrangements. -/
  received : Cents
  /-- B(a): money provided to non-residents for government securities lent. -/
  provided : Cents
  capitalEmployed : Cents
  requiredMargin : Cents
  /-- C: the prescribed rate, in basis points. -/
  rateBp : Nat
  deriving Repr, DecidableEq

def Day.b (d : Day) : Cents := d.provided + max (10 * d.capitalEmployed) (20 * d.requiredMargin)

/-- (19): the day's tax. -/
def Day.tax (d : Day) : Cents := (d.received - d.b) * 25 * d.rateBp / (365 * 100 * 10000)

/-- The month's tax, remitted by the 15th of the next month. -/
def monthTax (days : List Day) : Cents := (days.map (·.tax)).sum

theorem covered_no_tax (d : Day) (h : d.received ≤ d.b) : d.tax = 0 := by
  simp [Day.tax, Nat.sub_eq_zero_of_le h]

/-! ## Interest coupon stripping, (21) to (23) -/

/-- (23): a specified publicly offered debt obligation. -/
def publiclyOffered (prospectus avoidancePurpose : Bool) : Bool := prospectus && !avoidancePurpose

/-- (21), (22): the deemed interest to the creditor: A × (B − C) / B, where the creditor's rate is higher. -/
def strippedInterest (amount : Cents) (creditorBp holderBp : Nat) (nonArmsNonResident publicDebt : Bool) : Cents :=
  if !nonArmsNonResident || publicDebt || creditorBp ≤ holderBp then 0
  else amount * (creditorBp - holderBp) / creditorBp

/-- The total tax afterwards equals the tax had the creditor been paid. -/
theorem restores (a : Cents) (b c : Nat) (hc : c < b) (h : a * (b - c) % b = 0) :
    strippedInterest a b c true false * b = a * (b - c) := by
  simp only [strippedInterest, Bool.not_true, Bool.false_or, Nat.not_le.mpr hc]
  exact Nat.div_mul_cancel (Nat.dvd_of_mod_eq_zero h)

def explain (d : Day) : Finding :=
  ⟨decide (0 < d.tax), [⟨s!"A {formatCents d.received}, B {formatCents d.b}: {formatCents d.tax}.", "ITA 212(19)"⟩], []⟩

end Canteen.ITA.WithholdingRest
