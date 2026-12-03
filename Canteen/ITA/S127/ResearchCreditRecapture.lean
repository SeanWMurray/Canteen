import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 127(27) to (35): recapture of SR&ED investment tax credits

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127-27-35.txt`):

**127(27)** A taxpayer that, within 10 years of acquiring property whose cost earned an SR&ED investment tax credit,
converts it (or a property incorporating it) to commercial use or disposes of it, adds to its tax the lesser of the
credit and the credit rate applied to the proceeds (at arm's length) or the fair market value (on a conversion or a
non-arm's length disposition): 25% of that for first term shared-use equipment, 50% for second term. **(32)** The cost is
only what was paid to acquire it. **(29)** A taxpayer that transferred the qualified expenditure to another under
127(13) recaptures, on the same events, the lesser of the transferee's credit and its rate times the proceeds or value,
less any (27) recapture. **(33), (34), (35)** A sale to a non-arm's length purchaser that will use it in SR&ED is not a
recapture event; the purchaser recaptures the original user's credit when it converts or disposes of the property
within the original user's 10 years. **(28), (30), (31)** A partnership's recapture reduces its credit (127(8)), any
excess being added to its members' tax by their shares.

Amounts are given. Rates are in basis points; amounts are rounded down to the cent.
-/

namespace Canteen.ITA.ResearchCreditRecapture

inductive SharedUse where
  | none
  | firstTerm
  | secondTerm
  deriving Repr, DecidableEq, Inhabited

/-- The share of the proceeds or value counted: all of it, 25% or 50% for shared-use equipment (other than for a
property that incorporates it). -/
def SharedUse.pct : SharedUse → Nat
  | .none => 100
  | .firstTerm => 25
  | .secondTerm => 50

structure Event where
  /-- (e): the investment tax credit in respect of the property. -/
  credit : Cents
  /-- (f): the total of the credit rates applied to it (basis points). -/
  rateBp : Nat
  /-- The taxation years since it was acquired (10 at most). -/
  yearsSince : Nat
  /-- A disposition to an arm's length person (proceeds), as opposed to a conversion to commercial use or a non-arm's
  length disposition (fair market value). -/
  armsLengthSale : Bool
  proceeds : Cents := 0
  fairMarketValue : Cents := 0
  sharedUse : SharedUse := .none
  /-- The property disposed of is another property that incorporates it. -/
  incorporated : Bool := false
  /-- (33): disposed of to a non-arm's length purchaser for whom its cost would be an SR&ED capital expenditure. -/
  toRelatedResearcher : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- The proceeds or value the rate applies to. -/
def Event.base (e : Event) : Cents :=
  let amount := if e.armsLengthSale then e.proceeds else e.fairMarketValue
  if e.incorporated then amount else e.sharedUse.pct * amount / 100

/-- 127(27), (33): the amount added to tax. -/
def Event.recapture (e : Event) : Cents :=
  if 10 < e.yearsSince || e.toRelatedResearcher then 0 else min e.credit (e.rateBp * e.base / 10000)

/-- 127(29): the transferor's recapture of the credit it transferred: the lesser of the transferee's credit and the
transferee's rate times the proceeds or value, less the (27) recapture. -/
def transferorRecapture (transfereeCredit : Cents) (transfereeRateBp : Nat) (proceedsOrValue ownRecapture : Cents) : Cents :=
  min transfereeCredit (transfereeRateBp * proceedsOrValue / 10000 - ownRecapture)

/-- 127(34): the non-arm's length purchaser's recapture of the original user's credit (within the original user's 10
years). -/
def purchaserRecapture (originalCredit : Cents) (originalRateBp : Nat) (proceedsOrValue : Cents) (withinTenYears : Bool) : Cents :=
  if withinTenYears then min originalCredit (originalRateBp * proceedsOrValue / 10000) else 0

/-- 127(28), (30): a partnership's recaptures reduce its 127(8) amount; the excess is added to the members' tax by their
shares (basis points). Returns the reduced 127(8) amount and the member's addition. -/
def partnership (amount8 recaptures : Cents) (memberShareBp : Nat) : Cents × Cents :=
  (amount8 - recaptures, (recaptures - amount8) * memberShareBp / 10000)

def explain (e : Event) : Finding :=
  ⟨e.recapture > 0, [⟨s!"Investment tax credit recaptured: {formatCents e.recapture} of {formatCents e.credit}.",
    "ITA 127(27)"⟩], []⟩

/-! ## Truths -/

/-- Never more than the credit. -/
theorem recapture_le (e : Event) : e.recapture ≤ e.credit := by
  unfold Event.recapture; split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

/-- After 10 years, nothing. -/
theorem after_ten (e : Event) (h : 10 < e.yearsSince) : e.recapture = 0 := by
  simp [Event.recapture, h]

/-- (33): a sale to a related researcher triggers nothing (the purchaser recaptures later, (34)). -/
theorem related_researcher (e : Event) (h : e.toRelatedResearcher = true) : e.recapture = 0 := by
  simp [Event.recapture, h]

/-- Sold for what it cost, at the rate the credit was earned: the whole credit comes back. -/
theorem full_price (e : Event) (h : e.credit ≤ e.rateBp * e.base / 10000) (hy : e.yearsSince ≤ 10)
    (hr : e.toRelatedResearcher = false) : e.recapture = e.credit := by
  have : ¬ (10 < e.yearsSince) := Nat.not_lt.mpr hy
  simp [Event.recapture, this, hr, Nat.min_eq_left h]

/-- (30): the partnership's 127(8) amount and the members' additions never both arise. -/
theorem partnership_either (a r : Cents) (s : Nat) : (partnership a r s).1 = 0 ∨ (partnership a r s).2 = 0 := by
  unfold partnership; simp only
  rcases Nat.le_total r a with h | h
  · right; rw [Nat.sub_eq_zero_of_le h]; simp
  · left; exact Nat.sub_eq_zero_of_le h

end Canteen.ITA.ResearchCreditRecapture
