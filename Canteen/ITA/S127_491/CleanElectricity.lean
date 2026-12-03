import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 127.491: the clean electricity investment tax credit

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127.491.txt`):

**127.491(1), (2)** A qualifying entity filing the prescribed form by its filing-due date receives the specified percentage
of the capital cost of clean electricity property acquired in the year: 15% from April 16, 2024 to 2034, nil before and
after. A taxable Canadian corporation or qualifying trust is deemed to have paid it on account of tax; **(3)** a
tax-exempt entity (a provincial Crown corporation, a municipal corporation, a pension investment corporation and the like)
is paid it by the Minister if it agrees to be bound by the Act. **127.46(2)** The rate is 10 points lower without the
labour election. **(15)** Not for tax shelter investments.

**(16), (17)** If the property is disposed of, converted or exported within 10 years (20 for natural gas equipment), the
taxpayer repays (A − B) × C/D: the credit less what it already repaid under (18), times the proceeds (arm's length) or
value, up to the capital cost, over the capital cost. **(18)** If a natural gas system's average actual emission intensity
over its compliance period exceeds 68.5 tonnes of CO2 per gigawatt hour, the credits for its equipment are repaid (less
what (17) already took).

The capital cost (net of assistance), dates and intensities are given. Percentages are rounded down to the cent.
-/

namespace Canteen.ITA.CleanElectricity

/-- "specified percentage", in percent, by year acquired (`afterApril16`: 2024 property acquired from April 16). -/
def rate (year : Nat) (afterApril16 : Bool := true) : Nat :=
  if year < 2024 then 0 else if year == 2024 && !afterApril16 then 0 else if year ≤ 2034 then 15 else 0

inductive Entity where
  /-- A taxable Canadian corporation or a qualifying trust: deemed paid on account of tax. -/
  | taxable
  /-- A tax-exempt qualifying corporation: paid by the Minister, if it agreed to be bound (3). -/
  | exempt (agreed : Bool)
  deriving Repr, DecidableEq, Inhabited

structure Property where
  entity : Entity := .taxable
  year : Nat
  afterApril16 : Bool := true
  capitalCost : Cents
  labourElected : Bool := true
  taxShelter : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Property.eligible (p : Property) : Bool :=
  !p.taxShelter && match p.entity with
    | .taxable => true
    | .exempt agreed => agreed

def Property.appliedRate (p : Property) : Nat :=
  if p.labourElected then rate p.year p.afterApril16 else rate p.year p.afterApril16 - 10

/-- 127.491(2): the credit. -/
def Property.credit (p : Property) : Cents := if p.eligible then p.appliedRate * p.capitalCost / 100 else 0

/-- (17): the recapture: (A − B) × C/D, C capped at D. -/
def recapture (credit priorRecovery c d : Cents) : Cents :=
  if d = 0 then 0 else (credit - priorRecovery) * min c d / d

/-- (18): the recovery for a natural gas system whose average intensity (tenths of a tonne per GWh) exceeds 68.5. -/
def gasRecovery (credits priorRecapture : Cents) (intensityTenths : Nat) : Cents :=
  if 685 < intensityTenths then credits - priorRecapture else 0

def explain (p : Property) : Finding :=
  ⟨p.credit > 0, [⟨s!"{p.appliedRate}% of {formatCents p.capitalCost}: {formatCents p.credit}.", "ITA 127.491(1), (2); 127.46(2)"⟩], []⟩

/-! ## Truths -/

theorem rate_le (y : Nat) (b : Bool) : rate y b ≤ 15 := by
  unfold rate
  by_cases h1 : y < 2024
  · simp [h1]
  · by_cases h2 : (y == 2024 && !b) = true
    · simp [h1, h2]
    · by_cases h3 : y ≤ 2034 <;> simp [h1, h2, h3]

/-- At most 15% of the capital cost. -/
theorem credit_le (p : Property) : p.credit ≤ 15 * p.capitalCost / 100 := by
  unfold Property.credit; split
  · have hr : p.appliedRate ≤ 15 := by
      unfold Property.appliedRate; split
      · exact rate_le _ _
      · exact Nat.le_trans (Nat.sub_le _ _) (rate_le _ _)
    exact Nat.div_le_div_right (Nat.mul_le_mul_right _ hr)
  · exact Nat.zero_le _

/-- (3): an exempt entity that has not agreed gets nothing. -/
theorem unagreed (p : Property) (h : p.entity = .exempt false) : p.credit = 0 := by
  simp [Property.credit, Property.eligible, h]

/-- (17): never more than the credit not already repaid. -/
theorem recapture_le (a b c d : Cents) : recapture a b c d ≤ a - b := by
  unfold recapture; split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (Nat.le_trans (Nat.mul_le_mul_left _ (Nat.min_le_right _ _)) (Nat.le_of_eq (Nat.mul_comm _ _)))

end Canteen.ITA.CleanElectricity
