import Canteen.ITA.S261.FunctionalCurrency

/-!
# Functional currency: payments on pre-transition debts, instalments, carrybacks across currencies, wind-ups and
# amalgamations, and related-party transfers and transactions: 261(10) to (22)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-261-10-22.txt`):

**261(10), (14)** On each payment of principal of a pre-transition (or, on reverting, pre-reversion) debt, the gain or
loss the taxpayer would have had by settling it just before the end of its last Canadian (or functional) currency year,
converted at that day's spot rate (and, in a reversionary year, on to Canadian currency at the last functional currency
day's rate), is recognized in proportion: A × B/C, B the payment and C the principal at the start of the new regime.
**(10.1), (14.1)** A debt becoming parked is paid the part of the holder's price (if acquired) or its value relating to
principal. **(12), (13)** On reverting, (7) and (8) apply with the currencies reversed, and pre-reversion debts are deemed
issued just before the first reversionary year.

**(11)** In a functional currency year, instalments are the functional currency amounts converted at the spot rate for
each due date; the instalment bases look through to the earlier functional currency years' obligations; the balance is the
functional currency tax less the instalments (converted back at their due-date rates), converted at the balance-due day's
rate; tax payable for interest and penalties is the instalments and balance; other taxes and payments convert on their
days; and everything is paid in Canadian dollars.

**(15)** Carrying a later year's loss or credit back to a year in another regime converts it: functional to Canadian at
the last Canadian currency day's rate; Canadian (reversionary) to functional at the last functional currency day's rate;
and reversionary to Canadian through both.

**(16), (17)** On a 88(1) wind-up (or an amalgamation) of corporations with different reporting currencies, the
subsidiary (predecessor) reports in the parent's (new corporation's) currency: a Canadian-dollar subsidiary is deemed to
elect it; a functional-currency one is deemed to revoke (with an instantaneous reversionary year if the parent also uses
a functional currency). **(17.1)** Predecessors with the same functional currency (and no timely revocation) give the new
corporation an election for it. **(18), (19)** The Minister may direct the currency for a transfer between related
corporations with different reporting currencies (amalgamations included) one of whose main purposes is to change the
currency of the property's results. **(20), (21)** On a transaction with a related person with a different reporting
currency, a fluctuation between the two currencies that would reduce the taxpayer's income or gain (or increase or cause
a loss) is ignored. **(22)** Partnerships are looked through.

Rates are in millionths, as in `FunctionalCurrency`; hypothetical gains and losses are given.
-/

namespace Canteen.ITA.CurrencyTransitions

open Canteen Canteen.ITA.FunctionalCurrency

/-! ## Payments on pre-transition and pre-reversion debts, 261(10) to (14.1) -/

/-- (10), (14): the gain (positive) or loss on a payment: A × B/C. -/
def paymentResult (hypothetical : Int) (payment principalAtStart : Nat) : Int :=
  if principalAtStart = 0 then 0 else hypothetical * payment / principalAtStart

/-- (10)(a)(ii): in a reversionary year, A converted on to Canadian currency. -/
def reversionaryA (hypotheticalFunctional : Int) (lastFunctionalRate : Rate) : Int :=
  hypotheticalFunctional * lastFunctionalRate / 1000000

/-- The results of successive payments; together they recognize the whole hypothetical amount on full repayment. -/
def paymentResults (hypothetical : Int) (principal : Nat) (payments : List Nat) : List Int :=
  payments.map (paymentResult hypothetical · principal)

/-- (10.1), (14.1): the payment deemed made when the debt becomes parked. -/
def parkedPayment (acquiredByHolder : Bool) (pricePrincipalPart valuePrincipalPart : Nat) : Nat :=
  if acquiredByHolder then pricePrincipalPart else valuePrincipalPart

/-! ## Instalments and payments, 261(11) -/

/-- (11)(a)(i): each instalment, the functional currency amount converted at the due date's rate. -/
def instalmentsCad (obligations : List (Cents × Rate)) : List Cents := obligations.map fun (fc, r) => convert fc r

/-- (11)(b): the balance: the functional currency tax less the instalments (back at their due-date rates), converted at
the balance-due day's rate. -/
def balanceCad (taxFunctional : Cents) (obligations : List (Cents × Rate)) (balanceDueRate : Rate) : Cents :=
  convert (taxFunctional - (obligations.map (·.1)).sum) balanceDueRate

/-- (11)(c): the tax payable for interest and penalties: the instalments and the balance. -/
def deemedTaxPayable (taxFunctional : Cents) (obligations : List (Cents × Rate)) (balanceDueRate : Rate) : Cents :=
  (instalmentsCad obligations).sum + balanceCad taxFunctional obligations balanceDueRate

/-! ## Carrybacks across regimes, 261(15) -/

inductive Year where
  | canadian | functional | reversionary
  deriving Repr, DecidableEq, Inhabited

/-- Converting the other way: units of the source per unit of the target. -/
def convertBack (amount : Cents) (rate : Rate) : Cents := if rate = 0 then 0 else amount * 1000000 / rate

/-- (15): the later year's amount, as deducted in the current (earlier) year. Rates: functional currency to Canadian on
the last Canadian currency day and on the last functional currency day. -/
def carriedBack (later current : Year) (amount : Cents) (lastCanadianRate lastFunctionalRate : Rate) : Cents :=
  match later, current with
  | .functional, .canadian => convert amount lastCanadianRate
  | .reversionary, .functional => convertBack amount lastFunctionalRate
  | .reversionary, .canadian => convert (convertBack amount lastFunctionalRate) lastCanadianRate
  | _, _ => amount

/-! ## Wind-ups and amalgamations, 261(16) to (17.1) -/

structure Combination where
  /-- The subsidiary's (predecessor's) and the parent's (new corporation's) reporting currencies. -/
  subsidiary : Currency
  parent : Currency
  deriving Repr, DecidableEq, Inhabited

/-- (16), (17): the subsidiary's reporting currency for its years ending after the wind-up begins. -/
def Combination.reportingAfter (c : Combination) : Currency := c.parent

/-- (16)(b)(i): a functional-currency subsidiary is deemed to revoke. -/
def Combination.deemedRevocation (c : Combination) : Bool := c.subsidiary != c.parent && c.subsidiary != .cad

/-- (16)(b)(ii)(A): an instantaneous first reversionary year, the parent also using a functional currency. -/
def Combination.instantReversion (c : Combination) : Bool := c.deemedRevocation && c.parent != .cad

/-- (17.1): the new corporation's functional currency from the predecessors'. -/
def amalgamatedCurrency (predecessors : List Currency) (timelyRevocation : Bool) : Option Currency :=
  match predecessors with
  | c :: cs => if c != .cad && cs.all (· == c) && !timelyRevocation then some c else none
  | [] => none

/-! ## Related-party transfers and transactions, 261(18) to (22) -/

/-- (18): the Minister may direct the currency. -/
def ministerMayDirect (related differentCurrenciesOrReversion mainPurposeToChange : Bool) : Bool :=
  related && differentCurrenciesOrReversion && mainPurposeToChange

/-- (20), (21): the taxpayer's income or gain (negative a loss) on a transaction with a related person with another
reporting currency: the fluctuation between them is ignored where it reduced the result. -/
def specifiedResult (related differentCurrencies : Bool) (withFluctuation withoutFluctuation : Int) : Int :=
  if related && differentCurrencies && withFluctuation < withoutFluctuation then withoutFluctuation else withFluctuation

/-- (22): a partnership's transfer or transaction is each member's. -/
def membersParty (members : List String) : List String := members

theorem full_repayment (h : Int) (p : Nat) (hp : 0 < p) : paymentResult h p p = h := by
  have : p ≠ 0 := Nat.pos_iff_ne_zero.mp hp
  simp only [paymentResult, this, ite_false]
  exact Int.mul_ediv_cancel h (by exact_mod_cast this)

theorem same_regime (y : Year) (a : Cents) (r s : Rate) : carriedBack y y a r s = a := by
  cases y <;> rfl

theorem fluctuation_never_hurts (r d : Bool) (w o : Int) : specifiedResult r d w o ≥ w := by
  unfold specifiedResult; split
  · next h => simp only [Bool.and_eq_true, decide_eq_true_eq] at h; exact Int.le_of_lt h.2
  · exact Int.le_refl _

theorem windup_adopts (c : Combination) : c.reportingAfter = c.parent := rfl

def explain (hypothetical : Int) (principal : Nat) (payment : Nat) : Finding :=
  ⟨decide (paymentResult hypothetical payment principal ≠ 0),
    [⟨s!"The payment recognizes {paymentResult hypothetical payment principal} (cents) of the pre-transition gain or loss.",
      "ITA 261(10)"⟩], []⟩

end Canteen.ITA.CurrencyTransitions
