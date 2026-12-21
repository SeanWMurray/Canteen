import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Principal residence: years away because of a job relocation (54.1)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-54.1.txt`):

**54.1(1)** A year in which a taxpayer does not ordinarily inhabit their home because their (or their spouse's or
common-law partner's) place of employment with an unrelated employer was relocated does not count toward the four
preceding years that paragraph (d) of the definition *principal residence* in section 54 allows a 45(2) election to
cover, if (a) the taxpayer moves back in while still employed by that employer or by the end of the year after the
employment ends, or (b) the taxpayer dies while so employed. **(2)** The home is a housing unit owned or leased by the
taxpayer, or a co-operative housing share bought only to live there, that was always at least 40 km farther from the
new place of employment than the taxpayer's new residences.

The employer relationship, distances, and the years of employment, return and death are given.
-/

namespace Canteen.ITA.JobRelocation

open Canteen

structure Facts where
  employerRelated : Bool
  /-- How much farther the home is from the new workplace than the new residence, in km (the least over the period). -/
  extraDistanceKm : Nat
  /-- The year the employment with that employer ended, if it has. -/
  employmentEnded : Option Nat
  /-- The year the taxpayer moved back in, if ever. -/
  returned : Option Nat
  diedWhileEmployed : Bool
  deriving Repr, DecidableEq

/-- (2): the home qualifies by distance. -/
def farEnough (f : Facts) : Bool := decide (40 ≤ f.extraDistanceKm)

/-- (1)(a), (b): the return or death condition. -/
def returnCondition (f : Facts) : Bool :=
  f.diedWhileEmployed ||
    match f.returned, f.employmentEnded with
    | some r, some e => decide (r ≤ e + 1)
    | some _, none => true
    | none, _ => false

/-- Whether the years away are excluded from the four-year count. -/
def excluded (f : Facts) : Bool := !f.employerRelated && farEnough f && returnCondition f

/-- The years away that count toward the four-year limit of paragraph (d). -/
def countedYears (f : Facts) (yearsAway : Nat) : Nat := if excluded f then 0 else yearsAway

/-- Whether a 45(2) election can still shelter all the years away (the four-year limit in paragraph (d)). -/
def fullyCovered (f : Facts) (yearsAway : Nat) : Bool := decide (countedYears f yearsAway ≤ 4)

def explain (f : Facts) (yearsAway : Nat) : Finding :=
  ⟨fullyCovered f yearsAway,
    [⟨if farEnough f then "The home is at least 40 km farther from the new workplace."
        else "The home is not 40 km farther from the new workplace.", "ITA 54.1(2)"⟩,
     ⟨if excluded f then "The years away do not count toward the four-year limit."
        else "The years away count toward the four-year limit.", "ITA 54.1(1)"⟩],
    ["the employer relationship", "the distances", "the years of employment, return and death"]⟩

/-! ## Truths -/

/-- With a related employer the years away always count. -/
theorem related_counts (f : Facts) (n : Nat) (h : f.employerRelated = true) : countedYears f n = n := by
  simp [countedYears, excluded, h]

/-- Four years away are always covered. -/
theorem four_ok (f : Facts) (n : Nat) (h : n ≤ 4) : fullyCovered f n = true := by
  unfold fullyCovered countedYears
  split
  · simp
  · simp [h]

/-- Dying while employed meets the return condition. -/
theorem death_ok (f : Facts) (h : f.diedWhileEmployed = true) : returnCondition f = true := by
  simp [returnCondition, h]

/-- `explain` concludes coverage exactly when the years are covered. -/
theorem explain_sound (f : Facts) (n : Nat) : (explain f n).conclusion = fullyCovered f n := rfl

end Canteen.ITA.JobRelocation
