import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The multigenerational home renovation tax credit (122.92)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-122.92.txt`):

**122.92(1)** A *qualifying individual* has reached 65 before the end of the year, or 18 and is eligible for the
disability tax credit (118.3, ignoring 118.3(1)(c)). A *qualifying renovation* of an eligible dwelling of a qualifying
individual is enduring and integral to the dwelling and undertaken so that the qualifying individual can live there with
a qualifying relation by establishing a *secondary unit* (self-contained, with private entrance, kitchen, bathroom and
sleeping area, meeting local and prescribed requirements) for one of them. An *eligible dwelling* is a housing unit in
Canada owned by the qualifying individual or relation (or a trust for them) and ordinarily inhabited, or expected to be
within 12 months after the renovation, by both. An *eligible individual* lives or intends to live there and is the
qualifying individual, their cohabiting spouse or a qualifying relation, or is a qualifying relation who owns it. A
*qualifying expenditure* is a reasonable outlay directly attributable to the renovation, made before it is completed, for
goods, services, permits or equipment rental, but not for routine repair or maintenance, household appliances, home
entertainment devices, housekeeping, security, gardening or similar services, financing costs, goods or services from a
non-arm's-length person not registered for GST/HST, or amounts reasonably considered reimbursed.
**(2)** A beneficiary's qualifying expenditures include a trust's outlays attributable to the dwelling, if they would
qualify and the trust has notified the beneficiary. **(3)** An eligible individual who files and claims for the year in
which the renovation ends is deemed to have paid on account of tax A × B: A the appropriate percentage (248(1), the lowest
rate in 117(2): 15% to 2024, 14.5% for 2025 under the amending Act, 14% after) and B the least of $50,000, the qualifying expenditures, and nil if not resident in
Canada throughout the year. **(4)** (a) There is one qualifying renovation per qualifying individual's lifetime; (b) at
most $50,000 of expenditures may be claimed by everyone for the same renovation; (c) failing agreement the Minister fixes
the shares. **(5)** On bankruptcy the calendar year stands for the taxation year. **(6)** On death the individual is
deemed resident to the end of the year, of the age then reached, still the spouse of a survivor who has not repartnered,
and a return filed by the legal representative is theirs.

Who resides where, ownership, relationships and the nature of each outlay are facts; ages and residence are taken as
adjusted by 122.92(6), and the year as adjusted by 122.92(5).
-/

namespace Canteen.ITA.Multigenerational

open Canteen

/-- The appropriate percentage (248(1)), in tenths of a percent. -/
def appropriate (year : Nat) : Nat := if year ≤ 2024 then 150 else if year = 2025 then 145 else 140

/-- 122.92(1): a qualifying individual, by age at the end of the year and disability credit eligibility. -/
def qualifying (age : Nat) (disabilityCredit : Bool) : Bool := 65 ≤ age || (18 ≤ age && disabilityCredit)

/-- What an outlay was for. -/
inductive Kind where
  | goodsOrServices
  | routineRepair
  | appliance
  | entertainment
  | housekeeping
  | financing
  /-- From a non-arm's-length person not registered for GST/HST. -/
  | relatedUnregistered
  | reimbursed
  deriving Repr, DecidableEq, Inhabited

/-- One outlay. -/
structure Outlay where
  amount : Cents
  kind : Kind := .goodsOrServices
  /-- Made or incurred before the renovation was completed. -/
  beforeCompletion : Bool := true
  /-- 122.92(2): made by a trust; whether the trust notified the beneficiary. `none` if made by the individual. -/
  byTrust : Option Bool := none
  deriving Repr, DecidableEq, Inhabited

/-- 122.92(1), (2): the qualifying expenditure in an outlay. -/
def qualifyingExpenditure (o : Outlay) : Cents :=
  if o.kind = .goodsOrServices && o.beforeCompletion && o.byTrust.getD true then o.amount else 0

/-- One claim. -/
structure Claim where
  year : Nat
  /-- The qualifying individual's age at the end of the year, and disability credit eligibility. -/
  age : Nat
  disabilityCredit : Bool := false
  /-- Enduring and integral, and establishing a secondary unit so the two can live together. -/
  qualifyingRenovation : Bool := true
  /-- An eligible dwelling, and the claimant an eligible individual for it. -/
  eligibleDwelling : Bool := true
  eligibleIndividual : Bool := true
  /-- The renovation ended in the year. -/
  endedInYear : Bool := true
  residentThroughout : Bool := true
  /-- 122.92(4)(a): an earlier qualifying renovation has been claimed for this qualifying individual. -/
  earlierRenovation : Bool := false
  outlays : List Outlay := []
  deriving Repr, DecidableEq, Inhabited

def total (c : Claim) : Cents := (c.outlays.map qualifyingExpenditure).sum

def Claim.allowed (c : Claim) : Bool :=
  qualifying c.age c.disabilityCredit && c.qualifyingRenovation && c.eligibleDwelling && c.eligibleIndividual &&
    c.endedInYear && c.residentThroughout && !c.earlierRenovation

/-- 122.92(3): the credit. -/
def credit (c : Claim) : Cents :=
  if c.allowed then appropriate c.year * min 5000000 (total c) / 1000 else 0

/-- 122.92(4)(b): the expenditures claimed by everyone for one renovation stay within $50,000. -/
def sharedOk (claimed : List Cents) : Bool := decide (claimed.sum ≤ 5000000)

def explain (c : Claim) : Finding :=
  let f := formatCents
  ⟨credit c > 0,
    [⟨s!"Qualifying individual: {qualifying c.age c.disabilityCredit}; renovation, dwelling and claimant qualify: {c.qualifyingRenovation && c.eligibleDwelling && c.eligibleIndividual}.", "ITA 122.92(1)"⟩,
      ⟨s!"Qualifying expenditures {f (total c)}; earlier renovation: {c.earlierRenovation}.", "ITA 122.92(1), (2), (4)(a)"⟩,
      ⟨s!"Credit {f (credit c)}.", "ITA 122.92(3)"⟩],
    ["ages and disability eligibility", "ownership and residence of the dwelling", "the nature of each outlay"]⟩

/-! ## Truths -/

/-- The credit is at most $7,500. -/
theorem credit_le (c : Claim) : credit c ≤ 750000 := by
  have hp : appropriate c.year ≤ 150 := by unfold appropriate; split <;> (try split) <;> decide
  have key : ∀ p m : Nat, p ≤ 150 → m ≤ 5000000 → p * m / 1000 ≤ 750000 := by
    intro p m hp hm
    exact Nat.div_le_of_le_mul (Nat.le_trans (Nat.mul_le_mul hp hm) (by decide))
  unfold credit; split
  · exact key _ _ hp (Nat.min_le_left _ _)
  · exact Nat.zero_le _

/-- From 2026 the credit is at most $7,000. -/
theorem credit_le_2026 (c : Claim) (h : 2026 ≤ c.year) : credit c ≤ 700000 := by
  have hp : appropriate c.year = 140 := by simp [appropriate, show ¬ c.year ≤ 2024 by omega, show c.year ≠ 2025 by omega]
  have key : ∀ m : Nat, m ≤ 5000000 → 140 * m / 1000 ≤ 700000 := by intro m h; omega
  unfold credit; split
  · rw [hp]; exact key _ (Nat.min_le_left _ _)
  · exact Nat.zero_le _

/-- Only one renovation per qualifying individual. -/
theorem once (c : Claim) (h : c.earlierRenovation = true) : credit c = 0 := by
  simp [credit, Claim.allowed, h]

/-- A 40-year-old without the disability credit is not a qualifying individual. -/
theorem adult_needs_disability : qualifying 40 false = false := by decide

/-- Excluded outlays count for nothing. -/
theorem excluded (o : Outlay) (h : o.kind ≠ .goodsOrServices) : qualifyingExpenditure o = 0 := by
  simp [qualifyingExpenditure, h]

/-- `explain` concludes a credit exactly when there is one. -/
theorem explain_sound (c : Claim) : (explain c).conclusion = decide (credit c > 0) := rfl

end Canteen.ITA.Multigenerational
