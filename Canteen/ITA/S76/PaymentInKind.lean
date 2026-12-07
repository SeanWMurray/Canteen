import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Securities received for an income debt, grain tickets, and a non-resident's foreign-currency debts moved into or out
# of its Canadian business: 76, 76.1

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-76-76.1.txt`):

**76(1)** A security, right or evidence of indebtedness received as payment of, in lieu of payment of, or in
satisfaction of a payable debt that would be income if paid is included in income at its value (or the applicable part)
in the year received, whatever the form. **(2)** One received before the debt is payable, and not itself payable
before then, is received when the debt becomes payable. **(3)** For greater certainty. **(4), (5)** A cash purchase
ticket for grain (wheat, oats, barley, rye, flaxseed, rapeseed, canola grown in Canada) delivered to a primary or
process elevator, payable without interest after the year-end, is income in the next year, not the delivery year.

**76.1(1)** When a non-resident's foreign-currency debt stops being an obligation of its Canadian business (without
being repaid), it is deemed settled then at its outstanding principal for the currency gain or loss. **(2)** When one
becomes such an obligation, later currency gains and losses are measured from its Canadian dollar amount then.

Values, dates (as day numbers) and rates (in millionths of a Canadian dollar per unit) are given.
-/

namespace Canteen.ITA.PaymentInKind

open Canteen

/-! ## Securities for income debts, 76(1) to (3) -/

/-- (1): the amount included: the value of the security (or the part received for the debt), if the debt would be
income when paid. -/
def included (debtWouldBeIncome : Bool) (valueForDebt : Cents) : Cents := if debtWouldBeIncome then valueForDebt else 0

/-- (2): the day the security is received, for (1). -/
def receivedOn (received debtPayable securityPayable : Nat) : Nat :=
  if received < debtPayable && debtPayable ≤ securityPayable then debtPayable else received

/-! ## Grain tickets, 76(4), (5) -/

inductive Grain where
  | wheat | oats | barley | rye | flaxseed | rapeseed | canola | other
  deriving Repr, DecidableEq, Inhabited

/-- (5) "grain", if produced in Canada. -/
def Grain.listed (g : Grain) (producedInCanada : Bool) : Bool := producedInCanada && g != .other

structure Ticket where
  grain : Grain
  producedInCanada : Bool := true
  /-- Delivered to a primary or process elevator, without interest, payable after the year-end. -/
  toElevator : Bool := true
  withoutInterest : Bool := true
  payableAfterYearEnd : Bool := true
  price : Cents
  deriving Repr, DecidableEq, Inhabited

def Ticket.deferred (t : Ticket) : Bool :=
  t.grain.listed t.producedInCanada && t.toElevator && t.withoutInterest && t.payableAfterYearEnd

/-- (4): the taxation year in which the price is income. -/
def Ticket.yearIncluded (t : Ticket) (deliveryYear : Nat) : Nat := if t.deferred then deliveryYear + 1 else deliveryYear

/-! ## Foreign-currency debts and the Canadian business, 76.1 -/

/-- The currency gain and loss on a debt of a principal amount (in foreign units, cents) from one rate to another: a
gain as the currency falls, a loss as it rises. -/
def fx (principal rateFrom rateTo : Nat) : Cents × Cents :=
  (principal * rateFrom / 1000000 - principal * rateTo / 1000000, principal * rateTo / 1000000 - principal * rateFrom / 1000000)

structure Debt where
  principal : Nat
  /-- The rate from which currency gains and losses are measured. -/
  baseRate : Nat
  inCanadianBusiness : Bool
  deriving Repr, DecidableEq, Inhabited

/-- 76.1(1): the debt leaves the Canadian business (not repaid): deemed settled at the principal at the rate then. -/
def Debt.leave (d : Debt) (rate : Nat) : (Cents × Cents) × Debt :=
  if d.inCanadianBusiness then (fx d.principal d.baseRate rate, { d with baseRate := rate, inCanadianBusiness := false })
  else ((0, 0), d)

/-- 76.1(2): the debt enters the Canadian business: measured from the rate then. -/
def Debt.enter (d : Debt) (rate : Nat) : Debt :=
  if d.inCanadianBusiness then d else { d with baseRate := rate, inCanadianBusiness := true }

/-- Repaid while in the Canadian business: the gain and loss from the base rate. -/
def Debt.repay (d : Debt) (rate : Nat) : Cents × Cents :=
  if d.inCanadianBusiness then fx d.principal d.baseRate rate else (0, 0)

private theorem nat_one_sided (x y : Nat) : x - y = 0 ∨ y - x = 0 := by omega

theorem fx_one_sided (p a b : Nat) : (fx p a b).1 = 0 ∨ (fx p a b).2 = 0 :=
  nat_one_sided (p * a / 1000000) (p * b / 1000000)

theorem enter_measured (d : Debt) (r : Nat) (h : d.inCanadianBusiness = false) : (d.enter r).baseRate = r := by
  simp [Debt.enter, h]

theorem ticket_next (t : Ticket) (y : Nat) : t.yearIncluded y ≤ y + 1 := by
  unfold Ticket.yearIncluded; split <;> omega

def explain (debtWouldBeIncome : Bool) (value : Cents) : Finding :=
  ⟨debtWouldBeIncome,
    [⟨s!"Included in income: {formatCents (included debtWouldBeIncome value)}.", "ITA 76(1)"⟩], []⟩

end Canteen.ITA.PaymentInKind
