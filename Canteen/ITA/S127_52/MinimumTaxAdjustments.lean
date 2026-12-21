import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The minimum tax: rental, film, shelter, partnership, resource and trust adjustments (127.52(1)(b) to (c.3), (e),
(e.1), (g), (2), (2.1), (3))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127.52-adjustments.txt`):

**127.52(1)** In computing adjusted taxable income, **(b)** capital cost allowance and carrying charges (20(1)(a), (c)
to (f)) on rental or leasing property are limited to the income from such property before those deductions plus the
net taxable capital gains on disposing of it, less losses from such property; **(c)** likewise for film property;
**(c.1)** for a tax shelter partnership interest, the individual's share of allowable capital losses is limited to the
taxable capital gains from it, and business losses to the gains on property used in the business; **(c.2)** for a
limited partner, a member who was always a specified member, or a member of a partnership owning rental, leasing or
film property, carrying charges on acquiring the interest are limited to the share of partnership income; **(c.3)**
other deductions for tax shelter property are nil; **(e)** resource deductions (65 to 66.4) are limited to resource
royalties and income, Class 43.1 and 43.2 income, and section 59 inclusions; **(e.1)** carrying charges on flow-through
shares and resource property are limited to that income less the resource deductions; and **(g)** a trust's section 104
deduction includes amounts designated under 104(21) and gains of non-resident and employee benefit plan
beneficiaries. **(2)** A member's share of a partnership's deductions is deemed deductible by the member. **(2.1)** A
member who avoided being a specified member for this purpose is deemed always to have been one. **(3)** Film,
rental and leasing property and limited partner are defined.

Each deduction and the income, gains and losses it is measured against are given.
-/

namespace Canteen.ITA.MinimumTaxAdjustments

open Canteen

/-- (b), (c): carrying charges and CCA on rental, leasing or film property, limited to income before them plus net
    taxable gains on disposition, less losses from such property. -/
def rentalCap (deductions income gains allowableLosses losses : Cents) : Cents :=
  min deductions (income + (gains - allowableLosses) - losses)

/-- (c.1)(i): a tax shelter partnership's allowable capital losses limited to the related taxable capital gains. -/
def shelterLossCap (losses gains : Cents) : Cents := min losses gains

/-- (c.2): carrying charges on acquiring a partnership interest limited to the share of partnership income. -/
def partnershipInterestCap (charges shareOfIncome : Cents) (covered : Bool) : Cents :=
  if covered then min charges shareOfIncome else charges

/-- (c.2)(i), (2.1): whether the member is covered: a limited partner, a member always specified (or deemed so because
    avoiding it was a main reason), or a member of a partnership owning rental, leasing or film property. -/
def covered (limitedPartner alwaysSpecified avoidance ownsRentalOrFilm : Bool) : Bool :=
  limitedPartner || alwaysSpecified || avoidance || ownsRentalOrFilm

/-- (e): resource deductions limited to resource income, Class 43.1 and 43.2 income and section 59 inclusions. -/
def resourceCap (deductions resourceIncome energyIncome section59 : Cents) : Cents :=
  min deductions (resourceIncome + energyIncome + section59)

/-- (e.1): carrying charges on flow-through shares and resource property, limited to that income less resource
    deductions. -/
def flowThroughChargesCap (charges resourceIncome energyIncome section59 resourceDeductions : Cents) : Cents :=
  min charges (resourceIncome + energyIncome + section59 - resourceDeductions)

/-- (g): a trust's section 104 deduction for the minimum tax. -/
def trustDeduction (otherwise designated nonResidentGains : Cents) : Cents := otherwise + designated + nonResidentGains

/-- The add-back to taxable income: what each deduction loses under its cap, and (c.3) shelter deductions in full. -/
def addBack (deduction capped : Cents) : Cents := deduction - capped

def explain (deductions income gains allowableLosses losses : Cents) : Finding :=
  let c := formatCents
  let capped := rentalCap deductions income gains allowableLosses losses
  ⟨addBack deductions capped > 0,
    [⟨s!"Rental deductions of {c deductions} are limited to {c capped}.", "ITA 127.52(1)(b)"⟩,
     ⟨s!"{c (addBack deductions capped)} is added back in computing adjusted taxable income.", "ITA 127.52(1)"⟩],
    ["each deduction", "the income, gains and losses it is measured against"]⟩

/-! ## Truths -/

/-- A capped rental deduction never exceeds the deduction. -/
theorem rental_le (d i g a l : Cents) : rentalCap d i g a l ≤ d := Nat.min_le_left _ _

/-- With enough rental income, nothing is added back. -/
theorem rental_no_addback (d i g a l : Cents) (h : d + l ≤ i) : addBack d (rentalCap d i g a l) = 0 := by
  have key : ∀ d i g l : Nat, d + l ≤ i → d - min d (i + g - l) = 0 := by intro d i g l h; omega
  exact key d i (g - a) l h

/-- A member not covered by (c.2) keeps the full carrying charges. -/
theorem uncovered_full (c s : Cents) : partnershipInterestCap c s false = c := rfl

/-- The avoidance rule makes a member covered. -/
theorem avoidance_covers (lp sp o : Bool) : covered lp sp true o = true := by
  cases lp <;> cases sp <;> rfl

/-- `explain` concludes an add-back exactly when there is one. -/
theorem explain_sound (d i g a l : Cents) :
    (explain d i g a l).conclusion = decide (addBack d (rentalCap d i g a l) > 0) := rfl

end Canteen.ITA.MinimumTaxAdjustments
