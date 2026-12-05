import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 18(9.2) to (9.8): prepaid interest of corporations, partnerships and trusts

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-18-9.2-9.8.txt`):

**18(9.2)** A corporation's, partnership's or trust's interest payable on a debt obligation for a year is deemed to be the
lesser of (a) the reasonable interest that would be payable for the year if nothing had been prepaid for the year and
the principal outstanding at each time were reduced by (ii) amounts already paid for later periods and (iii) the excess
of earlier years' interest payable over earlier years' deemed interest, and (b) the excess of all interest payable for
the year and earlier years over earlier years' deemed interest. So prepaid interest is spread over the periods it
covers, and in effect earns a return as a reduction of principal. **(9.3)** On a settlement or extinguishment (or a section
79 surrender), the excess of interest prepaid for later periods plus earlier interest payable over interest deemed
(including for the stub year) reduces the principal for section 79 and the forgiven amount for 80(1). **(9.4)** A payment of
interest for a later period, or for a rate reduction, is interest payable for that period and paid when made. **(9.5)**
Interest that is reasonably consideration for reducing later interest (or later prepayments) is interest for the later
period. **(9.6)** A borrower that assumes a debt takes over its history (and is deemed to have existed throughout, with
the same year end as its first). **(9.7)** A prepayment beyond the present value of the interest it satisfies (discounted at
the debt's rate, or the prescribed rate where not fixed) is neither interest nor a payment of it, but an 18(9.1)(d)
penalty. **(9.8)** Total deemed interest never exceeds total interest payable.

Payable amounts already allocated to their periods under (9.4) and (9.5), reasonableness, rates and balances are given.
Interest on the reduced principal is simple interest for the days of the year at the debt's rate (basis points), rounded
down; (9.7)'s discount is simple. (9.6) is the caller's: supply the debt's history.
-/

namespace Canteen.ITA.PrepaidInterest

/-- A year of the borrower. -/
structure Year where
  days : Nat := 365
  /-- Interest payable for the year's periods (prepayments allocated to the periods they cover, (9.4), (9.5)). -/
  payable : Nat
  /-- (a)(ii): amounts paid before the year's periods for periods after them (the balance through the year). -/
  prepaidForLater : Nat := 0
  /-- The cap on a reasonable amount of interest for the year. -/
  reasonable : Nat
  deriving Repr, DecidableEq

/-- (9.2)(a): the interest on the reduced principal, capped at a reasonable amount. -/
def paraA (principal rateBp : Nat) (y : Year) (excess : Nat) : Nat :=
  min y.reasonable ((principal - (y.prepaidForLater + excess)) * rateBp * y.days / 3650000)

/-- (9.2): the deemed interest for each year, given the payable and deemed totals of earlier years. -/
def run (principal rateBp : Nat) : Nat → Nat → List Year → List Nat
  | _, _, [] => []
  | cp, dd, y :: ys =>
    let d := min (paraA principal rateBp y (cp - dd)) (cp + y.payable - dd)
    d :: run principal rateBp (cp + y.payable) (dd + d) ys

/-- The deemed interest year by year, from the first year after 1991. -/
def deemed (principal rateBp : Nat) (ys : List Year) : List Nat := run principal rateBp 0 0 ys

/-- (9.3): the excess amount on a settlement: prepaid for later periods plus earlier payable, less earlier deemed and
the stub year's deemed. -/
def excessAmount (prepaidAfter payableBefore deemedBefore stubDeemed : Cents) : Cents :=
  prepaidAfter + payableBefore - (deemedBefore + stubDeemed)

/-- (9.3)(e): the principal for section 79. -/
def principalFor79 (principal excess : Cents) : Cents := principal - excess

/-- (9.7): the present value of `interest` due `days` ahead at `rateBp` (simple discount). -/
def presentValue (interest : Cents) (rateBp days : Nat) : Cents := interest * 3650000 / (3650000 + rateBp * days)

/-- (9.7): the part of a prepayment treated as an 18(9.1)(d) penalty. -/
def overpayment (paid interest : Cents) (rateBp days : Nat) : Cents := paid - presentValue interest rateBp days

private theorem step (cp dd p d : Nat) (h : dd ≤ cp) (hd : d ≤ cp + p - dd) : dd + d ≤ cp + p := by omega

/-- (9.8): the deemed interest, with what was deemed before, never exceeds the interest payable. -/
theorem total_le (P r : Nat) : ∀ (ys : List Year) (cp dd : Nat), dd ≤ cp →
    dd + (run P r cp dd ys).sum ≤ cp + (ys.map (·.payable)).sum
  | [], cp, dd, h => by simp [run]; exact h
  | y :: ys, cp, dd, h => by
    simp only [run, List.sum_cons, List.map_cons]
    have hd := Nat.min_le_right (paraA P r y (cp - dd)) (cp + y.payable - dd)
    have h1 := step cp dd y.payable _ h hd
    have ih := total_le P r ys (cp + y.payable) (dd + min (paraA P r y (cp - dd)) (cp + y.payable - dd)) h1
    omega

/-- (9.8) from the start. -/
theorem deemed_le (P r : Nat) (ys : List Year) : (deemed P r ys).sum ≤ (ys.map (·.payable)).sum := by
  have := total_le P r ys 0 0 (Nat.le_refl 0)
  simp only [Nat.zero_add] at this
  exact this

/-- (9.7): a prepayment no greater than the present value has no penalty part. -/
theorem fair_prepayment (p i : Cents) (r d : Nat) (h : p ≤ presentValue i r d) : overpayment p i r d = 0 :=
  Nat.sub_eq_zero_of_le h

def explain (P r : Nat) (ys : List Year) : Finding :=
  ⟨(deemed P r ys).sum < (ys.map (·.payable)).sum,
    [⟨s!"Interest payable, by year: {ys.map (·.payable)}.", "ITA 18(9.4), (9.5)"⟩,
     ⟨s!"Interest deemed payable, by year: {deemed P r ys}.", "ITA 18(9.2)"⟩,
     ⟨s!"Not yet deemed (deferred): {(ys.map (·.payable)).sum - (deemed P r ys).sum}.", "ITA 18(9.2), (9.8)"⟩], []⟩

end Canteen.ITA.PrepaidInterest
