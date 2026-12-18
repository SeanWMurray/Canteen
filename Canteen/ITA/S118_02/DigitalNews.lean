import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The digital news subscription credit (118.02)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-118.02.txt`):

**118.02(1)** A *digital news subscription* is an agreement with a qualified Canadian journalism organization giving
access to its content in digital form, that content being primarily written news, where the organization holds no
broadcasting licence. A *qualifying subscription expense* for a year is the amount paid in the year for one; if the
subscription also gives access to non-digital content or content of others, the amount counted is at most (a) the cost of
a comparable digital-only subscription with the organization, or (b) if there is none, half the amount paid.
**(2)** For a taxation year before 2025 the individual may deduct A × B: A the appropriate percentage (15%) and B the
lesser of $500 and the year's qualifying subscription expenses. **(3)** If several individuals may deduct for the same
expense, the total deducted may not exceed what one could deduct alone; failing agreement the Minister fixes the shares.
**(4)** If amounts under an agreement stop qualifying while the Minister has published under 241(3.4)(b) that they
qualify, they are deemed to keep qualifying, to the same extent, until the end of the calendar year in which the Minister
publishes that they no longer do.

Whether an agreement meets the definition, and whether the Minister listed or delisted it, are facts.
-/

namespace Canteen.ITA.DigitalNews

open Canteen

/-- One subscription's payments in the year. -/
structure Subscription where
  paid : Cents
  /-- It meets the definition of a digital news subscription. -/
  qualifies : Bool := true
  /-- It also gives access to non-digital content or content of other organizations. -/
  bundled : Bool := false
  /-- The cost of a comparable digital-only subscription with the organization, if there is one. -/
  comparable : Option Cents := none
  /-- 118.02(4): it stopped qualifying while the Minister listed it as qualifying. -/
  listedWhenCeased : Bool := false
  /-- The calendar year in which the Minister published that it no longer qualifies (`none` if not yet). -/
  delistedIn : Option Nat := none
  deriving Repr, DecidableEq, Inhabited

/-- 118.02(4): deemed to qualify in the year. -/
def deemed (year : Nat) (s : Subscription) : Bool :=
  !s.qualifies && s.listedWhenCeased && match s.delistedIn with
    | none => true
    | some d => decide (year ≤ d)

/-- 118.02(1): the qualifying subscription expense. -/
def expense (year : Nat) (s : Subscription) : Cents :=
  if s.qualifies || deemed year s then
    if s.bundled then
      match s.comparable with
      | some c => min s.paid c
      | none => s.paid / 2
    else s.paid
  else 0

def total (year : Nat) (subs : List Subscription) : Cents := (subs.map (expense year)).sum

/-- 118.02(2): the credit, 15% of up to $500, for years before 2025. -/
def credit (year : Nat) (subs : List Subscription) : Cents :=
  if year < 2025 then 15 * min 50000 (total year subs) / 100 else 0

/-- 118.02(3): the deductions of several individuals for the same expense together stay within one's. -/
def sharedOk (claims : List Cents) (most : Cents) : Bool := decide (claims.sum ≤ most)

def explain (year : Nat) (subs : List Subscription) : Finding :=
  let c := formatCents
  ⟨credit year subs > 0,
    [⟨s!"Qualifying subscription expenses {c (total year subs)}.", "ITA 118.02(1), (4)"⟩,
      ⟨s!"Credit {c (credit year subs)}{if year < 2025 then "" else " (none after 2024)"}.", "ITA 118.02(2)"⟩],
    ["whether each agreement meets the definition", "the Minister's listing", "the comparable digital price"]⟩

/-! ## Truths -/

/-- The credit is at most $75. -/
theorem credit_le (year : Nat) (subs : List Subscription) : credit year subs ≤ 7500 := by
  have key : ∀ m : Nat, m ≤ 50000 → 15 * m / 100 ≤ 7500 := by intro m h; omega
  unfold credit; split
  · exact key _ (Nat.min_le_left _ _)
  · exact Nat.zero_le _

/-- There is no credit after 2024. -/
theorem after_2024 (year : Nat) (subs : List Subscription) (h : 2025 ≤ year) : credit year subs = 0 := by
  simp [credit, show ¬ year < 2025 by omega]

/-- Never more is counted than was paid. -/
theorem expense_le (year : Nat) (s : Subscription) : expense year s ≤ s.paid := by
  unfold expense; split
  · split
    · split
      · exact Nat.min_le_left _ _
      · exact Nat.div_le_self _ _
    · exact Nat.le_refl _
  · exact Nat.zero_le _

/-- A bundle with no comparable digital-only offer counts at half. -/
theorem bundled_half (year : Nat) (s : Subscription) (hq : s.qualifies = true) (hb : s.bundled = true)
    (hc : s.comparable = none) : expense year s = s.paid / 2 := by
  simp [expense, hq, hb, hc]

/-- After the year of delisting, a lapsed subscription counts for nothing. -/
theorem delisted (year d : Nat) (s : Subscription) (hq : s.qualifies = false) (hd : s.delistedIn = some d)
    (h : d < year) : expense year s = 0 := by
  simp [expense, deemed, hq, hd, show ¬ year ≤ d by omega]

/-- `explain` concludes a credit exactly when there is one. -/
theorem explain_sound (year : Nat) (subs : List Subscription) :
    (explain year subs).conclusion = decide (credit year subs > 0) := rfl

end Canteen.ITA.DigitalNews
