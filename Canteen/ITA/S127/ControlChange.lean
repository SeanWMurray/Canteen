import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 37(6.1) and 127(9.1), (9.2): the SR&ED pool and investment tax credits after a loss restriction event

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-37-6.1-127-9.1-9.2.txt`):

**37(6.1)** After a loss restriction event (an acquisition of control, 251.2), the 37(1)(h) reduction of the SR&ED pool
is (a) the pool built before the event (expenditures, 37(1)(b) and (c.1) amounts, less the (d) to (g) reductions and
the deduction for the year ending just before), less (b) the income since from the business that made the expenditures
(if carried on for profit throughout the year) and from businesses selling similar products or services, this year and
(as used) in earlier years after the event. So the pre-event pool survives only against income from the same business.

**127(9.1)** After an event before the end of a year, the investment tax credit is reduced (its (j)) by the credits for
property or expenditures before the event (less those deducted), beyond the refundable Part VII tax on hand (less
192(4) designations near the event) and the share of the tax otherwise payable that the income from the same or a
similar business (less losses claimed for it) bears to the greater of that income and the taxable income. **(9.2)** An
event after the end of a year restricts likewise the credits for property or expenditures after the event (its (k)).

The amounts are given; whether a business is the same or similar, and carried on for profit throughout the year, is the
caller's. Proportions are rounded down to the cent.
-/

namespace Canteen.ITA.ControlChange

/-- 37(6.1). -/
structure Pool where
  /-- (a)(i): the expenditures and amounts before the event. -/
  beforeEvent : Cents
  /-- (a)(ii), (iii): the reductions and the deduction for the year ending just before. -/
  reductions : Cents := 0
  /-- (b)(i): the business carried on for profit throughout the year, its income and the similar businesses' income (before
  the 37(1) deduction). -/
  carriedOn : Bool := true
  sameBusinessIncome : Cents := 0
  /-- (b)(ii): what earlier years after the event used. -/
  earlierUse : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (a). -/
def Pool.preEvent (p : Pool) : Cents := p.beforeEvent - p.reductions

/-- (b). -/
def Pool.shelter (p : Pool) : Cents := (if p.carriedOn then p.sameBusinessIncome else 0) + p.earlierUse

/-- 37(1)(h), (6.1): the reduction of the pool. -/
def Pool.reduction (p : Pool) : Cents := p.preEvent - p.shelter

/-- The pre-event pool still usable. -/
def Pool.usable (p : Pool) : Cents := p.preEvent - p.reduction

/-- 127(9.1), (9.2). -/
structure Credits where
  /-- (a): the credits for property or expenditures before (9.1) or after (9.2) the event, less those deducted. -/
  restricted : Cents
  /-- (c): the refundable Part VII tax on hand (less the 192(4) designations). -/
  partVII : Cents := 0
  /-- (d): the tax otherwise payable; the income from the same or similar business (less losses claimed for it); the
  taxable income. -/
  tax : Cents
  sameBusinessIncome : Cents
  taxableIncome : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (d): the tax attributable to the same business. -/
def Credits.sameBusinessTax (c : Credits) : Cents :=
  let d := max c.sameBusinessIncome c.taxableIncome
  if d = 0 then 0 else c.tax * c.sameBusinessIncome / d

/-- 127(9.1), (9.2): the credits denied (paragraph (j) or (k)). -/
def Credits.denied (c : Credits) : Cents := c.restricted - (c.partVII + c.sameBusinessTax)

/-- The credits usable. -/
def Credits.usable (c : Credits) : Cents := c.restricted - c.denied

def explain (p : Pool) : Finding :=
  let c := formatCents
  ⟨p.reduction > 0, [⟨s!"Of a pre-event pool of {c p.preEvent}, {c p.usable} is sheltered by the same business's income; " ++
    s!"{c p.reduction} is ground.", "ITA 37(1)(h), (6.1)"⟩], []⟩

/-! ## Truths -/

/-- 37(6.1): a business discontinued (or not for profit) leaves only what earlier years used. -/
theorem discontinued (p : Pool) (h : p.carriedOn = false) (he : p.earlierUse = 0) : p.usable = 0 := by
  simp [Pool.usable, Pool.reduction, Pool.shelter, h, he]

/-- 37(6.1): never more usable than the same business's income (and earlier use). -/
private theorem sub_sub_le (a b : Nat) : a - (a - b) ≤ b := by omega

theorem usable_le (p : Pool) : p.usable ≤ p.shelter := sub_sub_le _ _

/-- 127(9.1): no income from the same business and no Part VII tax: all the restricted credits are denied. -/
theorem no_business (c : Credits) (h : c.sameBusinessIncome = 0) (hp : c.partVII = 0) : c.denied = c.restricted := by
  simp [Credits.denied, Credits.sameBusinessTax, h, hp]

/-- 127(9.1)(d): all the taxable income from the same business: credits usable up to the whole tax. -/
theorem all_same (c : Credits) (h : c.taxableIncome ≤ c.sameBusinessIncome) (hp : 0 < c.sameBusinessIncome) :
    c.sameBusinessTax = c.tax := by
  simp [Credits.sameBusinessTax, Nat.max_eq_left h, Nat.pos_iff_ne_zero.mp hp, Nat.mul_div_cancel _ hp]

end Canteen.ITA.ControlChange
