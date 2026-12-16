import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S123.CorporateRates

/-!
# Section 125.1 and Regulations 5200 to 5202: the manufacturing and processing profits deduction

*Income Tax Act*, as consolidated to 2026-10-29, and *Income Tax Regulations* (verbatim in
`statute/ITA-125.1.txt` and `statute/ITR-5200-5202.txt`):

**125.1(1)** A corporation deducts from tax its general rate reduction percentage (13%) times the lesser of (a) its
Canadian manufacturing and processing profits less, for a CCPC throughout the year, the 125(1) small business amount,
and (b) its taxable income less (i) that small business amount, (ii) its 126(2) foreign business tax credits times the
relevant factor (4: 1 ÷ (38% − 13%)), and (iii) for a CCPC, its aggregate investment income. **(2)** A corporation
generating electricity or producing steam for sale deducts 13% of the extra (1) amount it would have if that were
manufacturing or processing. **(3) "Canadian manufacturing and processing profits"** the part of its active business
income in Canada prescribed by regulation; **"manufacturing or processing"** excludes (a) to (k) farming, fishing,
logging, construction, oil and gas, mining, primary processing of ore, industrial minerals, electricity and steam, gas
utilities, heavy crude upgrading and Canadian field processing, and (l) any of it where less than 10% of the gross
revenue from active businesses in Canada is from selling or leasing goods it manufactured or processed in Canada, or
manufacturing or processing goods in Canada for others (with partnership shares, **(4)**).

**123.4(1) "full rate taxable income"** (a)(i), (ii) excludes the amounts on which the 125.1 deductions are computed,
so those profits are not reduced twice: the federal rate on them is the general rate.

**Reg. 5200** The profits are the adjusted business income times (MC + ML) ÷ (C + L). **5201** A small manufacturer —
primarily manufacturing or processing in Canada, with active business income (with associated Canadian corporations')
of $200,000 or less, none of the excluded activities (nor primary processing of foreign ore or tar sands) and no active
business outside Canada — takes all its adjusted business income. **5202** "adjusted business income": income less
losses from active businesses carried on in Canada (5203 takes off resource income). "cost of capital" (C): 10% of the
gross cost of its manufacturing classes of property owned at the end of the year and used in it, plus rents for such
property, leaving out use outside Canada or to earn investment income. "cost of labour" (L): salaries and wages, and
amounts paid others for management, administration, SR&ED or employees' functions. "cost of manufacturing and processing
capital" (MC): 100/85 of the part of C used directly in qualified activities, at most C; "... labour" (ML): 100/75 of
the part of L directly engaged in them, at most L.

The costs and their qualified portions, the resource adjustment and the activity tests are given
(`ManufacturingAdjustments` computes the 5203 resource adjustment and a partnership member's 5204 costs);
the relevant factor
is 4. Each proportion and percentage is rounded down to the cent. The zero-emission technology manufacturing deduction
(125.2) is in `ZeroEmissionManufacturing`, its ZETM costs given.
-/

namespace Canteen.ITA.ManufacturingProcessing

structure Facts where
  /-- 5202 "adjusted business income": active business income less losses in Canada (after 5203's resource
  adjustment). -/
  adjustedBusinessIncome : Cents
  /-- 5202 "cost of capital": the gross cost of the manufacturing classes and the rents (C before the 10%). -/
  grossCapital : Cents := 0
  rentalCost : Cents := 0
  /-- The part of the cost of capital used directly in qualified activities. -/
  qualifiedCapital : Cents := 0
  /-- 5202 "cost of labour", and the part directly engaged in qualified activities. -/
  labour : Cents := 0
  qualifiedLabour : Cents := 0
  /-- 5201: primarily manufacturing or processing in Canada, with no excluded activity and no active business outside
  Canada; and the active business income with associated Canadian corporations'. -/
  smallManufacturerActivities : Bool := false
  groupActiveIncome : Int := 0
  /-- 125.1(3)(l): gross revenue from active businesses in Canada, and from manufacturing or processing goods in Canada
  (its own, sold or leased, and for others). -/
  grossRevenue : Cents
  manufacturingRevenue : Cents
  /-- A CCPC throughout the year; its 125(1) small business amount; taxable income; 126(2) foreign business credits;
  aggregate investment income. -/
  ccpc : Bool := false
  smallBusinessAmount : Cents := 0
  taxableIncome : Cents
  foreignBusinessCredit : Cents := 0
  aggregateInvestmentIncome : Cents := 0
  /-- 125.1(2): the extra amount a generator of electricity or steam would have under (1) (A − B). -/
  electricityExtra : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 5202 "cost of capital" (C). -/
def costOfCapital (f : Facts) : Cents := f.grossCapital / 10 + f.rentalCost

/-- 5202 (MC): 100/85 of the qualified part, at most C. -/
def mpCapital (f : Facts) : Cents := min (costOfCapital f) (f.qualifiedCapital * 100 / 85)

/-- 5202 (ML): 100/75 of the qualified part, at most L. -/
def mpLabour (f : Facts) : Cents := min f.labour (f.qualifiedLabour * 100 / 75)

/-- 125.1(3)(l): at least 10% of gross revenue from manufacturing or processing. -/
def tenPercent (f : Facts) : Bool := decide (f.grossRevenue ≤ 10 * f.manufacturingRevenue)

/-- 5201: a small manufacturer. -/
def smallManufacturer (f : Facts) : Bool := f.smallManufacturerActivities && decide (f.groupActiveIncome ≤ 20000000)

/-- 125.1(3), Reg. 5200, 5201: "Canadian manufacturing and processing profits". -/
def profits (f : Facts) : Cents :=
  if !tenPercent f then 0
  else if smallManufacturer f then f.adjustedBusinessIncome
  else
    let denom := costOfCapital f + f.labour
    if denom = 0 then 0 else f.adjustedBusinessIncome * (mpCapital f + mpLabour f) / denom

/-- 125.1(1)(a). -/
def paraA (f : Facts) : Cents := profits f - (if f.ccpc then f.smallBusinessAmount else 0)

/-- 125.1(1)(b): (ii) the foreign business credits times the relevant factor (4). -/
def paraB (f : Facts) : Cents :=
  f.taxableIncome - ((if f.ccpc then f.smallBusinessAmount + f.aggregateInvestmentIncome else 0) + 4 * f.foreignBusinessCredit)

/-- The amount the 125.1(1) deduction is computed on, and 125.1(2)'s. -/
def base (f : Facts) : Cents := min (paraA f) (paraB f)

/-- 125.1(1), (2): the deductions: 13% of the bases. -/
def deduction (f : Facts) : Cents := 13 * (base f + f.electricityExtra) / 100

/-- The corporation's rate facts with the 125.1 bases (123.4(1) "full rate taxable income" (a)(i), (ii)). -/
def toRates (f : Facts) (r : CorporateRates.Facts) : CorporateRates.Facts := { r with manufacturingBase := base f + f.electricityExtra }

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨deduction f > 0, [
    (if !tenPercent f then ⟨"Less than 10% of gross revenue is from manufacturing or processing: none qualifies.", "ITA 125.1(3)(l)"⟩
     else if smallManufacturer f then ⟨s!"A small manufacturer: all {c f.adjustedBusinessIncome} of adjusted business income qualifies.", "ITR 5201"⟩
     else ⟨s!"Adjusted business income {c f.adjustedBusinessIncome} × ({c (mpCapital f)} + {c (mpLabour f)}) ÷ " ++
       s!"({c (costOfCapital f)} + {c f.labour}) = {c (profits f)}.", "ITR 5200, 5202"⟩),
    ⟨s!"The lesser of {c (paraA f)} and {c (paraB f)}, at 13%: {c (deduction f)}.", "ITA 125.1(1)"⟩], []⟩

/-! ## Truths -/

/-- 5202: the qualified costs never exceed the costs, so the profits never exceed the adjusted business income. -/
theorem profits_le (f : Facts) : profits f ≤ f.adjustedBusinessIncome := by
  unfold profits; split
  · exact Nat.zero_le _
  · split
    · exact Nat.le_refl _
    · simp only
      split
      · exact Nat.zero_le _
      · exact Nat.div_le_of_le_mul (Nat.le_trans (Nat.mul_le_mul_left _
          (Nat.add_le_add (Nat.min_le_left _ _) (Nat.min_le_left _ _))) (Nat.le_of_eq (Nat.mul_comm _ _)))

/-- 125.1(3)(l): under 10%, nothing is manufacturing or processing. -/
theorem under_ten (f : Facts) (h : tenPercent f = false) : profits f = 0 := by simp [profits, h]

/-- A CCPC's profits taxed at the small business rate get no 125.1 deduction. -/
theorem within_sbd (f : Facts) (h : f.ccpc = true) (hp : profits f ≤ f.smallBusinessAmount) : base f = 0 := by
  have : paraA f = 0 := by simp [paraA, h, Nat.sub_eq_zero_of_le hp]
  simp [base, this]

/-- The deduction is never more than 13% of taxable income (without 125.1(2)). -/
theorem deduction_le (f : Facts) (h : f.electricityExtra = 0) : deduction f ≤ 13 * f.taxableIncome / 100 := by
  unfold deduction; rw [h, Nat.add_zero]
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.le_trans (Nat.min_le_right _ _) (Nat.sub_le _ _)))

private theorem shift (a q t p x m : Nat) (h : m ≤ t - (p + 0 + x)) :
    a - (q + 1300 * (t - (p + m + x)) + 1300 * m) = a - (q + 1300 * (t - (p + 0 + x)) + 1300 * 0) := by
  have : 1300 * (t - (p + m + x)) + 1300 * m = 1300 * (t - (p + 0 + x)) := by
    rw [← Nat.mul_add]; congr 1; omega
  omega

/-- 123.4(1)(a)(i): the deduction takes the base out of the general rate reduction, so the tax is unchanged: the
profits are taxed at the general rate either way. -/
theorem same_tax (r : CorporateRates.Facts) (h0 : r.manufacturingBase = 0) (m : Cents)
    (h : m ≤ CorporateRates.fullRateTaxableIncome r) :
    CorporateRates.tax { r with manufacturingBase := m } = CorporateRates.tax r := by
  simp only [CorporateRates.tax, CorporateRates.fullRateTaxableIncome, CorporateRates.smallBusinessAmount, h0] at h ⊢
  rw [shift _ _ _ _ _ _ h]

end Canteen.ITA.ManufacturingProcessing
