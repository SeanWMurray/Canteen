import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The home accessibility tax credit: who, what and how much (118.041)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-118.041.txt`):

**118.041(1)** A *qualifying individual* has reached 65 before the end of the year or is eligible for the disability tax
credit (ignoring 118.3(1)(c)). An *eligible individual* for one is their spouse or common-law partner, someone entitled
to the disability credit transfer under 118.3(2), or, for one 65 or older, someone who claims or could claim the
eligible dependant or a caregiver amount for them. An *eligible dwelling* is a housing unit in Canada owned by the
individual (or a trust for them, or through cooperative housing shares) and ordinarily inhabited in the year by the
qualifying individual, or by the eligible individual and the qualifying individual where the latter does not own and
inhabit another unit in Canada throughout the year. A *qualifying renovation* is enduring and integral and undertaken to
give the qualifying individual access to, or mobility or function within, the dwelling, or to reduce the risk of harm. A
*qualifying expenditure* is directly attributable to one, for goods or services of the year, permits or equipment rental,
but not (a) property usable independently, (b) routine repair or maintenance, (c) household appliances, (d) home
entertainment devices, (e) housekeeping, security, gardening and similar services, (f) financing, (g) outlays primarily
to keep or raise the dwelling's value, (h) outlays to earn income, (i) goods or services from a non-arm's-length person
not registered for GST/HST, (j) amounts reimbursed other than by government assistance, or (k) amounts claimed as
medical expenses under 118.2. **(2)** A share of an outlay by a condominium, cooperative or trust counts if it would
qualify and the individual or qualifying individual has been notified in writing. **(3)** The deduction is A × B: A
the appropriate percentage and B the lesser of $20,000 and the year's qualifying expenditures for the dwelling.
**(5)** (a) At most $20,000 a year may be claimed by everyone for one qualifying individual, and (b) for one dwelling
with several qualifying individuals; (c) failing agreement the Minister fixes the shares. **(6)**, **(7)** On bankruptcy
the calendar year counts, and someone who dies in the year in which they would have turned 65 is deemed 65 from its
start.

Ownership, residence, relationships and the nature of each outlay are facts; ages are taken as adjusted by (7).
`SmallCredits` (118.041(3)) takes the expenditures as given; this module decides them.
-/

namespace Canteen.ITA.HomeAccessibility

open Canteen

/-- The appropriate percentage (248(1)), in tenths of a percent. -/
def appropriate (year : Nat) : Nat := if year ≤ 2024 then 150 else if year = 2025 then 145 else 140

/-- 118.041(1): a qualifying individual. -/
def qualifying (age : Nat) (disabilityCredit : Bool) : Bool := 65 ≤ age || disabilityCredit

/-- What an outlay was for, with the exclusions of 118.041(1)(a) to (i) and (k). -/
inductive Kind where
  | goodsOrServices
  | independentUse
  | routineRepair
  | appliance
  | entertainment
  | housekeeping
  | financing
  | valueIncrease
  | incomeEarning
  | relatedUnregistered
  | medicalClaimed
  deriving Repr, DecidableEq, Inhabited

/-- One outlay. -/
structure Outlay where
  amount : Cents
  kind : Kind := .goodsOrServices
  /-- Reimbursed otherwise than by government assistance (118.041(1)(j)). -/
  reimbursed : Cents := 0
  /-- Government grants, subsidies, forgivable loans or tax deductions received for it (no reduction). -/
  governmentAssistance : Cents := 0
  /-- 118.041(2): made by a condominium, cooperative or trust; whether the written notice was given. -/
  byEntity : Option Bool := none
  deriving Repr, DecidableEq, Inhabited

/-- 118.041(1), (2): the qualifying expenditure in an outlay. -/
def qualifyingExpenditure (o : Outlay) : Cents :=
  if o.kind = .goodsOrServices && o.byEntity.getD true then o.amount - o.reimbursed else 0

/-- One claim for one dwelling. -/
structure Claim where
  year : Nat
  /-- The qualifying individual's age at the end of the year, and disability credit eligibility. -/
  age : Nat
  disabilityCredit : Bool := false
  /-- The claimant is the qualifying individual (otherwise an eligible individual for them). -/
  self : Bool := true
  /-- If not: the claimant is an eligible individual for the qualifying individual. -/
  eligibleIndividual : Bool := false
  /-- The claimant (or a trust for them, or through cooperative shares) owns the unit. -/
  owned : Bool := true
  /-- Ordinarily inhabited in the year by the qualifying individual (and the claimant, if not the same). -/
  inhabited : Bool := true
  /-- The qualifying individual owns and inhabits another unit in Canada throughout the year. -/
  qualifyingHasOwnHome : Bool := false
  /-- Enduring, integral, and for access, mobility or function, or to reduce the risk of harm. -/
  qualifyingRenovation : Bool := true
  outlays : List Outlay := []
  deriving Repr, DecidableEq, Inhabited

/-- 118.041(1): an eligible dwelling of the claimant. -/
def Claim.eligibleDwelling (c : Claim) : Bool :=
  c.owned && c.inhabited && (c.self || (c.eligibleIndividual && !c.qualifyingHasOwnHome))

def Claim.allowed (c : Claim) : Bool :=
  qualifying c.age c.disabilityCredit && c.eligibleDwelling && c.qualifyingRenovation

def total (c : Claim) : Cents := (c.outlays.map qualifyingExpenditure).sum

/-- 118.041(3): the credit. -/
def credit (c : Claim) : Cents :=
  if c.allowed then appropriate c.year * min 2000000 (total c) / 1000 else 0

/-- 118.041(5)(a), (b): the expenditures claimed by everyone for one qualifying individual or dwelling in a year. -/
def sharedOk (claimed : List Cents) : Bool := decide (claimed.sum ≤ 2000000)

def explain (c : Claim) : Finding :=
  let f := formatCents
  ⟨credit c > 0,
    [⟨s!"Qualifying individual: {qualifying c.age c.disabilityCredit}; eligible dwelling: {c.eligibleDwelling}; qualifying renovation: {c.qualifyingRenovation}.", "ITA 118.041(1)"⟩,
      ⟨s!"Qualifying expenditures {f (total c)}.", "ITA 118.041(1), (2)"⟩,
      ⟨s!"Credit {f (credit c)}.", "ITA 118.041(3)"⟩],
    ["ages and disability eligibility", "ownership and residence", "the purpose of the renovation and each outlay"]⟩

/-! ## Truths -/

/-- The credit is at most $3,000. -/
theorem credit_le (c : Claim) : credit c ≤ 300000 := by
  have hp : appropriate c.year ≤ 150 := by unfold appropriate; split <;> (try split) <;> decide
  have key : ∀ p m : Nat, p ≤ 150 → m ≤ 2000000 → p * m / 1000 ≤ 300000 := by
    intro p m hp hm
    exact Nat.div_le_of_le_mul (Nat.le_trans (Nat.mul_le_mul hp hm) (by decide))
  unfold credit; split
  · exact key _ _ hp (Nat.min_le_left _ _)
  · exact Nat.zero_le _

/-- Government assistance does not reduce the expenditure. -/
theorem grant_ignored (o : Outlay) (g : Cents) :
    qualifyingExpenditure { o with governmentAssistance := g } = qualifyingExpenditure o := rfl

/-- Excluded outlays count for nothing. -/
theorem excluded (o : Outlay) (h : o.kind ≠ .goodsOrServices) : qualifyingExpenditure o = 0 := by
  simp [qualifyingExpenditure, h]

/-- A relative's home is not eligible while the qualifying individual owns and lives in their own. -/
theorem own_home (c : Claim) (hs : c.self = false) (h : c.qualifyingHasOwnHome = true) : credit c = 0 := by
  simp [credit, Claim.allowed, Claim.eligibleDwelling, hs, h]

/-- A renovation that is not for access or safety gets nothing. -/
theorem not_accessibility (c : Claim) (h : c.qualifyingRenovation = false) : credit c = 0 := by
  simp [credit, Claim.allowed, h]

/-- `explain` concludes a credit exactly when there is one. -/
theorem explain_sound (c : Claim) : (explain c).conclusion = decide (credit c > 0) := rfl

end Canteen.ITA.HomeAccessibility
