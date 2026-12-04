import Canteen.ITA.Reg400.ProvincialAllocation

/-!
# Income earned in a province by an individual: ITA 120 and Regulations 2600 to 2607

*Income Tax Act* and *Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in
`statute/ITA-120-ITR-2600-2607.txt`):

**ITA 120(1)** An individual adds to tax the part of 48% of the tax otherwise payable that their income other than
income earned in the year in a province is of their income. **(2)** They are deemed to have paid the part of 3% of the
tax otherwise payable that their income earned in a province that provided schooling allowances on January 1, 1973
(Quebec) is of their income. **(4)** Income earned in a province is determined under prescribed rules.

**Reg. 2601** (1) Residing in a province on the last day of the year with no business income from a permanent
establishment outside it, all income is earned there; (2) otherwise, the income less business income earned in other
provinces and countries; (3), (4) business income earned in another province, or in another country, is earned there.
**2602** A non-resident earns in a province their employment income for duties there and business income earned
there, prorated to their taxable income earned in Canada. **2603** Business income goes all to the one province or
country where the individual's permanent establishments all are, none to one without, and otherwise half in
proportion to gross revenue and half to salaries and wages (revenue attributed as for corporations). **2604** Truckers
and bus operators use miles in place of revenue. **2605** Each business is allocated separately. **2606(1)** If business
income allocated to all places exceeds income, each place's amount is prorated to income. **2607** One residence: the
principal one.
-/

namespace Canteen.ITA.IndividualAllocation

open Canteen Canteen.ITA.ProvincialAllocation

/-- One business: its income and its permanent establishments (for a 2604 carrier, `revenue` holds miles travelled by
its vehicles in the place). -/
structure Business where
  income : Cents
  establishments : List Establishment
  deriving Repr

/-- 2603, 2605: business income earned in a place, summed over the businesses. -/
def rawIn (bs : List Business) (p : Nat) : Cents := (bs.map fun b => allocate b.income b.establishments p).sum

/-- The places with a permanent establishment of some business, and whether each is in Canada. -/
def places (bs : List Business) : List (Nat × Bool) :=
  (bs.flatMap fun b => b.establishments.map fun e => (e.place, e.canadian)).eraseDups

def rawTotal (bs : List Business) : Cents := ((places bs).map fun q => rawIn bs q.1).sum

/-- 2606(1): business income earned in a place, prorated if the places together exceed the income. -/
def earnedIn (income : Cents) (bs : List Business) (p : Nat) : Cents :=
  if rawTotal bs ≤ income then rawIn bs p else share income (rawIn bs p) (rawTotal bs)

/-- 2601(1): no business has an establishment outside the province of residence. -/
def onlyAtHome (r : Nat) (bs : List Business) : Bool := bs.all fun b => b.establishments.all (·.place = r)

/-- 2601: a resident's income earned in place `p`, residing in province `r` on the last day of the year (2607). -/
def incomeIn (income : Cents) (r : Nat) (bs : List Business) (p : Nat) : Cents :=
  if p = r then
    if onlyAtHome r bs then income
    else income - (((places bs).filter (·.1 ≠ r)).map fun q => earnedIn income bs q.1).sum
  else earnedIn income bs p

/-- The total earned in provinces: the residence province and other provinces with establishments. -/
def inProvinces (income : Cents) (r : Nat) (bs : List Business) : Cents :=
  incomeIn income r bs r + (((places bs).filter fun q => q.1 ≠ r && q.2).map fun q => incomeIn income r bs q.1).sum

/-- 120(1): the federal surtax on income not earned in a province. -/
def surtax (tax income : Cents) (r : Nat) (bs : List Business) : Cents :=
  if income = 0 then 0 else tax * 48 * (income - inProvinces income r bs) / (100 * income)

/-- 120(2): the deemed payment for income earned in Quebec. -/
def schoolingCredit (tax quebecIncome income : Cents) : Cents :=
  if income = 0 then 0 else tax * 3 * min quebecIncome income / (100 * income)

/-- 2602: a non-resident's income earned in province `p`, from employment duties performed in each province and
Canadian business, prorated to `cap`, their income under 115(1)(a)(i) and (ii). -/
def nonResidentRaw (employment : List (Nat × Cents)) (bs : List Business) (p : Nat) : Cents :=
  ((employment.filter (·.1 = p)).map (·.2)).sum + rawIn bs p

def nonResidentIn (cap : Cents) (employment : List (Nat × Cents)) (bs : List Business) (p : Nat) : Cents :=
  let qs := (employment.map (·.1) ++ ((places bs).filter (·.2)).map (·.1)).eraseDups
  let total := (qs.map (nonResidentRaw employment bs)).sum
  if total ≤ cap then nonResidentRaw employment bs p else share cap (nonResidentRaw employment bs p) total

/-! ## Results -/

theorem earnedIn_le (income : Cents) (bs : List Business) (p : Nat) : earnedIn income bs p ≤ rawIn bs p := by
  unfold earnedIn share
  split
  · exact Nat.le_refl _
  · rename_i h
    split
    · exact Nat.zero_le _
    · exact Nat.div_le_of_le_mul (Nat.mul_le_mul_right _ (Nat.le_of_lt (Nat.lt_of_not_le h)))

/-- 2601(1): with every establishment in the province of residence, all income is earned there. -/
theorem at_home (income : Cents) (r : Nat) (bs : List Business) (h : onlyAtHome r bs = true) :
    incomeIn income r bs r = income := by
  simp [incomeIn, h]

private theorem sub_zero (a b : Nat) : a - (a + b) = 0 := by omega

/-- So no surtax. -/
theorem no_surtax (tax income : Cents) (r : Nat) (bs : List Business) (h : onlyAtHome r bs = true) :
    surtax tax income r bs = 0 := by
  unfold surtax inProvinces
  rw [at_home income r bs h]
  split
  · rfl
  · have : income - (income + (((places bs).filter fun q => q.1 ≠ r && q.2).map fun q =>
        incomeIn income r bs q.1).sum) = 0 := sub_zero _ _
    rw [this, Nat.mul_zero, Nat.zero_div]

private theorem frac (k x y : Nat) (h : x ≤ y) (hy : 0 < y) : k * x / (100 * y) ≤ k / 100 :=
  Nat.mul_div_mul_right k 100 hy ▸ Nat.div_le_div_right (Nat.mul_le_mul_left k h)

/-- The surtax never exceeds 48% of the tax. -/
theorem surtax_le (tax income : Cents) (r : Nat) (bs : List Business) : surtax tax income r bs ≤ tax * 48 / 100 := by
  unfold surtax
  split
  · exact Nat.zero_le _
  · exact frac _ _ _ (Nat.sub_le _ _) (Nat.pos_of_ne_zero (by assumption))

theorem schoolingCredit_le (tax q income : Cents) : schoolingCredit tax q income ≤ tax * 3 / 100 := by
  unfold schoolingCredit
  split
  · exact Nat.zero_le _
  · exact frac _ _ _ (Nat.min_le_right _ _) (Nat.pos_of_ne_zero (by assumption))

def explain (tax income : Cents) (r : Nat) (bs : List Business) : Finding :=
  ⟨surtax tax income r bs > 0,
    [⟨s!"Income earned in provinces: {formatCents (inProvinces income r bs)} of {formatCents income}.", "ITR 2601"⟩,
     ⟨s!"Surtax on income not earned in a province: {formatCents (surtax tax income r bs)}.", "ITA 120(1)"⟩], []⟩

end Canteen.ITA.IndividualAllocation
