import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The northern residents deduction (110.7)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-110.7.txt`):

**110.7(1)** An individual who has lived in prescribed northern or intermediate zones for at least six consecutive months
beginning or ending in the year may deduct from taxable income (a) for each period, the specified percentage for the area
times the trip costs of trips beginning in it, and (b) the lesser of 20% of income and, for each area, the specified
percentage times $11 a day lived there plus $11 a day of maintaining and living in a self-contained domestic
establishment there (not claimed by another person living in it). **(2)** The specified percentage is 100% for a northern
zone and 50% for an intermediate zone.

**(3)** Travel is allowed for at most two trips per individual beginning in the year, apart from trips for medical
services not available locally. **(3.1)** Trip costs count only if not deducted elsewhere or claimed as medical expenses,
for trips by the taxpayer or an eligible family member while resident in the area, and not reimbursed tax-free. **(3.2)**
If the individual has no employer-provided travel benefit, the trip costs for the individual are at most the standard
amount, **(6)** $1,200 (nil if another taxpayer claimed an employer-provided travel benefit for the individual,
**(3.3)**). **(4)** The residency amount is reduced by tax-free board and lodging (6(6)(a)(i)) for times the taxpayer kept a
principal residence outside the zones. **(5)** On any day, an individual lives in only one area.

The zones, days, trip costs (as prescribed by Regulation 7304), employer benefits, income and board and lodging are given;
travel is taken at the percentage of the area where the taxpayer lived when the trips began.
-/

namespace Canteen.ITA.NorthernResidents

open Canteen

inductive Zone where
  | northern
  | intermediate
  deriving Repr, DecidableEq, Inhabited

/-- 110.7(2): the specified percentage. -/
def Zone.percent : Zone → Nat
  | .northern => 100
  | .intermediate => 50

/-- A period lived in one area in the year. -/
structure Period where
  zone : Zone
  days : Nat
  /-- Days of maintaining and living in a self-contained domestic establishment there, not claimed by another. -/
  householdDays : Nat := 0
  deriving Repr, DecidableEq, Inhabited

/-- A trip by the taxpayer or an eligible family member. -/
structure Trip where
  /-- Who travelled (the taxpayer or an eligible family member). -/
  traveller : String
  /-- The trip cost under Regulation 7304, after (3.1). -/
  cost : Cents
  /-- To obtain medical services not available locally: outside the two-trip limit. -/
  medical : Bool := false
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  /-- The longest run of consecutive months lived in the zones, beginning or ending in the year. -/
  consecutiveMonths : Nat
  income : Cents
  periods : List Period
  /-- (4): tax-free board and lodging while keeping a principal residence outside the zones. -/
  boardAndLodging : Cents := 0
  /-- The area where the taxpayer lived when the trips began. -/
  travelZone : Zone := .northern
  trips : List Trip := []
  /-- Travellers with an employer-provided travel benefit (others are limited to the standard amount). -/
  withEmployerBenefit : List String := []
  deriving Repr, DecidableEq, Inhabited

def Facts.qualifies (f : Facts) : Bool := 6 ≤ f.consecutiveMonths

/-- (1)(b)(ii) for one period: the percentage of $11 a day, and $11 a day more for a household. -/
def Period.amount (p : Period) : Cents := p.zone.percent * (1100 * p.days + 1100 * p.householdDays) / 100

/-- 110.7(1)(b) with (4): the residency deduction. -/
def residency (f : Facts) : Cents :=
  if f.qualifies then min (f.income * 20 / 100) ((f.periods.map Period.amount).sum - f.boardAndLodging) else 0

/-- (3): a traveller's trips that count, the first two that are not medical and every medical one. -/
def countable (ts : List Trip) : List Trip :=
  (ts.filter (·.medical)) ++ ((ts.filter (!·.medical)).take 2)

/-- The trip costs counted for one traveller, with the (3.2) standard amount where there is no employer benefit. -/
def travellerCosts (f : Facts) (who : String) : Cents :=
  let c := ((countable (f.trips.filter (·.traveller == who))).map (·.cost)).sum
  if f.withEmployerBenefit.contains who then c else min c 120000

/-- 110.7(1)(a): the travel deduction. -/
def travel (f : Facts) : Cents :=
  if f.qualifies then
    f.travelZone.percent * ((f.trips.map (·.traveller)).eraseDups.map (travellerCosts f)).sum / 100
  else 0

def deduction (f : Facts) : Cents := residency f + travel f

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨f.qualifies,
    [⟨if f.qualifies then "Lived in the zones at least six consecutive months." else "Not six consecutive months in the zones.",
        "ITA 110.7(1)"⟩,
      ⟨s!"Residency deduction {c (residency f)}; travel deduction {c (travel f)}.", "ITA 110.7(1)(a), (b), (2) to (4)"⟩],
    ["the zones", "the days", "the trip costs", "employer travel benefits"]⟩

/-! ## Truths -/

/-- Under six months, no deduction. -/
theorem short_stay (f : Facts) (h : f.consecutiveMonths < 6) : deduction f = 0 := by
  have : f.qualifies = false := by simp [Facts.qualifies]; omega
  simp [deduction, residency, travel, this]

/-- The residency deduction is at most 20% of income. -/
theorem residency_le (f : Facts) : residency f ≤ f.income * 20 / 100 := by
  unfold residency; split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- An intermediate zone gives half of a northern one. -/
theorem intermediate_half (d h : Nat) :
    ({ zone := .intermediate, days := d, householdDays := h } : Period).amount * 2 ≤
      ({ zone := .northern, days := d, householdDays := h } : Period).amount := by
  have key : ∀ x : Nat, 50 * x / 100 * 2 ≤ 100 * x / 100 := by intro x; omega
  exact key _

/-- A year in a northern zone keeping a home there: $22 a day, $8,030. -/
theorem full_year_northern : ({ zone := .northern, days := 365, householdDays := 365 } : Period).amount = 803000 := rfl

/-- Only two ordinary trips per traveller count. -/
theorem two_trips (ts : List Trip) : ((ts.filter (!·.medical)).take 2).length ≤ 2 := List.length_take_le _ _

/-- `explain` concludes whether the taxpayer qualifies. -/
theorem explain_sound (f : Facts) : (explain f).conclusion = f.qualifies := rfl

end Canteen.ITA.NorthernResidents
