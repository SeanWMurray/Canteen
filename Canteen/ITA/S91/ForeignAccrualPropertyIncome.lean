import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Foreign accrual property income: 95(1), 91(1), (4), (5), 92(1) and 113(1)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-91-92-95-113-fapi.txt`):

**95(1) "foreign accrual property income"** (A + A.1 + A.2 + B + C) − (D + E + F + F.1 + G + H): A the affiliate's income
from property and from businesses other than active businesses (less certain intra-group, same-country and 112-type
dividends); A.1 twice its 80(13) amounts; A.2 last year's G; B its taxable capital gains from dispositions of property
other than excluded property (accrued after 1975); C the 94.1 amount; D its losses from property and non-active
businesses; E the lesser of its allowable capital losses from such dispositions and the taxable capital gains in B; F
the prescribed amount (its foreign accrual property losses of other years); F.1 the lesser of the prescribed amount
(foreign accrual capital losses) and the B gains over E; G the excess of A.1 and A.2 over D to F.1 (carried to the next
year); H a partnership dividend adjustment. **"relevant tax factor"** 1 ÷ (38% − the general rate reduction, 13%) = 4
for a corporation other than a CCPC, otherwise 1.9.

**91(1)** A taxpayer resident in Canada includes, for each share of a controlled foreign affiliate, the share's
participating percentage of the affiliate's foreign accrual property income for each of its years ending in the
taxpayer's year. **91(4)** It deducts the lesser of the foreign accrual tax applicable to the amount included (not
deducted before) times its relevant tax factor, and the amount included less what was deducted for it in the 5
preceding years. **91(5)** A dividend from a controlled foreign affiliate's taxable surplus is deductible, beyond the
113(1)(b) deduction, up to the share's 92(1)(a) additions over its 92(1)(b) deductions. **92(1)** The share's adjusted
cost base is increased by 91(1) amounts and reduced by 91(4) and (5) deductions.

**113(1)** A corporation resident in Canada deducts, from a foreign affiliate's dividend, (a) the part paid from exempt
surplus; (a.1) half of the part from hybrid surplus, plus the lesser of that half and the foreign tax on it times (the
relevant tax factor − ½) and the withholding tax on it times the factor; (b) the lesser of the part from taxable surplus
and the foreign tax on it times (the factor − 1); (c) the lesser of the withholding tax on that part times the factor
and the rest of it; (d) the part from pre-acquisition surplus.

The affiliate's amounts, the participating percentage (computed in `ParticipatingPercentage`), the foreign taxes and
the surplus parts of a dividend (prescribed by Part LIX of the Regulations) are given. The relevant tax factor is kept in tenths (40 or 19). Products are
rounded down to the cent.
-/

namespace Canteen.ITA.ForeignAccrualPropertyIncome

/-- "relevant tax factor", in tenths: 4 for a corporation (other than a CCPC or substantive CCPC), otherwise 1.9. -/
def factorTenths (generalCorporation : Bool) : Nat := if generalCorporation then 40 else 19

/-! ## The affiliate's FAPI, 95(1) -/

structure Affiliate where
  /-- A: income from property, non-active businesses and non-qualifying businesses (after the exclusions). -/
  propertyIncome : Cents
  /-- A.1: the 80(13) amounts (before doubling); A.2: G of the preceding year. -/
  forgiveness : Cents := 0
  priorG : Cents := 0
  /-- B: taxable capital gains from dispositions of non-excluded property (with other income not in A). -/
  taxableGains : Cents := 0
  /-- C: the 94.1 amount. -/
  offshoreInvestment : Cents := 0
  /-- D: losses from property and non-active businesses. -/
  losses : Cents := 0
  /-- E (a): allowable capital losses from dispositions of non-excluded property. -/
  allowableCapitalLosses : Cents := 0
  /-- F, F.1 (a): the prescribed amounts (Reg. 5903, 5903.1): foreign accrual property losses and capital losses
  claimed. -/
  priorLosses : Cents := 0
  priorCapitalLosses : Cents := 0
  /-- H. -/
  partnershipDividends : Cents := 0
  deriving Repr, DecidableEq, Inhabited

namespace Affiliate

def a1 (x : Affiliate) : Cents := 2 * x.forgiveness

/-- E. -/
def e (x : Affiliate) : Cents := min x.allowableCapitalLosses x.taxableGains

/-- F.1. -/
def f1 (x : Affiliate) : Cents := min x.priorCapitalLosses (x.taxableGains - x.e)

/-- G: carried to the next year as A.2. -/
def g (x : Affiliate) : Cents := (x.a1 + x.priorG) - (x.losses + x.e + x.priorLosses + x.f1)

/-- "foreign accrual property income". -/
def fapi (x : Affiliate) : Cents :=
  (x.propertyIncome + x.a1 + x.priorG + x.taxableGains + x.offshoreInvestment) -
    (x.losses + x.e + x.priorLosses + x.f1 + x.g + x.partnershipDividends)

end Affiliate

/-! ## The shareholder, 91 and 92 -/

structure Holding where
  /-- The share's participating percentage, in basis points. -/
  participatingBp : Nat
  /-- The taxpayer is a corporation other than a CCPC (relevant tax factor 4). -/
  generalCorporation : Bool := true
  /-- 91(4): the foreign accrual tax applicable to the amount included, and deductions already taken for it in the 5
  preceding years. -/
  foreignAccrualTax : Cents := 0
  priorDeductions : Cents := 0
  /-- The share's adjusted cost base before. -/
  adjustedCostBase : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 91(1): the amount included. -/
def inclusion (x : Affiliate) (h : Holding) : Cents := x.fapi * h.participatingBp / 10000

/-- 91(4): the foreign tax deduction. -/
def foreignTaxDeduction (x : Affiliate) (h : Holding) : Cents :=
  min (h.foreignAccrualTax * factorTenths h.generalCorporation / 10) (inclusion x h - h.priorDeductions)

/-- The net income from the share. -/
def net (x : Affiliate) (h : Holding) : Cents := inclusion x h - foreignTaxDeduction x h

/-- 92(1): the share's adjusted cost base after the inclusion and deduction. -/
def adjustedCostBase (x : Affiliate) (h : Holding) : Cents := h.adjustedCostBase + inclusion x h - foreignTaxDeduction x h

/-! ## Dividends, 113(1) and 91(5) -/

structure Dividend where
  exempt : Cents := 0
  hybrid : Cents := 0
  taxable : Cents := 0
  preAcquisition : Cents := 0
  /-- The foreign tax prescribed to be applicable to the hybrid and taxable parts, and the withholding (non-business
  income) tax on each. -/
  hybridForeignTax : Cents := 0
  hybridWithholding : Cents := 0
  taxableForeignTax : Cents := 0
  taxableWithholding : Cents := 0
  generalCorporation : Bool := true
  deriving Repr, DecidableEq, Inhabited

namespace Dividend

def total (d : Dividend) : Cents := d.exempt + d.hybrid + d.taxable + d.preAcquisition

def rtf (d : Dividend) : Nat := factorTenths d.generalCorporation

/-- 113(1)(a.1). -/
def paraA1 (d : Dividend) : Cents :=
  d.hybrid / 2 + min (d.hybridForeignTax * (d.rtf - 5) / 10 + d.hybridWithholding * d.rtf / 10) (d.hybrid / 2)

/-- 113(1)(b). -/
def paraB (d : Dividend) : Cents := min (d.taxableForeignTax * (d.rtf - 10) / 10) d.taxable

/-- 113(1)(c). -/
def paraC (d : Dividend) : Cents := min (d.taxableWithholding * d.rtf / 10) (d.taxable - d.paraB)

/-- 113(1): the deduction. -/
def deduction (d : Dividend) : Cents := d.exempt + d.paraA1 + d.paraB + d.paraC + d.preAcquisition

/-- 91(5): for a dividend from taxable surplus of a former controlled foreign affiliate whose FAPI was taxed: up to the
share's net 92(1)(a) additions over (b) deductions. -/
def previouslyTaxed (d : Dividend) (netAdditions : Cents) : Cents := min (d.taxable - d.paraB) netAdditions

end Dividend

def explain (x : Affiliate) (h : Holding) : Finding :=
  let c := formatCents
  ⟨net x h > 0, [
    ⟨s!"Foreign accrual property income {c x.fapi}; at a {h.participatingBp / 100}% participating percentage, {c (inclusion x h)}.",
      "ITA 95(1); 91(1)"⟩,
    ⟨s!"Less foreign accrual tax times the relevant tax factor: {c (foreignTaxDeduction x h)}.", "ITA 91(4)"⟩,
    ⟨s!"The share's adjusted cost base becomes {c (adjustedCostBase x h)}.", "ITA 92(1)"⟩], []⟩

/-! ## Truths -/

/-- 91(4): the deduction never exceeds the amount included. -/
theorem deduction_le (x : Affiliate) (h : Holding) : foreignTaxDeduction x h ≤ inclusion x h :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.sub_le _ _)

/-- E: capital losses offset only the gains in B. -/
theorem e_le (x : Affiliate) : x.e ≤ x.taxableGains := Nat.min_le_right _ _

/-- 91(4): for a general corporation, foreign tax of a quarter of the inclusion wipes it out (38% − 13% = 25%). -/
theorem quarter_taxed (x : Affiliate) (h : Holding) (hg : h.generalCorporation = true) (hp : h.priorDeductions = 0)
    (ht : inclusion x h ≤ 4 * h.foreignAccrualTax) : net x h = 0 := by
  have : h.foreignAccrualTax * 40 / 10 = 4 * h.foreignAccrualTax := by
    rw [show h.foreignAccrualTax * 40 = (4 * h.foreignAccrualTax) * 10 by rw [Nat.mul_comm 4, Nat.mul_assoc]]
    exact Nat.mul_div_cancel _ (by decide)
  simp only [net, foreignTaxDeduction, factorTenths, hg, ite_true, hp, Nat.sub_zero, this, Nat.min_eq_right ht, Nat.sub_self]

/-- 113(1)(a): a dividend wholly from exempt surplus is wholly deductible. -/
theorem exempt_whole (d : Dividend) (h : d.hybrid = 0) (ht : d.taxable = 0) (hp : d.preAcquisition = 0) :
    d.deduction = d.total := by
  simp [Dividend.deduction, Dividend.total, Dividend.paraA1, Dividend.paraB, Dividend.paraC, h, ht, hp]

/-- 113(1)(b), (c): never more than the taxable surplus part. -/
theorem taxable_le (d : Dividend) : d.paraB + d.paraC ≤ d.taxable := by
  have hb : d.paraB ≤ d.taxable := Nat.min_le_right _ _
  have hc : d.paraC ≤ d.taxable - d.paraB := Nat.min_le_right _ _
  exact Nat.le_trans (Nat.add_le_add_left hc _) (Nat.le_of_eq (Nat.add_sub_cancel' hb))

end Canteen.ITA.ForeignAccrualPropertyIncome
