import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Crystallizing small business corporation shares when the corporation goes public: 48.1

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-48.1.txt`):

**48.1(1)** If an individual owns capital property that is a share of a small business corporation that ceases to be
one immediately after a time because a class of its (or another corporation's) shares is listed on a designated stock
exchange, and the individual elects in prescribed form, then (except for sections 7 and 35, 110(1)(d.1) and 120.4(4)
and (5)) the individual is deemed to dispose of the share at that time for the greater of its adjusted cost base and
the lesser of its fair market value and the amount designated, and to reacquire it at that cost. **(2)** The election
is due by the individual's filing-due date for the year. **(3)** A late election made in prescribed form within two
years after, with an estimate of the penalty paid, is deemed made on time. **(4)** The penalty is the lesser of 1/4 of
1% of the excess of the deemed proceeds over the adjusted cost base for each month or part of a month from the due date
to the election, and $100 for each such month. **(5)** The Minister assesses the penalty and the individual pays any
excess over what it paid.

The listing, the elections and the months are given; the penalty is rounded down to the cent.
-/

namespace Canteen.ITA.GoingPublicElection

open Canteen

structure Share where
  /-- (1)(a)(i), (ii): a small business corporation share that stops qualifying because of a listing. -/
  ceasesOnListing : Bool
  capitalProperty : Bool := true
  adjustedCostBase : Cents
  fairMarketValue : Cents
  /-- The amount designated in the prescribed form. -/
  designated : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (1): whether the election can apply. -/
def Share.eligible (s : Share) : Bool := s.ceasesOnListing && s.capitalProperty

/-- (1)(c): the greater of the adjusted cost base and the lesser of fair market value and the designated amount. -/
def Share.proceeds (s : Share) : Cents := max s.adjustedCostBase (min s.fairMarketValue s.designated)

/-- (1)(c), (d): the capital gain crystallized, and the new cost. -/
def Share.gain (s : Share) : Cents := s.proceeds - s.adjustedCostBase
def Share.newCost (s : Share) : Cents := s.proceeds

/-- (4): the lesser of 1/4 of 1% of the gain a month and $100 a month. -/
def penalty (s : Share) (months : Nat) : Cents := min (s.gain * 25 * months / 10000) (100_00 * months)

/-- (3): a late election is on time if within two years after the due date with the estimated penalty paid. -/
def lateValid (withinTwoYears : Bool) (estimatePaid : Bool) : Bool := withinTwoYears && estimatePaid

/-- (5): what remains payable on assessment. -/
def balanceDue (s : Share) (months : Nat) (paid : Cents) : Cents := penalty s months - paid

theorem proceeds_ge_cost (s : Share) : s.adjustedCostBase ≤ s.proceeds := Nat.le_max_left _ _

theorem proceeds_le_value (s : Share) (h : s.adjustedCostBase ≤ s.fairMarketValue) : s.proceeds ≤ s.fairMarketValue :=
  Nat.max_le.mpr ⟨h, Nat.min_le_left _ _⟩

theorem penalty_capped (s : Share) (m : Nat) : penalty s m ≤ 100_00 * m := Nat.min_le_right _ _

def explain (s : Share) : Finding :=
  let c := formatCents
  ⟨s.eligible,
    [⟨if s.eligible then s!"Elected disposition at {c s.proceeds}: a {c s.gain} gain, new cost {c s.newCost}."
      else "The share did not stop being a small business corporation share on a listing.", "ITA 48.1(1)"⟩], []⟩

end Canteen.ITA.GoingPublicElection
