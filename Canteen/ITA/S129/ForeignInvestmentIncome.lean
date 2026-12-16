import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S129.RefundableTax

/-!
# Aggregate and foreign investment income, the eligible portion, and the foreign tax credits in non-eligible RDTOH:
# 129(4)

*Income Tax Act*, as consolidated to 2026-10-29 ("foreign investment income" and "relevant factor" verbatim in
`statute/ITA-129-4-foreign-investment-income.txt`; the other definitions in
`statute/ITA-129-4-aggregate-investment-income.txt`, `statute/ITA-123.3-129-186-refundable-tax.txt` and
`statute/ITA-125-7-ccpc-248-1-substantive.txt`):

**129(4) "aggregate investment income"** is the total of (a) the eligible portion of taxable capital gains less that
of allowable capital losses and the 111(1)(b) deduction, and (b) income from property other than exempt income, 12(10.2)
amounts, the deductible part of dividends and income that is from property only because of 108(5)(a), less losses from
property. **"eligible portion"**: the part of a gain or loss that cannot reasonably be regarded as having accrued while
the property (or one it was substituted for) belonged to a corporation other than a CCPC, a substantive CCPC, an
investment corporation, a mortgage investment corporation or a mutual fund corporation, unless it was 89(1) designated
property. **"income or loss"** from property (a) includes a specified investment business carried on in Canada (other
than its foreign-source income). **"foreign investment income"** is aggregate investment income with (a) every
Canadian-source amount nil, (b) no 111(1)(b) deduction, and (c) without (a) of "income or loss".

**"non-eligible refundable dividend tax on hand"** (a), for a corporation that was a CCPC throughout the year or a
substantive CCPC at any time in it, is the least of (i) A − B: A 30⅔% of aggregate investment income, B the excess of
the 126(1) credit over 8% of foreign investment income; (ii) 30⅔% of taxable income over the total of the small
business amount (125(1)(a) to (c)), 100/38⅔ of the 126(1) credit, and the 126(2) credit times the 248(1) relevant
factor; and (iii) Part I tax. **248(1) "relevant factor"** is 3 for years ending before 2010, and after 2009 1 / (A −
B): A the 123(1)(a) rate (38%), B the 123.4 general rate reduction percentage.

`RefundableTax` takes foreign tax credits as nil and the gains as wholly eligible; this computes (a) with both. Each
item's source, kind and excluded part are given; the general rate reduction percentage is in hundredths of a percent.
30⅔% is 92/300 and 100/38⅔ is 300/116; each product is rounded down to the cent.
-/

namespace Canteen.ITA.ForeignInvestmentIncome

open Canteen
open Canteen.ITA.RefundableTax (frac)

inductive Kind where
  | taxableGain
  | allowableLoss
  | propertyIncome
  | propertyLoss
  deriving Repr, DecidableEq, Inhabited

structure Item where
  description : String := ""
  kind : Kind
  amount : Cents
  /-- For a gain or loss, the part accrued outside a CCPC, substantive CCPC, investment, mortgage investment or mutual
  fund corporation (other than designated property); for income, the part that is exempt, 12(10.2), a deductible
  dividend or 108(5)(a) income. -/
  excluded : Cents := 0
  /-- From a source in Canada. -/
  canadian : Bool := true
  /-- Income or loss from a specified investment business carried on in Canada, counted only by (a) of "income or
  loss". -/
  sib : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- The eligible portion, or the income counted. -/
def Item.counted (i : Item) : Cents := i.amount - i.excluded

def total (items : List Item) (k : Kind) : Cents :=
  ((items.filter (·.kind == k)).map Item.counted).sum

/-- The definition's formula: (a) gains over losses and the 111(1)(b) deduction, plus (b) income, less losses. -/
def formula (items : List Item) (netCapitalLossDeduction : Cents) : Cents :=
  total items .taxableGain - (total items .allowableLoss + netCapitalLossDeduction) + total items .propertyIncome -
    total items .propertyLoss

def aggregateInvestmentIncome (items : List Item) (netCapitalLossDeduction : Cents) : Cents :=
  formula items netCapitalLossDeduction

/-- (a) Canadian-source amounts nil, (b) no 111(1)(b) deduction, (c) no specified investment business. -/
def foreignInvestmentIncome (items : List Item) : Cents :=
  formula (items.filter (fun i => !i.canadian && !i.sib)) 0

/-- 248(1) "relevant factor", applied to an amount: x / (38% − B), or 3x before 2010. -/
def relevantFactorTimes (x : Cents) (endsAfter2009 : Bool) (grrBp : Nat) : Cents :=
  if !endsAfter2009 then 3 * x else if grrBp ≥ 3800 then 0 else x * 10000 / (3800 - grrBp)

structure Facts where
  /-- CCPC throughout the year, or a substantive CCPC at any time in it. -/
  ccpcThroughout : Bool := true
  substantiveCcpc : Bool := false
  items : List Item
  netCapitalLossDeduction : Cents := 0
  taxableIncome : Cents
  /-- The least of 125(1)(a) to (c). -/
  smallBusinessAmount : Cents := 0
  /-- Part I tax for the year. -/
  partITax : Cents
  /-- The 126(1) and 126(2) deductions. -/
  nonBusinessCredit : Cents := 0
  businessCredit : Cents := 0
  endsAfter2009 : Bool := true
  /-- The general rate reduction percentage, in hundredths of a percent. -/
  grrBp : Nat := 1300
  deriving Repr, DecidableEq, Inhabited

def Facts.aii (f : Facts) : Cents := aggregateInvestmentIncome f.items f.netCapitalLossDeduction
def Facts.fii (f : Facts) : Cents := foreignInvestmentIncome f.items

/-- (a)(i): A − B. -/
def Facts.i (f : Facts) : Cents := frac f.aii 92 - (f.nonBusinessCredit - f.fii * 8 / 100)

/-- (a)(ii). -/
def Facts.ii (f : Facts) : Cents :=
  frac (f.taxableIncome - (f.smallBusinessAmount + f.nonBusinessCredit * 300 / 116 +
    relevantFactorTimes f.businessCredit f.endsAfter2009 f.grrBp)) 92

def Facts.eligible (f : Facts) : Bool := f.ccpcThroughout || f.substantiveCcpc

/-- Paragraph (a) of "non-eligible refundable dividend tax on hand". -/
def Facts.paragraphA (f : Facts) : Cents := if f.eligible then min f.i (min f.ii f.partITax) else 0

/-! ## Truths -/

/-- With no foreign tax credits, (a) is the formula `RefundableTax` uses. -/
theorem no_credits (f : Facts) (h1 : f.nonBusinessCredit = 0) (h2 : f.businessCredit = 0) (he : f.eligible = true) :
    f.paragraphA = min (frac f.aii 92) (min (frac (f.taxableIncome - f.smallBusinessAmount) 92) f.partITax) := by
  simp [Facts.paragraphA, Facts.i, Facts.ii, relevantFactorTimes, h1, h2, he]

theorem fii_no_canadian (items : List Item) (h : ∀ i ∈ items, i.canadian = true) :
    foreignInvestmentIncome items = 0 := by
  have : items.filter (fun i => !i.canadian && !i.sib) = [] := List.filter_eq_nil_iff.mpr (by simp_all)
  simp [foreignInvestmentIncome, this, formula, total]

theorem not_eligible_nil (f : Facts) (h : f.eligible = false) : f.paragraphA = 0 := by simp [Facts.paragraphA, h]

theorem paragraphA_le_tax (f : Facts) : f.paragraphA ≤ f.partITax := by
  unfold Facts.paragraphA; split
  · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_right _ _)
  · exact Nat.zero_le _

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨decide (0 < f.paragraphA),
    [⟨s!"Aggregate investment income {c f.aii} (foreign {c f.fii}); the least of {c f.i}, {c f.ii} and " ++
      s!"{c f.partITax} is {c f.paragraphA}.", "ITA 129(4) non-eligible refundable dividend tax on hand (a)"⟩], []⟩

end Canteen.ITA.ForeignInvestmentIncome
