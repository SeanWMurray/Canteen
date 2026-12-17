import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 126: foreign tax credits

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-126-1-2-2.1-2.3-7.txt`):

**126(1)** A taxpayer resident in Canada deducts from tax the non-business-income tax it paid to a country (for a
corporation, not tax on income from shares of a foreign affiliate) as it claims, up to the tax otherwise payable times
its qualifying incomes less qualifying losses from sources in that country (assuming no business carried on there, and
for a corporation no foreign affiliate share income) over its income less the 110.6, 111(1)(b), 110(1)(d) to (g), 112
and 113 deductions (plus any 110.5 addition).

**126(2)** A taxpayer carrying on business in a country deducts the least of (a) the business-income tax for the year
for that country and its unused foreign tax credits for the 10 preceding and 3 following years, as claimed, (b) the
(2.1) amount, and (c) its tax otherwise payable less its 126(1) deductions. **(2.1)** (a) The tax otherwise payable times
its qualifying incomes less losses from businesses in that country over the same denominator, and (b) the 120(1)
additional tax times that income over its income not earned in a province. **(2.3)** A claim is first in respect of the
year's business-income tax, then the unused credits, oldest first, each only to the extent not already claimed.

**126(7) "unused foreign tax credit"** the year's business-income tax less the 126(2) deduction for the country. **"tax
for the year otherwise payable"** three variants: (a) for (1)(b), (b) for (2)(c), (c) for (2.1); each is given.

One country at a time; the taxes, incomes and the three tax amounts are given; whether an amount is business-income or
non-business-income tax, and the 20(11), (12) deductions, are the caller's. Proportions are rounded down to the cent.

The income or profits tax 126(5) deems paid on a foreign oil and gas business is `ForeignOilGas`.
-/

namespace Canteen.ITA.ForeignTaxCredit

structure Facts where
  /-- 126(1)(a): non-business-income tax paid to the country, and the amount claimed (`none`: all of it). -/
  nonBusinessTax : Cents := 0
  nonBusinessClaim : Option Cents := none
  /-- (1)(b)(i): qualifying incomes less qualifying losses from sources in the country (no business there). -/
  nonBusinessIncome : Cents := 0
  /-- 126(2)(a): business-income tax of the year for the country, and the unused credits of other years available,
  oldest first. -/
  businessTax : Cents := 0
  unused : List Cents := []
  /-- (2.1)(a)(i): qualifying incomes less losses from businesses in the country. -/
  businessIncome : Cents := 0
  /-- The denominator: income (without 20(1)(ww)) less the 110.6, 111(1)(b), 110(1)(d)-(g), 112, 113 amounts, plus any
  110.5 addition. -/
  denominator : Cents
  /-- "tax for the year otherwise payable" (a), (b), (c). -/
  taxA : Cents
  taxB : Cents
  taxC : Cents
  /-- (2.1)(b): the 120(1) additional tax, and the income not earned in a province. -/
  additionalTax : Cents := 0
  incomeOutsideProvinces : Cents := 0
  /-- 126(2)(a): the amount claimed (`none`: as much as allowed). -/
  businessClaim : Option Cents := none
  deriving Repr, DecidableEq, Inhabited

/-- 126(1)(b): the limit. -/
def nonBusinessLimit (f : Facts) : Cents :=
  if f.denominator = 0 then 0 else f.taxA * min f.nonBusinessIncome f.denominator / f.denominator

/-- 126(1): the non-business credit. -/
def nonBusinessCredit (f : Facts) : Cents := min (f.nonBusinessClaim.getD f.nonBusinessTax) (min f.nonBusinessTax (nonBusinessLimit f))

/-- 126(2.1). -/
def businessLimit (f : Facts) : Cents :=
  (if f.denominator = 0 then 0 else f.taxC * min f.businessIncome f.denominator / f.denominator) +
    (if f.incomeOutsideProvinces = 0 then 0
     else f.additionalTax * min f.businessIncome f.incomeOutsideProvinces / f.incomeOutsideProvinces)

/-- 126(2): the business credit: the least of (a), (b) and (c). -/
def businessCredit (f : Facts) : Cents :=
  let available := f.businessTax + f.unused.sum
  min (f.businessClaim.getD available) (min available (min (businessLimit f) (f.taxB - nonBusinessCredit f)))

/-- (2.3)(a): the part of the credit for the year's own business-income tax. -/
def fromCurrent (f : Facts) : Cents := min (businessCredit f) f.businessTax

/-- 126(7): this year's unused foreign tax credit. -/
def unusedThisYear (f : Facts) : Cents := f.businessTax - fromCurrent f

/-- (2.3)(b), (c): the unused credits after the claim, oldest consumed first. -/
def consume : Cents → List Cents → List Cents
  | _, [] => []
  | r, u :: us => (u - min r u) :: consume (r - min r u) us

/-- The other years' unused credits remaining. -/
def unusedAfter (f : Facts) : List Cents := consume (businessCredit f - fromCurrent f) f.unused

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨nonBusinessCredit f + businessCredit f > 0, [
    ⟨s!"Non-business-income tax {c f.nonBusinessTax}, limited to {c (nonBusinessLimit f)}: {c (nonBusinessCredit f)}.", "ITA 126(1)"⟩,
    ⟨s!"Business-income tax {c f.businessTax} with {c f.unused.sum} unused from other years, limited to {c (businessLimit f)}: " ++
      s!"{c (businessCredit f)}; {c (unusedThisYear f)} carried.", "ITA 126(2), (2.1), (2.3), (7)"⟩], []⟩

/-! ## Truths -/

/-- 126(1): never more than the tax paid, nor the limit. -/
theorem nonBusiness_le (f : Facts) : nonBusinessCredit f ≤ f.nonBusinessTax ∧ nonBusinessCredit f ≤ nonBusinessLimit f :=
  ⟨Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _), Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_right _ _)⟩

/-- 126(1)(b): the limit never exceeds the tax. -/
theorem limit_le_tax (f : Facts) : nonBusinessLimit f ≤ f.taxA := by
  unfold nonBusinessLimit; split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (Nat.le_trans (Nat.mul_le_mul_left _ (Nat.min_le_right _ _)) (Nat.le_of_eq (Nat.mul_comm _ _)))

/-- 126(2)(c): the business credit never exceeds the tax less the non-business credit. -/
theorem business_le (f : Facts) : businessCredit f ≤ f.taxB - nonBusinessCredit f :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_right _ _))

/-- (2.3), (7): what is used from this year's tax and what is carried add up to it. -/
theorem current_split (f : Facts) : fromCurrent f + unusedThisYear f = f.businessTax :=
  Nat.add_sub_cancel' (Nat.min_le_right _ _)

/-- (2.3)(b): consuming nothing leaves the credits as they were. -/
theorem consume_zero : ∀ us : List Cents, consume 0 us = us
  | [] => rfl
  | u :: us => by simp [consume, consume_zero us]

end Canteen.ITA.ForeignTaxCredit
