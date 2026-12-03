import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 127.48: the clean hydrogen investment tax credit

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127.48.txt`):

**127.48(1), (2)** A taxable Canadian corporation filing the prescribed form is deemed to have paid the specified
percentage of the capital cost of eligible clean hydrogen property acquired in the year for a clean hydrogen project:
by the project's expected carbon intensity (kg of CO2e per kg of hydrogen), under 0.75: 40%; 0.75 to under 2: 25%; 2 to
under 4: 15%; 4 or more: nil; and for clean ammonia equipment, 15% (nil if 4 or more). Each is halved in 2034 and nil
after. **127.46(2)** Each rate is 10 points lower unless the labour requirements are elected. **(3)** The credit is
treated as deducted (so it reduces capital cost). **(16), (17)** A taxpayer that fails to file its annual compliance
report pays 4% a year (per day) of the credits deducted, up to their total. **(18)** If the average actual carbon
intensity over the compliance period is higher than expected, the difference in rates times the capital cost is added to
tax.

Carbon intensity is given in hundredths; rates are kept in tenths of a percent (12.5% = 125). The capital cost (net of
assistance) is given.
-/

namespace Canteen.ITA.CleanHydrogen

/-- The specified percentage, in tenths of a percent, by carbon intensity (hundredths), year and ammonia equipment. -/
def rate (intensity : Nat) (year : Nat) (ammonia : Bool := false) : Nat :=
  let full := if 400 ≤ intensity then 0 else if ammonia then 150 else if intensity < 75 then 400 else if intensity < 200 then 250 else 150
  if year < 2034 then full else if year == 2034 then full / 2 else 0

structure Property where
  capitalCost : Cents
  intensity : Nat
  year : Nat
  ammonia : Bool := false
  /-- 127.46(2): the labour requirements elected. -/
  labourElected : Bool := true
  deriving Repr, DecidableEq, Inhabited

def Property.appliedRate (p : Property) : Nat :=
  if p.labourElected then rate p.intensity p.year p.ammonia else rate p.intensity p.year p.ammonia - 100

/-- 127.48(2): the credit. -/
def Property.credit (p : Property) : Cents := p.appliedRate * p.capitalCost / 1000

/-- (18): the recovery where the actual carbon intensity is higher. -/
def Property.recovery (p : Property) (actual : Nat) : Cents :=
  let actualRate := if p.labourElected then rate actual p.year p.ammonia else rate actual p.year p.ammonia - 100
  (p.appliedRate - actualRate) * p.capitalCost / 1000

/-- (17): the penalty for a compliance report filed `days` late, on credits `total`: 4% a year, up to the credits. -/
def latePenalty (total : Cents) (days : Nat) : Cents := min total (4 * total * days / 36500)

def explain (p : Property) : Finding :=
  ⟨p.credit > 0, [⟨s!"Carbon intensity {p.intensity / 100}.{p.intensity % 100}: {p.appliedRate / 10}.{p.appliedRate % 10}% of " ++
    s!"{formatCents p.capitalCost}, {formatCents p.credit}.", "ITA 127.48(1) \"specified percentage\", (2); 127.46(2)"⟩], []⟩

/-! ## Truths -/

/-- Never more than 40%. -/
theorem rate_le (i y : Nat) (a : Bool) : rate i y a ≤ 400 := by
  unfold rate; simp only
  have hf : (if 400 ≤ i then 0 else if a then 150 else if i < 75 then 400 else if i < 200 then 250 else 150) ≤ 400 := by
    split <;> (try split) <;> (try split) <;> (try split) <;> omega
  split
  · exact hf
  · split
    · exact Nat.le_trans (Nat.div_le_self _ _) hf
    · exact Nat.zero_le _

/-- Carbon intensity of 4 or more: nil. -/
theorem dirty (i y : Nat) (a : Bool) (h : 400 ≤ i) : rate i y a = 0 := by
  unfold rate; simp [h]

/-- (17): never more than the credits. -/
theorem penalty_le (t : Cents) (d : Nat) : latePenalty t d ≤ t := Nat.min_le_left _ _

/-- (18): no recovery when the actual intensity is in the same tier. -/
theorem same_tier (p : Property) (a : Nat) (h : rate a p.year p.ammonia = rate p.intensity p.year p.ammonia) : p.recovery a = 0 := by
  simp [Property.recovery, Property.appliedRate, h]

end Canteen.ITA.CleanHydrogen
