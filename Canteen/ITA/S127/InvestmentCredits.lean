import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# 127(9) "investment tax credit" (a), (a.4): the Atlantic investment tax credit and the apprenticeship job creation credit

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127-9-atlantic-apprenticeship.txt`):

**127(9) "qualified property"** new prescribed buildings, machinery and equipment, and energy generation and conservation
property, for use in Canada primarily in manufacturing or processing, farming or fishing, logging, storing grain or
harvesting peat (or certain electricity for such use, or leased for such use). **"qualified resource property"** the like
for oil and gas, mining and related processing and exploration. **"specified percentage"** (a)(iii) for qualified property
acquired primarily for use in the Atlantic provinces, the Gaspé Peninsula or the prescribed offshore region: 10%;
(a.1) for qualified resource property there: 10% from March 29, 2012 to 2013 (and, if grandfathered, to 2016); 5% in 2014
and 2015; nil after 2015 unless grandfathered, and after 2016 in any case.

**127(9) "apprenticeship expenditure"** for each eligible apprentice (in the first two years of a Red Seal or prescribed
trade apprenticeship), the lesser of $2,000 and 10% of the eligible salary and wages payable in the year for employment
in a business in Canada; **"eligible salary and wages"** those of the first 24 months, other than profit-based pay,
bonuses, stock options and benefits.

The investment tax credit (a) and (a.4) are these amounts; the carryover and use against tax are in `CreditCarryover`.
Costs and wages are given (`PrescribedInvestmentProperty` says which property is prescribed). Percentages are rounded
down to the cent.
-/

namespace Canteen.ITA.InvestmentCredits

/-- (a)(iii): qualified property in the Atlantic region: 10%. -/
def atlanticCredit (atlantic : Bool) (capitalCost : Cents) : Cents := if atlantic then capitalCost / 10 else 0

/-- (a.1): qualified resource property in the Atlantic region, by the year acquired, in percent. -/
def resourceRate (year : Nat) (grandfathered : Bool := false) : Nat :=
  if year < 2012 then 0 else if year ≤ 2013 then 10
  else if year ≤ 2016 && grandfathered then 10
  else if year ≤ 2015 then 5 else 0

def resourceCredit (atlantic : Bool) (year : Nat) (grandfathered : Bool) (capitalCost : Cents) : Cents :=
  if atlantic then resourceRate year grandfathered * capitalCost / 100 else 0

/-- "apprenticeship expenditure": for one apprentice, the lesser of $2,000 and 10% of the eligible wages. -/
def apprenticeship (eligibleWages : Cents) : Cents := min 200000 (eligibleWages / 10)

/-- The year's apprenticeship credits for all eligible apprentices. -/
def apprenticeships (wages : List Cents) : Cents := (wages.map apprenticeship).sum

def explain (wages : List Cents) : Finding :=
  ⟨apprenticeships wages > 0, [⟨s!"{wages.length} apprentices: {formatCents (apprenticeships wages)} of credits.",
    "ITA 127(9) \"apprenticeship expenditure\""⟩], []⟩

/-! ## Truths -/

/-- At most $2,000 per apprentice. -/
theorem apprentice_cap (w : Cents) : apprenticeship w ≤ 200000 := Nat.min_le_left _ _

/-- Wages of $20,000 or more reach the cap. -/
theorem full_cap (w : Cents) (h : 2000000 ≤ w) : apprenticeship w = 200000 := by
  unfold apprenticeship
  have : 200000 ≤ w / 10 := (Nat.le_div_iff_mul_le (by decide)).mpr (by omega)
  exact Nat.min_eq_left this

/-- Outside the Atlantic region, no credit. -/
theorem elsewhere (c : Cents) : atlanticCredit false c = 0 := rfl

/-- After 2016, qualified resource property earns nothing. -/
theorem resource_ended (y : Nat) (g : Bool) (h : 2017 ≤ y) : resourceRate y g = 0 := by
  unfold resourceRate
  have h1 : ¬ y < 2012 := by omega
  have h2 : ¬ y ≤ 2013 := by omega
  have h3 : ¬ y ≤ 2016 := by omega
  have h4 : ¬ y ≤ 2015 := by omega
  simp [h1, h2, h3, h4]

end Canteen.ITA.InvestmentCredits
