import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Part VI.1 (sections 191.1, 191.2) and paragraph 110(1)(k): the tax on dividends on taxable preferred shares

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-191.1-191.2-110-1-k.txt`):

**191.1(1)** A taxable Canadian corporation pays, on taxable dividends (other than excluded dividends) paid in the year:
(i) on short-term preferred shares, beyond its dividend allowance, 40% (45% for years ending in 2010 or 2011, 50%
earlier); (ii) on other taxable preferred shares of classes for which a 191.2(1) election was made, 40% of what exceeds
the allowance left after (i); (iii) on other taxable preferred shares, 25% of what exceeds the allowance left after (i)
and (ii); plus 191.3(1)(d) amounts, less 191.3(1)(c) amounts. **(2)** The dividend allowance is $500,000 less the excess
of the taxable preferred share dividends paid in the preceding calendar year over $1,000,000; nil if associated with
another taxable Canadian corporation, unless allocated by agreement **(3)** (or by the Minister, **(5)**) out of the
group's total allowance **(4)**. **(6)** A year of less than 51 weeks prorates it by days over 365.

**191.2(1)** A corporation (not a financial intermediary or private holding corporation) may elect, for a class whose
terms require it, so that (ii) at 40% applies instead of (iii) at 25% (and the holders' Part IV.1 tax does not).

**110(1)(k)** The corporation deducts, in computing taxable income, its Part VI.1 tax times 3.5 (3.2 for years ending in
2010 or 2011, 3 earlier), so that the tax is in effect a prepayment of its corporate tax on that much income.

Excluded dividends (191(1): paid to holders with a substantial interest, and others) are left out by the caller;
191.3 (agreements to transfer liability to a related corporation) is in `ExcludedDividends`. Which shares are taxable
preferred shares is decided in `PreferredShareDefinitions`.
-/

namespace Canteen.ITA.PreferredShareTax

structure Facts where
  /-- The calendar year in which the taxation year ends. -/
  yearEnd : Nat
  /-- (i): taxable dividends (not excluded) paid on short-term preferred shares. -/
  shortTerm : Cents := 0
  /-- (ii): on other taxable preferred shares of elected classes. -/
  elected : Cents := 0
  /-- (iii): on other taxable preferred shares. -/
  notElected : Cents := 0
  /-- (2): taxable preferred share dividends paid in the preceding calendar year. -/
  priorYearDividends : Cents := 0
  /-- (2) to (5): associated with another taxable Canadian corporation, and the allowance allocated to it. -/
  associated : Bool := false
  allocated : Cents := 0
  /-- (6)(a): the days in the year, if under 51 weeks. -/
  shortYearDays : Option Nat := none
  deriving Repr, DecidableEq, Inhabited

/-- 191.1(2), (4): $500,000 less the excess of last year's dividends over $1,000,000. -/
def baseAllowance (priorYear : Cents) : Cents := 50000000 - (priorYear - 100000000)

/-- 191.1(2) to (6): the dividend allowance. -/
def allowance (f : Facts) : Cents :=
  let a := if f.associated then f.allocated else baseAllowance f.priorYearDividends
  match f.shortYearDays with
  | some d => if d < 357 then a * d / 365 else a
  | none => a

/-- (i): the rate on short-term preferred share dividends, in basis points. -/
def shortTermRate (yearEnd : Nat) : Nat := if yearEnd < 2010 then 5000 else if yearEnd < 2012 then 4500 else 4000

/-- 191.1(1)(a)(i) to (iii): the tax. -/
def tax (f : Facts) : Cents :=
  let a := allowance f
  let t1 := (f.shortTerm - a) * shortTermRate f.yearEnd / 10000
  let left1 := a - f.shortTerm
  let t2 := (f.elected - left1) * 4000 / 10000
  let left2 := left1 - f.elected
  let t3 := (f.notElected - left2) * 2500 / 10000
  t1 + t2 + t3

/-- 110(1)(k): the multiplier, in tenths. -/
def multiplierTenths (yearEnd : Nat) : Nat := if yearEnd < 2010 then 30 else if yearEnd < 2012 then 32 else 35

/-- 110(1)(k): the deduction in computing taxable income. -/
def deduction (f : Facts) : Cents := tax f * multiplierTenths f.yearEnd / 10

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨tax f > 0, [⟨s!"Dividends on taxable preferred shares beyond the {c (allowance f)} allowance: Part VI.1 tax of {c (tax f)}, " ++
      s!"and a deduction of {c (deduction f)} in computing taxable income.", "ITA 191.1(1), (2); 110(1)(k)"⟩], []⟩

/-! ## Truths -/

/-- The allowance is at most $500,000 (unassociated, full year). -/
theorem base_le (p : Cents) : baseAllowance p ≤ 50000000 := Nat.sub_le _ _

private theorem zeros (s e n a : Nat) (h : s + e + n ≤ a) : s - a = 0 ∧ e - (a - s) = 0 ∧ n - (a - s - e) = 0 := by omega

/-- Dividends within the allowance bear no tax. -/
theorem within_allowance (f : Facts) (h : f.shortTerm + f.elected + f.notElected ≤ allowance f) : tax f = 0 := by
  obtain ⟨h1, h2, h3⟩ := zeros _ _ _ _ h
  simp [tax, h1, h2, h3]

/-- After 2011, the deduction is 3.5 times the tax: at a 28% rate (38% less the 10% abatement), worth 98% of the tax,
less the general rate reduction. -/
theorem deduction_after_2011 (f : Facts) (h : 2012 ≤ f.yearEnd) : deduction f = tax f * 35 / 10 := by
  have h1 : ¬ f.yearEnd < 2010 := by omega
  have h2 : ¬ f.yearEnd < 2012 := by omega
  simp [deduction, multiplierTenths, h1, h2]

end Canteen.ITA.PreferredShareTax
