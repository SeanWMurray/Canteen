import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Derivative forward agreements: 248(1) "derivative forward agreement", 12(1)(z.7), 20(1)(xx), 53(1)(s), (t),
# 53(2)(w), (x)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-248-1-dfa-12-1-z.7-20-1-xx-53.txt`):

**248(1) "derivative forward agreement"** An agreement to purchase or sell a capital property, (a) with a term (or a
series of agreements with a term) over 180 days, where (b) for a purchase, the difference between the value delivered
and the price paid is attributable in part to an underlying interest other than (i) the property's own revenue, income,
cash flow or change in value (unless the property is a Canadian security or a partnership interest deriving value from
one, it is bought from a tax-indifferent investor or a financial institution, and one of the main purposes of the series
is to make a capital gain on the security attributable to interest, dividends or trust income it pays over the term),
(ii) currency movements against the price's currency, or (iii) a currency purchase hedging capital property; or (c) for
a sale, (i) the difference between the sale price and the property's value when the agreement is made is attributable in
part to an underlying interest other than the property's own returns, the currency of the price or a currency hedge, and
(ii) the agreement is part of an arrangement eliminating (counting non-arm's length parties' agreements as the
taxpayer's) most of the taxpayer's risk of loss and opportunity for gain on the property for more than 180 days.

**12(1)(z.7)** Income includes, (i) on an acquisition under such an agreement, the part of the excess of the property's
value when acquired over its cost, and (ii) on a disposition, the part of the excess of the proceeds over its value when
the agreement was made, attributable to the other underlying interest. **20(1)(xx)** A deduction of A − B: A the lesser
of (i) the total of the parts, attributable to the other underlying interest, of the excess of cost over value on
acquisitions and of value when made over proceeds on dispositions, in the year or earlier, and (ii) where final
settlement is in the year and the deduction is not one of the main reasons for the agreement, that same total, and
otherwise the total of the 12(1)(z.7) inclusions for the year and earlier; B the deductions for earlier years.
**53(1)(s), (t), 53(2)(w), (x)** The 12(1)(z.7) inclusions are added to the property's adjusted cost base, and the
20(1)(xx) deductions subtracted, whether it was acquired or disposed of under the agreement.

The agreement's terms, the underlying interests the differences are attributable to, the purposes and the attributable
parts are given; the deductions of earlier years are taken in full.
-/

namespace Canteen.ITA.DerivativeForwards

open Canteen

/-! ## The definition -/

structure Agreement where
  purchase : Bool
  capitalProperty : Bool := true
  /-- (a): the agreement's term, or that of the series it is part of, in days. -/
  termDays : Nat
  seriesTermDays : Nat := 0
  /-- (b), (c)(i): the difference is attributable in part to an underlying interest other than the property's own
  returns, the price's currency, or a currency hedge of capital property. -/
  otherUnderlying : Bool
  /-- (b)(i)(A) to (C): a Canadian security (or a partnership interest deriving value from one), bought from a
  tax-indifferent investor or a financial institution, with a main purpose of turning its interest, dividends or
  trust income into capital gain. Then its own returns count as another underlying interest. -/
  canadianSecurity : Bool := false
  fromTaxIndifferentOrFI : Bool := false
  incomeConversionPurpose : Bool := false
  /-- (c)(ii): part of an arrangement eliminating most of the risk of loss and opportunity for gain for over 180
  days. -/
  eliminatesRisk : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Agreement.longTerm (a : Agreement) : Bool := decide (180 < a.termDays) || decide (180 < a.seriesTermDays)

def Agreement.conversion (a : Agreement) : Bool :=
  a.canadianSecurity && a.fromTaxIndifferentOrFI && a.incomeConversionPurpose

def Agreement.isDfa (a : Agreement) : Bool :=
  a.capitalProperty && a.longTerm &&
    (if a.purchase then a.otherUnderlying || a.conversion else a.otherUnderlying && a.eliminatesRisk)

/-! ## Inclusions and deductions -/

/-- A (partial) settlement: an acquisition or disposition in a year. For an acquisition, `value` is the property's value
when acquired and `price` its cost; for a disposition, `value` its value when the agreement was made and `price` the
proceeds. `attributable` is the part of the difference attributable to the other underlying interest, at most the
difference. -/
structure Settlement where
  year : Nat
  acquisition : Bool
  value : Cents
  price : Cents
  attributable : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 12(1)(z.7)(i), (ii): the gain part. -/
def Settlement.gain (s : Settlement) : Cents :=
  if s.acquisition then min s.attributable (s.value - s.price) else min s.attributable (s.price - s.value)

/-- 20(1)(xx)(A)(i)(A), (B): the loss part. -/
def Settlement.loss (s : Settlement) : Cents :=
  if s.acquisition then min s.attributable (s.price - s.value) else min s.attributable (s.value - s.price)

structure Facts where
  agreement : Agreement
  settlements : List Settlement
  startYear : Nat
  finalSettlementYear : Option Nat := none
  /-- (xx)(ii)(A): one of the main reasons for the agreement is the deduction. -/
  deductionPurpose : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Facts.upTo (f : Facts) (y : Nat) : List Settlement := f.settlements.filter (·.year ≤ y)

/-- 12(1)(z.7) for the year. -/
def Facts.inclusion (f : Facts) (y : Nat) : Cents :=
  if f.agreement.isDfa then ((f.settlements.filter (·.year = y)).map (·.gain)).sum else 0

/-- (xx): A for a year. -/
def Facts.a (f : Facts) (y : Nat) : Cents :=
  if !f.agreement.isDfa then 0
  else
    let losses := ((f.upTo y).map (·.loss)).sum
    let cap := if f.finalSettlementYear = some y && !f.deductionPurpose then losses
      else ((f.upTo y).map (·.gain)).sum
    min losses cap

/-- B: the deductions for the years before, each taken in full (so their total is the largest A of those years). -/
def Facts.b (f : Facts) (y : Nat) : Cents :=
  ((List.range (y - f.startYear)).map (fun i => f.a (f.startYear + i))).foldl max 0

/-- 20(1)(xx) for the year. -/
def Facts.deduction (f : Facts) (y : Nat) : Cents := f.a y - f.b y

/-- 53(1)(s), (t), 53(2)(w), (x): the adjustment to the property's adjusted cost base, through the given year (one
property under the agreement). -/
def Facts.acbAdjustment (f : Facts) (y : Nat) : Int :=
  let years := (List.range (y + 1 - f.startYear)).map (f.startYear + ·)
  ((years.map f.inclusion).sum : Int) - ((years.map f.deduction).sum : Int)

/-! ## Truths -/

theorem short_not_dfa (a : Agreement) (h1 : a.termDays ≤ 180) (h2 : a.seriesTermDays ≤ 180) : a.isDfa = false := by
  simp [Agreement.isDfa, Agreement.longTerm, Nat.not_lt.mpr h1, Nat.not_lt.mpr h2]

theorem sale_needs_risk (a : Agreement) (h1 : a.purchase = false) (h2 : a.eliminatesRisk = false) :
    a.isDfa = false := by
  simp [Agreement.isDfa, h1, h2]

theorem gain_le (s : Settlement) : s.gain ≤ s.attributable := by
  unfold Settlement.gain; split <;> exact Nat.min_le_left _ _

theorem a_le_losses (f : Facts) (y : Nat) : f.a y ≤ ((f.upTo y).map (·.loss)).sum := by
  unfold Facts.a; split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

def explain (f : Facts) (y : Nat) : Finding :=
  ⟨f.agreement.isDfa,
    [⟨s!"A derivative forward agreement: {formatCents (f.inclusion y)} included and {formatCents (f.deduction y)} " ++
      s!"deducted in {y}.", "ITA 248(1) \"derivative forward agreement\"; 12(1)(z.7); 20(1)(xx)"⟩], []⟩

end Canteen.ITA.DerivativeForwards
