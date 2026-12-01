import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 118.1(25) to (27): property returned to a donor

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-118.1-25-27.txt`):

**118.1(25)** (26) applies where a qualified donee issued a receipt for a transfer of property (the original property),
and later transfers to the individual (a) the original property (other than as reasonable consideration or
remuneration), or (b) other property reasonably regarded as compensation for, or a substitute for, it.

**118.1(26)** Then (a) the original transfer is deemed not a disposition nor a gift; (b) identical property returned is
the original property; and (c) for other property, (i) the individual disposes of the original property when the other
property is returned, for the greater of its value then and the original property's value when given, and (ii) if the
original transfer was otherwise a gift, a gift is deemed made then of the excess of the original property's value over
the returned property's.

**118.1(27)** The donee files an information return within 90 days where the returned property is worth more than $50.

The returned property's kind (the original, identical, or other) and the values are given.
-/

namespace Canteen.ITA.ReturnedProperty

inductive Returned where
  /-- (25)(a), (26)(b): the original property, or property identical to it. -/
  | same
  /-- (25)(b), (26)(c): other property, compensation for or a substitute for it. -/
  | other (value : Cents)
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  /-- The original property's value when given. -/
  originalValue : Cents
  returned : Returned
  /-- The original transfer would otherwise be a gift. -/
  wasGift : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- (26)(c)(i): the individual's proceeds for the original property (none if it came back itself). -/
def proceeds (f : Facts) : Option Cents := match f.returned with
  | .same => none
  | .other v => some (max v f.originalValue)

/-- (26)(a), (c)(ii): the gift that survives. -/
def gift (f : Facts) : Cents := match f.returned with
  | .same => 0
  | .other v => if f.wasGift then f.originalValue - v else 0

/-- (27): an information return is required. -/
def informationReturn (f : Facts) : Bool := match f.returned with
  | .same => decide (5000 < f.originalValue)
  | .other v => decide (5000 < v)

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨gift f > 0, [
    match f.returned with
    | .same => ⟨"The donee returned the property itself: there was no disposition and no gift.", "ITA 118.1(25), (26)(a), (b)"⟩
    | .other v => ⟨s!"The donee returned other property worth {c v}: the original is disposed of for {c (max v f.originalValue)}, and " ++
        s!"the gift is cut to {c (gift f)}.", "ITA 118.1(26)(c)"⟩], []⟩

/-! ## Truths -/

/-- (26)(a): the property itself returned: no gift and no disposition. -/
theorem same_returned (f : Facts) (h : f.returned = .same) : gift f = 0 ∧ proceeds f = none := by simp [gift, proceeds, h]

private theorem cover (o v : Nat) : o ≤ o - v + v := by omega

/-- (26)(c): the surviving gift never exceeds the original value, and with the returned value it covers the original. -/
theorem gift_le (f : Facts) (v : Cents) (h : f.returned = .other v) (hg : f.wasGift = true) :
    gift f ≤ f.originalValue ∧ f.originalValue ≤ gift f + v := by
  simp only [gift, h, hg, ite_true]; exact ⟨Nat.sub_le _ _, cover _ _⟩

end Canteen.ITA.ReturnedProperty
