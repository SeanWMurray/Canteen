import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 261: reporting in a functional currency

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-261-1-9.txt`):

**261(2)** Canadian tax results are computed in Canadian currency, each foreign amount converted at the Bank of Canada
spot rate for the day it arose. **(3)** A corporation resident in Canada throughout the year (not an investment, mortgage
investment or mutual fund corporation) may elect, within 60 days after the first day of a year, to compute them in its
*functional currency*: a *qualifying currency* (US dollar, euro, pound, yen, Australian dollar, or a prescribed one) that
is the primary currency of its books throughout the year; only once. **(4)** A revocation applies from the first year
beginning at least six months after it is filed. **(5)** Then (a) its results are computed in that currency, (b) the
Act's dollar amounts are converted at the spot rate for the first day of each year, and (c) other currencies are
converted at the spot rate for the day the amount arose. **(7)** Its tax attributes from Canadian-dollar years (losses,
credits, costs, adjustments to adjusted cost base, pools, reserves, paid-up capital and the like) are converted at the
spot rate for the last day of its last Canadian currency year; **(8)** so are its pre-transition debts, **(9)** which are
deemed issued just before the first functional currency year, so earlier currency fluctuations give no gain or loss.

Exchange rates are given in millionths (units of the target currency per unit of the source, × 1,000,000). Amounts are
in cents of their currency and conversions are rounded down. Dates are (year, month, day).
-/

namespace Canteen.ITA.FunctionalCurrency

inductive Currency where
  | cad
  | usd
  | eur
  | gbp
  | jpy
  | aud
  | other (name : String) (prescribed : Bool)
  deriving Repr, DecidableEq, Inhabited

/-- 261(1) "qualifying currency". -/
def Currency.qualifying : Currency → Bool
  | .usd | .eur | .gbp | .jpy | .aud => true
  | .other _ prescribed => prescribed
  | .cad => false

/-- 261(1) "functional currency": a qualifying currency that is the primary currency of the books throughout the year. -/
def functional (c : Currency) (primaryThroughout : Bool) : Bool := c.qualifying && primaryThroughout

/-- An exchange rate, in millionths. -/
abbrev Rate := Nat

/-- 261(2)(b), (5)(c): converting an amount at a spot rate. -/
def convert (amount : Cents) (rate : Rate) : Cents := amount * rate / 1000000

/-! ## The election, 261(3), (4) -/

structure Taxpayer where
  residentCorporationThroughout : Bool
  /-- An investment corporation, a mortgage investment corporation or a mutual fund corporation. -/
  excludedCorporation : Bool := false
  /-- Days after the first day of the year the election was filed. -/
  electionDay : Nat
  /-- (c): a functional currency for the first year the election would apply to. -/
  functionalCurrency : Bool
  /-- (d): an election filed before. -/
  electedBefore : Bool := false
  /-- (e): a revocation applies to the year. -/
  revoked : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 261(3): subsection (5) applies. -/
def Taxpayer.applies (t : Taxpayer) : Bool :=
  t.residentCorporationThroughout && !t.excludedCorporation && decide (t.electionDay ≤ 60) && t.functionalCurrency &&
    !t.electedBefore && !t.revoked

def monthDays (y m : Nat) : Nat :=
  if m = 2 then (if y % 4 = 0 && (y % 100 ≠ 0 || y % 400 = 0) then 29 else 28)
  else if m = 4 || m = 6 || m = 9 || m = 11 then 30 else 31

/-- Six months after a date (the same day of the month, or the month's last day if shorter). -/
def sixMonthsAfter (date : Nat × Nat × Nat) : Nat × Nat × Nat :=
  if date.2.1 + 6 > 12 then (date.1 + 1, date.2.1 + 6 - 12, min date.2.2 (monthDays (date.1 + 1) (date.2.1 + 6 - 12)))
  else (date.1, date.2.1 + 6, min date.2.2 (monthDays date.1 (date.2.1 + 6)))

/-- A date's position (lexicographic for real dates: months up to 12, days up to 31). -/
def key (a : Nat × Nat × Nat) : Nat := (a.1 * 13 + a.2.1) * 32 + a.2.2

def before (a b : Nat × Nat × Nat) : Bool := decide (key a < key b)

/-- 261(4): a revocation filed on `filed` applies to a year beginning on `yearStart`. -/
def revocationApplies (filed yearStart : Nat × Nat × Nat) : Bool := !before yearStart (sixMonthsAfter filed)

/-! ## In a functional currency year, 261(5), (7) to (9) -/

/-- 261(5)(b): a dollar amount in the Act (not a penalty or fine), converted at the spot rate for the year's first day. -/
def dollarAmount (canadian : Cents) (firstDayRate : Rate) : Cents := convert canadian firstDayRate

/-- 261(7): the attributes from Canadian currency years, converted at the spot rate for the last day of the last
Canadian currency year. -/
def transition (attributes : List Cents) (lastDayRate : Rate) : List Cents := attributes.map (convert · lastDayRate)

/-- 261(8), (9): a pre-transition debt's foreign exchange gain (if positive) on repayment: its principal at the
transition (converted at the last-day rate) less the functional currency cost of repaying it (converted at the rate on
repayment). Earlier fluctuation is ignored. -/
def debtGain (principal : Cents) (lastDayRate repaymentRate : Rate) : Int :=
  (convert principal lastDayRate : Int) - convert principal repaymentRate

def explain (t : Taxpayer) : Finding :=
  ⟨t.applies, [⟨if t.applies then "Its Canadian tax results are computed in its functional currency."
      else "Canadian currency is used.", "ITA 261(2), (3), (5)"⟩], []⟩

/-! ## Truths -/

/-- Canadian currency is never a functional currency. -/
theorem cad_not_functional (p : Bool) : functional .cad p = false := rfl

/-- At par, conversion changes nothing. -/
theorem par (a : Cents) : convert a 1000000 = a := by simp [convert]

/-- 261(3)(b): an election filed more than 60 days into the year does not apply to it. -/
theorem late_election (t : Taxpayer) (h : 60 < t.electionDay) : t.applies = false := by
  simp [Taxpayer.applies]; intros; omega

/-- 261(9): repaid at the transition rate, a pre-transition debt has no gain or loss. -/
theorem no_pre_transition_gain (p : Cents) (r : Rate) : debtGain p r r = 0 := by simp [debtGain]

/-- 261(4): a revocation never applies to a year beginning before it was filed. -/
theorem not_retroactive (filed start : Nat × Nat × Nat) (hm : filed.2.1 ≤ 12) (hd : filed.2.2 ≤ 31)
    (h : before start filed = true) : revocationApplies filed start = false := by
  simp only [revocationApplies, before, decide_eq_true_eq, Bool.not_eq_false'] at *
  unfold sixMonthsAfter key at *
  by_cases hc : filed.2.1 + 6 > 12 <;> simp only [hc, ite_true, ite_false] <;> omega

end Canteen.ITA.FunctionalCurrency
