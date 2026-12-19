import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Part-year residents and non-residents: taxable income and personal credits (114, 118.91, 118.94)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-114-118.91-118.94.txt`):

**114** The taxable income of an individual resident in Canada for part of a year and non-resident for another part
is (a) the income for the year computed as if the individual had no income or losses for the non-resident part other
than (i) the 115(1)(a) to (c) amounts (Canadian employment, business and taxable Canadian property) and (ii) amounts
that 115(1)(a)(v) would include; less (b) the 111(1) loss deductions and, to the extent they relate to amounts in (a),
the 110(1)(d) to (d.2) and (f) deductions; and (c) other taxable income deductions reasonably applicable to the
resident part, or also to the non-resident part if all or substantially all of the non-resident part's income is in
(a). **118.91** For credits, (a) each credit for a non-resident part is computed as though that part were the whole
year, and (b) the individual is allowed only (i) the credits under 118(3) and (10), 118.01 to 118.2, 118.5, 118.62 and
118.7 wholly applicable to the resident period, computed as though it were the whole year, and (ii) the part of the
credits under 118 (other than (3) and (10)), 118.3, 118.8 and 118.9 reasonably applicable to the resident period; never
more than a full-year resident would get. **118.94** An individual non-resident throughout the year gets no credits
under 118 to 118.07, 118.2, 118.3(2) and (3), 118.8 and 118.9 unless all or substantially all of their income is
taxable income earned in Canada.

Each income and deduction's period, whether income is substantially all included, and each credit's amounts are
given. The part of a personal credit reasonably applicable to the resident period is taken as the days resident over
the days in the year, which is the Canada Revenue Agency's practice.
-/

namespace Canteen.ITA.PartYearResidents

open Canteen

structure Year where
  /-- Income for the resident part of the year. -/
  residentIncome : Cents
  /-- 114(a)(i), (ii): 115(1)(a) to (c) income for the non-resident part. -/
  canadianIncome : Cents := 0
  /-- 114(b): 111(1) losses and the related 110(1)(d) to (d.2) and (f) deductions. -/
  losses : Cents := 0
  /-- 114(c)(i): other deductions applicable to the resident part. -/
  residentDeductions : Cents := 0
  /-- 114(c)(ii): other deductions applicable to the non-resident part. -/
  nonResidentDeductions : Cents := 0
  /-- 114(c)(ii): all or substantially all of the non-resident part's income is in (a). -/
  substantiallyAll : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 114(a). -/
def income (y : Year) : Cents := y.residentIncome + y.canadianIncome

/-- 114: taxable income. -/
def taxableIncome (y : Year) : Cents :=
  income y - (y.losses + y.residentDeductions + (if y.substantiallyAll then y.nonResidentDeductions else 0))

inductive CreditKind where
  /-- 118.91(b)(i): 118(3), (10), 118.01 to 118.2, 118.5, 118.62, 118.7. -/
  | periodSpecific
  /-- 118.91(b)(ii): 118 (other than (3) and (10)), 118.3, 118.8, 118.9. -/
  | personal
  deriving Repr, DecidableEq, Inhabited

structure Credit where
  kind : CreditKind
  /-- The credit for the resident period computed as though it were the whole year. -/
  periodAmount : Cents
  /-- The credit had the individual been resident throughout the year. -/
  fullYearAmount : Cents
  /-- 118.94: one denied to non-residents unless substantially all income is taxed in Canada. -/
  restricted : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- 118.91: the credit for a part-year resident, resident `days` of `yearDays`. -/
def partYearCredit (c : Credit) (days yearDays : Nat) : Cents :=
  match c.kind with
  | .periodSpecific => min c.periodAmount c.fullYearAmount
  | .personal => min (c.periodAmount * days / yearDays) c.fullYearAmount

/-- 118.94: the credit for an individual non-resident throughout the year. -/
def nonResidentCredit (c : Credit) (substantiallyAll : Bool) : Cents :=
  if c.restricted && !substantiallyAll then 0 else c.fullYearAmount

def explain (y : Year) : Finding :=
  let f := formatCents
  ⟨taxableIncome y > 0,
    [⟨s!"Resident-period income {f y.residentIncome} and Canadian-source non-resident income {f y.canadianIncome}.",
      "ITA 114(a)"⟩,
     ⟨s!"Taxable income {f (taxableIncome y)}.", "ITA 114(b), (c)"⟩],
    ["each income's period and source", "whether substantially all income is included"]⟩

/-! ## Truths -/

/-- Taxable income never exceeds resident-period income and non-resident Canadian-source income: foreign income
earned while non-resident never enters it. -/
theorem taxable_le (y : Year) : taxableIncome y ≤ y.residentIncome + y.canadianIncome := Nat.sub_le _ _

/-- A part-year resident never gets more than a full-year resident. -/
theorem part_year_le (c : Credit) (d n : Nat) : partYearCredit c d n ≤ c.fullYearAmount := by
  unfold partYearCredit; split <;> exact Nat.min_le_right _ _

/-- Resident all year, a personal credit computed for the whole year is allowed in full. -/
theorem full_year (c : Credit) (n : Nat) (hn : 0 < n) (hc : c.kind = .personal) (h : c.periodAmount = c.fullYearAmount) :
    partYearCredit c n n = c.fullYearAmount := by
  simp [partYearCredit, hc, h, Nat.mul_div_cancel _ hn]

/-- A non-resident with substantially all income taxed in Canada gets every credit. -/
theorem substantially_all (c : Credit) : nonResidentCredit c true = c.fullYearAmount := by
  simp [nonResidentCredit]

/-- `explain` concludes taxable income exactly when there is some. -/
theorem explain_sound (y : Year) : (explain y).conclusion = decide (taxableIncome y > 0) := rfl

end Canteen.ITA.PartYearResidents
