import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Date
import Canteen.ITA.S91.ForeignAccrualPropertyIncome

/-!
# 93.4: foreign accrual business income of CCPCs and substantive CCPCs

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-93.4.txt`):

**93.4(1) "foreign accrual business income" (FABI)** The part of an affiliate's foreign accrual property income from
amounts that would not be aggregate investment income if it were a CCPC with only Canadian-source income (business-type
income, such as investment business income), excluding amounts derived from payments deductible by a related CCPC or
substantive CCPC, personal services business, Canadian individual, or (against non-FABI FAPI) a related affiliate,
the loss designations being limited accordingly. **"FABI surplus"** The taxable surplus that would arise only from FABI
(for which a (2) election was made) and active business earnings, dividends from other affiliates counting only to the
extent of their own FABI surplus. **"underlying FABI surplus tax"** The underlying foreign tax applicable to it.

**(2)** A CCPC or substantive CCPC (or a partnership of corporations) that elects by its filing-due date computes its
91(4) deduction separately for the part of its 91(1) inclusion attributable to FABI (with the general relevant tax
factor of 4) and for the rest (with its own factor, 1.9). **(3)** On electing, a dividend from taxable surplus is
treated as from FABI surplus up to that surplus's pro rata share, and 113(1)(b), (c) apply to that part with the
underlying FABI surplus tax and the factor of 4, and to the rest with the other underlying foreign tax and its own
factor. **(4), (5)** Elections for years beginning before 2026 are timely if made by the filing-due date for the first
year beginning after 2025. **(6)** Once elected, the affiliate's tax-free surplus balance (Reg. 5905(5.5)(b)(i)) is the
lesser of the underlying FABI surplus tax times (4 − 1) and the FABI surplus, plus the lesser of the other underlying
foreign tax times (its factor − 1) and the other taxable surplus.

The affiliate's amounts (classified by source and payer), its surplus accounts and the foreign taxes are given. Relevant
tax factors are in tenths.
-/

namespace Canteen.ITA.ForeignAccrualBusinessIncome

open Canteen
open Canteen.ITA.ForeignAccrualPropertyIncome (factorTenths)

/-! ## Foreign accrual business income, (1) -/

/-- An amount in the affiliate's foreign accrual property income. -/
structure Component where
  amount : Cents
  /-- A loss (or allowable capital loss) rather than an income. -/
  loss : Bool := false
  /-- (a)(i): it would be aggregate investment income of a CCPC with Canadian-source income. -/
  aggregateInvestment : Bool := false
  /-- (a)(ii): derived from a payment deductible by a related CCPC, personal services business, individual or affiliate. -/
  relatedDeductiblePayment : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Component.qualifies (c : Component) : Bool := !c.aggregateInvestment && !c.relatedDeductiblePayment

/-- "foreign accrual business income": the qualifying incomes less losses, less the (b) loss designations (at most the
qualifying FAPI and the maximum designable). -/
def fabi (cs : List Component) (designable : Cents) : Cents :=
  let inc := ((cs.filter fun c => c.qualifies && !c.loss).map (·.amount)).sum
  let los := ((cs.filter fun c => c.qualifies && c.loss).map (·.amount)).sum
  (inc - los) - min (inc - los) designable

theorem fabi_le (cs : List Component) (d : Cents) :
    fabi cs d ≤ ((cs.filter fun c => c.qualifies && !c.loss).map (·.amount)).sum := by
  unfold fabi; simp only
  exact Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-! ## The 91(4) deduction, (2) -/

structure Inclusion where
  /-- The 91(1) inclusion, its part attributable to FABI, and the foreign accrual tax on each part. -/
  total : Cents
  fabiPart : Cents
  fabiTax : Cents
  otherTax : Cents
  /-- Deductions already taken in the 5 preceding years for each part. -/
  fabiPrior : Cents := 0
  otherPrior : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Inclusion.excess (i : Inclusion) : Cents := i.total - min i.fabiPart i.total

/-- (2)(a), (b)(i): the deduction for the FABI amount, at the general factor. -/
def fabiDeduction (i : Inclusion) : Cents :=
  min (i.fabiTax * factorTenths true / 10) (min i.fabiPart i.total - i.fabiPrior)

/-- (2)(b)(ii): the deduction for the excess amount, at the taxpayer's own factor. -/
def excessDeduction (i : Inclusion) : Cents := min (i.otherTax * factorTenths false / 10) (i.excess - i.otherPrior)

/-- (2): with the election, the two deductions; without it, one at the CCPC factor. -/
def deduction (elected : Bool) (i : Inclusion) : Cents :=
  if elected then fabiDeduction i + excessDeduction i
  else min ((i.fabiTax + i.otherTax) * factorTenths false / 10) (i.total - (i.fabiPrior + i.otherPrior))

private theorem nat_parts (a b f t : Nat) (ha : a ≤ min f t) (hb : b ≤ t - min f t) : a + b ≤ t := by omega

/-- The deduction never exceeds the inclusion. -/
theorem deduction_le (e : Bool) (i : Inclusion) : deduction e i ≤ i.total := by
  unfold deduction; split
  · exact nat_parts _ _ i.fabiPart i.total
      (Nat.le_trans (Nat.min_le_right _ _) (Nat.sub_le _ _))
      (Nat.le_trans (Nat.min_le_right _ _) (Nat.sub_le _ _))
  · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.sub_le _ _)

/-! ## Dividends, (3) -/

structure SurplusDividend where
  /-- The part prescribed to be paid from taxable surplus, and the whole dividend (Reg. 5900(1)(b)). -/
  taxableSurplusPart : Cents
  whole : Cents
  /-- The affiliate's FABI surplus, underlying FABI surplus tax and other underlying foreign tax applicable. -/
  fabiSurplus : Cents
  fabiSurplusTax : Cents
  otherTax : Cents
  /-- Withholding tax on each part. -/
  fabiWithholding : Cents := 0
  otherWithholding : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (3)(a): the FABI surplus dividend. -/
def fabiSurplusDividend (d : SurplusDividend) : Cents :=
  min d.taxableSurplusPart (if d.whole = 0 then 0 else d.fabiSurplus * d.taxableSurplusPart / d.whole)

/-- (3)(b), (c): the 113(1)(b) and (c) deductions on the two parts. -/
def dividendDeduction (elected : Bool) (d : SurplusDividend) : Cents :=
  if elected then
    let f := fabiSurplusDividend d
    let a : ForeignAccrualPropertyIncome.Dividend :=
      { taxable := f, taxableForeignTax := d.fabiSurplusTax, taxableWithholding := d.fabiWithholding,
        generalCorporation := true }
    let b : ForeignAccrualPropertyIncome.Dividend :=
      { taxable := d.taxableSurplusPart - f, taxableForeignTax := d.otherTax, taxableWithholding := d.otherWithholding,
        generalCorporation := false }
    a.paraB + a.paraC + b.paraB + b.paraC
  else
    let c : ForeignAccrualPropertyIncome.Dividend :=
      { taxable := d.taxableSurplusPart, taxableForeignTax := d.fabiSurplusTax + d.otherTax,
        taxableWithholding := d.fabiWithholding + d.otherWithholding, generalCorporation := false }
    c.paraB + c.paraC

/-! ## Timing, (4), (5) -/

/-- (4), (5): an election for a year beginning before 2026 is timely if made by the filing-due date for the first year
beginning after 2025 (or by the usual due date). -/
def timely (yearBegins filed usualDue dueFirstAfter2025 : Date) : Bool :=
  decide (filed.toDays ≤ usualDue.toDays)
    || (decide (yearBegins.year < 2026) && decide (filed.toDays ≤ dueFirstAfter2025.toDays))

/-! ## Tax-free surplus balance, (6) -/

/-- (6): Reg. 5905(5.5)(b)(i) as read: A + B. -/
def taxFreeSurplus (fabiSurplusTax fabiSurplus otherTax otherSurplus : Cents) (ownFactorTenths : Nat) : Cents :=
  min (fabiSurplusTax * (factorTenths true - 10) / 10) fabiSurplus
    + min (otherTax * (ownFactorTenths - 10) / 10) otherSurplus

def explain (i : Inclusion) : Finding :=
  ⟨decide (deduction false i < deduction true i),
    [⟨s!"91(4) deduction with the FABI election {formatCents (deduction true i)}, without {formatCents (deduction false i)}.",
      "ITA 93.4(2); 91(4)"⟩], []⟩

end Canteen.ITA.ForeignAccrualBusinessIncome
