import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Tuition: the $100 minimum, deemed residents, and ancillary and examination fees (118.5(1.1) to (4))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-118.5-1.1-4.txt`):

**118.5(1.1)** No credit under (1)(a) or (d) is allowed for fees paid to an institution unless they total more than $100
for the year. **(2)** For an individual deemed resident by section 250, (1)(a) is read without "in Canada". **(3)**
Tuition includes ancillary fees paid to a Canadian post-secondary institution for enrolment in a post-secondary
program, except those for a student association, property students acquire, services not ordinarily provided, most
financial assistance, or buildings other than the institution's own used for courses or included services; and fees not
required of all full-time (or all part-time) students count only up to $250 for the year. **(4)** Fees for an
occupational, trade or professional examination likewise include ancillary fees paid to an institution, professional
association or ministry, except for property, most financial assistance, or buildings, and fees not required of every
candidate count only up to $250.

Which fees are for excluded purposes, and which are required of everyone, is given.
-/

namespace Canteen.ITA.TuitionFees

open Canteen

/-- (1.1): the fees paid to one institution that may be claimed. -/
def claimable (feesToInstitution : Cents) : Cents := if 10000 < feesToInstitution then feesToInstitution else 0

/-- (2): whether an institution outside Canada can qualify under (1)(a). -/
def outsideCanadaOk (deemedResident : Bool) : Bool := deemedResident

/-- (3), (4): ancillary fees. -/
structure Ancillary where
  /-- Fees for excluded purposes (student association, property, other services, assistance, buildings). -/
  excluded : Cents
  /-- Other fees required of every student (or candidate). -/
  universal : Cents
  /-- Other fees not required of everyone. -/
  notUniversal : Cents
  deriving Repr, DecidableEq

/-- The ancillary fees included: those required of everyone, plus up to $250 of the rest. -/
def Ancillary.included (a : Ancillary) : Cents := a.universal + min a.notUniversal 25000

/-- The total eligible fees for an institution, before the $100 test. -/
def eligibleFees (tuition : Cents) (a : Ancillary) : Cents := tuition + a.included

def explain (tuition : Cents) (a : Ancillary) : Finding :=
  ⟨decide (claimable (eligibleFees tuition a) ≠ 0),
    [⟨s!"Ancillary fees: {formatCents a.universal} required of everyone, {formatCents a.notUniversal} not "
        ++ s!"(up to $250 counts), {formatCents a.excluded} excluded.", "ITA 118.5(3)"⟩,
     ⟨s!"The fees paid to the institution are {formatCents (eligibleFees tuition a)}, which must exceed $100.",
        "ITA 118.5(1.1)"⟩],
    ["the fees and their purposes"]⟩

/-! ## Truths -/

/-- Fees of $100 or less to an institution give nothing. -/
theorem small_none (f : Cents) (h : f ≤ 10000) : claimable f = 0 := by
  simp [claimable, Nat.not_lt.mpr h]

/-- At most $250 of fees not required of everyone is included. -/
theorem cap_250 (a : Ancillary) : a.included ≤ a.universal + 25000 :=
  Nat.add_le_add_left (Nat.min_le_right _ _) _

/-- Excluded fees never count. -/
theorem excluded_irrelevant (a : Ancillary) (x : Cents) : ({ a with excluded := x }).included = a.included := rfl

/-- `explain` concludes something is claimable exactly when it is. -/
theorem explain_sound (t : Cents) (a : Ancillary) :
    (explain t a).conclusion = decide (claimable (eligibleFees t a) ≠ 0) := rfl

end Canteen.ITA.TuitionFees
