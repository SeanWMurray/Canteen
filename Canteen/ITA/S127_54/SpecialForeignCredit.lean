import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The minimum tax special foreign tax credit (127.5, 127.54)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127.5-127.54.txt`):

**127.54(1)** An individual's *foreign income* is their income from businesses carried on outside Canada plus their
income (with capital gains at 1/1, as under 127.52(1)(d)) from foreign sources on which non-business-income taxes were
paid; their *foreign taxes* are the business-income taxes on those businesses plus 2/3 of the non-business-income taxes
paid (126(7)). **(2)** The *special foreign tax credit* is the greater of (a) the section 126 credits for the year and
(b) the lesser of the foreign taxes and 20.5% of the foreign income. **127.5** Where the regular tax (before section
120) is less than the minimum amount less the special foreign tax credit, the tax payable is that difference (plus any
section 120 additional tax).

The minimum amount (127.51, `MinimumTax`), the section 126 credits and the incomes and taxes are given; section 120 and
127.55 are left out.
-/

namespace Canteen.ITA.SpecialForeignCredit

open Canteen

structure Facts where
  /-- Income from businesses carried on outside Canada. -/
  foreignBusinessIncome : Cents := 0
  /-- Other foreign-source income on which non-business-income tax was paid (gains at 1/1). -/
  foreignNonBusinessIncome : Cents := 0
  businessIncomeTax : Cents := 0
  nonBusinessIncomeTax : Cents := 0
  /-- The credits deductible under section 126 for the year. -/
  section126 : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 127.54(1). -/
def foreignIncome (f : Facts) : Cents := f.foreignBusinessIncome + f.foreignNonBusinessIncome
def foreignTaxes (f : Facts) : Cents := f.businessIncomeTax + 2 * f.nonBusinessIncomeTax / 3

/-- 127.54(2). -/
def credit (f : Facts) : Cents := max f.section126 (min (foreignTaxes f) (foreignIncome f * 205 / 1000))

/-- 127.5: the tax payable given the regular tax and the minimum amount. -/
def taxPayable (regular minimum : Cents) (f : Facts) : Cents := max regular (minimum - credit f)

def explain (regular minimum : Cents) (f : Facts) : Finding :=
  let c := formatCents
  ⟨regular < minimum - credit f,
    [⟨s!"Foreign income {c (foreignIncome f)}; foreign taxes {c (foreignTaxes f)}.", "ITA 127.54(1)"⟩,
      ⟨s!"Special foreign tax credit {c (credit f)}.", "ITA 127.54(2)"⟩,
      ⟨s!"Tax payable {c (taxPayable regular minimum f)}.", "ITA 127.5"⟩],
    ["the minimum amount", "the section 126 credits", "foreign incomes and taxes"]⟩

/-! ## Truths -/

/-- The credit is at least the section 126 credits. -/
theorem credit_ge_126 (f : Facts) : f.section126 ≤ credit f := Nat.le_max_left _ _

/-- It never falls below the lesser of foreign taxes and 20.5% of foreign income. -/
theorem credit_ge_special (f : Facts) : min (foreignTaxes f) (foreignIncome f * 205 / 1000) ≤ credit f :=
  Nat.le_max_right _ _

/-- The credit can only lower the minimum tax. -/
theorem payable_le (regular minimum : Cents) (f : Facts) : taxPayable regular minimum f ≤ max regular minimum :=
  Nat.max_le.mpr ⟨Nat.le_max_left _ _, Nat.le_trans (Nat.sub_le _ _) (Nat.le_max_right _ _)⟩

/-- Regular tax is always payable. -/
theorem regular_le (regular minimum : Cents) (f : Facts) : regular ≤ taxPayable regular minimum f := Nat.le_max_left _ _

/-- `explain` concludes the minimum tax applies exactly when it does. -/
theorem explain_sound (r m : Cents) (f : Facts) : (explain r m f).conclusion = decide (r < m - credit f) := rfl

end Canteen.ITA.SpecialForeignCredit
