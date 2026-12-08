import Canteen.ITA.S123.CorporateRates
import Canteen.ITA.S219.BranchTax

/-!
# A non-resident corporation's rent from Canadian real property: Part XIII or the 216(1) election, with branch tax

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-216-1-8-corporations.txt`):

**212(1)(d)** A non-resident pays 25% of rent for the use of property in Canada, on the gross amount. **216(1)** A
non-resident paid rent on real property in Canada may file a Part I return for the year within two years after its end
(or six months, if it filed a 216(4) undertaking), and then pays Part I tax, in lieu of Part XIII tax on the rent, as
though (a) resident, (b) its income from the property (and its share of a partnership's) were its only income, (c)
entitled to no deductions in computing taxable income, and (d) entitled to no 118 to 118.9 credits. **216(8)** No
deduction is made that Part I does not otherwise allow non-residents. **123(1)**, **123.4(2)** The corporation pays 38%
less the 13% general rate reduction. **124(1)** The 10% abatement is only for taxable income earned in a province, and
a corporation with no permanent establishment in Canada earns none. **219(1)** A non-resident corporation also pays
branch tax: 25% (or the treaty rate, after any treaty exemption) of its taxable income less its Part I tax.

The corporation is not a Canadian-controlled private corporation, has no permanent establishment in a province (so the
federal rate is 25%), and carries on no business in Canada (so no 219(1)(j) investment allowance). The net income from
the properties (rent less expenses and capital cost allowance) is given, and is its taxable income by (c): losses of
other years are not deducted. The branch tax base is taken as that taxable income. The Part I and Part XIV computations
are `CorporateRates` and `BranchTax`; an individual's election is `RentalElection`. Provincial tax is not encoded.
-/

namespace Canteen.ITA.CorporateRentalElection

open Canteen Canteen.ITA

structure Facts where
  grossRent : Cents
  /-- 216(1)(b), (c): the net income from the properties, which is the taxable income. -/
  netIncome : Cents
  /-- 212(1)(d): the Part XIII rate (25, or a treaty rate). -/
  partXIIIRate : Nat := 25
  /-- 216(1), (4): months after the year end the return was filed, and whether a 216(4) undertaking was filed. -/
  monthsAfterYearEnd : Nat := 0
  undertaking : Bool := false
  /-- 219(1): the branch tax rate in basis points (2,500, or a treaty rate) and any treaty exemption. -/
  branchRateBp : Nat := 2500
  treatyExemption : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 212(1)(d): Part XIII tax on the gross rent. -/
def partXIII (f : Facts) : Cents := f.grossRent * min 25 f.partXIIIRate / 100

/-- 216(1), (4): the return is filed in time. -/
def timely (f : Facts) : Bool := decide (f.monthsAfterYearEnd ≤ if f.undertaking then 6 else 24)

/-- 123(1), 123.4(2), 124(1): Part I tax, with nothing earned in a province. -/
def partI (f : Facts) : Cents :=
  CorporateRates.tax { taxableIncome := f.netIncome, provincialIncome := some 0, ccpc := false }

/-- 219(1): the branch tax, the Part I tax being deducted under (h). -/
def branch (f : Facts) : Cents :=
  BranchTax.tax { taxableIncomeEarnedInCanada := f.netIncome, taxes := partI f, carryingOnAtYearEnd := false,
                  rateBp := f.branchRateBp, treatyExemption := f.treatyExemption }

/-- 216(1): the tax on electing. -/
def electedTax (f : Facts) : Cents := partI f + branch f

/-- The tax payable: the elected tax if the return is in time, otherwise Part XIII on the gross rent. -/
def tax (f : Facts) : Cents := if timely f then electedTax f else partXIII f

/-- What electing saves (negative if it costs). -/
def saving (f : Facts) : Int := (partXIII f : Int) - (electedTax f : Int)

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨timely f && saving f > 0, [
    ⟨s!"Without electing, Part XIII tax at {min 25 f.partXIIIRate}% of the gross rent of {c f.grossRent}: " ++
      s!"{c (partXIII f)}.", "ITA 212(1)(d)"⟩,
    ⟨s!"Electing, Part I tax at 38% less the 13% general rate reduction, with no abatement, on the net income of " ++
      s!"{c f.netIncome}: {c (partI f)}.", "ITA 216(1); 123(1); 123.4(2); 124(1)"⟩,
    ⟨s!"Branch tax at {f.branchRateBp / 100}% on the net income less the Part I tax and any treaty exemption of " ++
      s!"{c f.treatyExemption}: {c (branch f)}.", "ITA 219(1)"⟩,
    if timely f then ⟨s!"The return is in time; the tax is {c (electedTax f)}.", "ITA 216(1), (4)"⟩
    else ⟨s!"The return is late, so Part XIII tax of {c (partXIII f)} stands.", "ITA 216(1), (4)"⟩], []⟩

/-! ## Truths -/

/-- A late return leaves Part XIII tax on the gross rent. -/
theorem late_partXIII (f : Facts) (h : timely f = false) : tax f = partXIII f := by simp [tax, h]

/-- The Part I tax is 25% of the net income, rounded down. -/
theorem partI_quarter (f : Facts) : partI f = (3800 * f.netIncome - (0 + 1300 * f.netIncome)) / 10000 := by
  simp [partI, CorporateRates.tax, CorporateRates.smallBusinessAmount, CorporateRates.fullRateTaxableIncome]

/-- With no net income there is no tax on electing, however large the gross rent. -/
theorem no_net_income (f : Facts) (h : f.netIncome = 0) : electedTax f = 0 := by
  simp [electedTax, partI, branch, h, CorporateRates.tax, CorporateRates.smallBusinessAmount,
    CorporateRates.fullRateTaxableIncome, BranchTax.tax, BranchTax.base, BranchTax.additions, BranchTax.deductions,
    BranchTax.transferAddBack, BranchTax.transferDeduction, BranchTax.taxesDeducted, BranchTax.allowance]

/-- The branch tax at a rate within 25% never exceeds a quarter of the net income. -/
theorem branch_le (f : Facts) (h : f.branchRateBp ≤ 2500) : branch f ≤ f.netIncome * 2500 / 10000 := by
  unfold branch BranchTax.tax; simp only [Bool.false_eq_true, ite_false]
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul _ h
  simp only [BranchTax.base, BranchTax.additions, BranchTax.deductions, BranchTax.transferAddBack,
    BranchTax.transferDeduction, List.map_nil, List.sum_nil]
  omega

end Canteen.ITA.CorporateRentalElection
