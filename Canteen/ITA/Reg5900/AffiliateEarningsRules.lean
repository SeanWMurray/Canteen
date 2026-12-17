import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Designated-person dispositions, maximum deductions and foreign rollovers in a foreign affiliate's surplus:
# Regulation 5907(2.02), (2.03) and (5.1)

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-5907-2.02-2.03-5.1.txt`):

**5907(2.02)** An amount that would be in a foreign affiliate's exempt earnings (or exempt loss) and arises from a
disposition of property (other than money) to a designated person or partnership that is, or would be, an avoidance
transaction under 245(3) is instead taxable earnings, and the income or profits tax on it is deducted from taxable
earnings instead of exempt earnings.

**5907(2.03)** Earnings or loss computed under Part I rules (paragraphs (a)(iii) and (b) of "earnings", (b) of "loss")
are computed as if the affiliate, for the year and each earlier year ending after August 19, 2011, claimed every
deduction it could, to the maximum, and made every claim and election to maximize them; and for years ending on or
before that day, as actually claimed.

**5907(5.1)** If the relevant foreign tax law recognizes no gain or loss on an affiliate's disposition (other than in a
5907(9) liquidation) of capital property used principally in an active business to a designated person or partnership,
then for 5907 (a) the proceeds are its adjusted cost base plus the outlays and expenses of the disposition, (b) the
transferee's cost is those proceeds, and (c) the transferee is deemed to have acquired it when the affiliate did.

Whether a disposition is an avoidance transaction, the deductions available and claimed, and the foreign law's
recognition are given.
-/

namespace Canteen.ITA.AffiliateEarningsRules

open Canteen

/-! ## 5907(2.02) -/

/-- An amount bound for exempt earnings, with the tax on it. -/
structure ExemptItem where
  amount : Int
  tax : Cents := 0
  /-- From a disposition of property (not money) to a designated person or partnership. -/
  designatedDisposition : Bool := false
  /-- That disposition is (or would be) an avoidance transaction. -/
  avoidance : Bool := false
  deriving Repr, DecidableEq, Inhabited

def ExemptItem.moved (i : ExemptItem) : Bool := i.designatedDisposition && i.avoidance

/-- The net amount for exempt earnings and for taxable earnings. -/
def ExemptItem.split (i : ExemptItem) : Int × Int :=
  if i.moved then (0, i.amount - i.tax) else (i.amount - i.tax, 0)

/-! ## 5907(2.03) -/

/-- The cut-off: years ending after August 19, 2011 are computed at the maximum. -/
def maxYear (yearEnd : Date) : Bool := Date.before ⟨2011, 8, 19⟩ yearEnd

/-- The deduction taken in computing the earnings: the maximum for later years, otherwise what was claimed (up to the
maximum). -/
def deduction (yearEnd : Date) (claimed maximum : Cents) : Cents :=
  if maxYear yearEnd then maximum else min claimed maximum

/-! ## 5907(5.1) -/

structure Rollover where
  acb : Cents
  outlays : Cents := 0
  acquired : Date
  /-- The foreign law recognizes no gain or loss, the transferee is a designated person, and the property is active
  business capital property (and not in a 5907(9) liquidation). -/
  applies : Bool := true
  /-- Otherwise: the proceeds under 5907(5) (95(2) rules). -/
  otherwise : Cents
  deriving Repr, DecidableEq, Inhabited

def Rollover.proceeds (r : Rollover) : Cents := if r.applies then r.acb + r.outlays else r.otherwise
def Rollover.transfereeCost (r : Rollover) : Cents := r.proceeds
def Rollover.transfereeAcquired (r : Rollover) (actual : Date) : Date := if r.applies then r.acquired else actual
def Rollover.gain (r : Rollover) : Int := (r.proceeds : Int) - r.acb - r.outlays

def explain (i : ExemptItem) : Finding :=
  ⟨i.moved, [⟨s!"Exempt earnings {i.split.1}¢, taxable earnings {i.split.2}¢.", "ITR 5907(2.02)"⟩], []⟩

/-! ## Truths -/

/-- Moving an amount to taxable earnings never changes the total. -/
theorem split_total (i : ExemptItem) : i.split.1 + i.split.2 = i.amount - i.tax := by
  unfold ExemptItem.split; split <;> simp

/-- Without an avoidance transaction nothing moves. -/
theorem no_avoidance (i : ExemptItem) (h : i.avoidance = false) : i.split = (i.amount - i.tax, 0) := by
  simp [ExemptItem.split, ExemptItem.moved, h]

/-- For later years the deduction is always at least what was claimed, up to the maximum. -/
theorem later_at_least (y : Date) (c m : Cents) (h : maxYear y = true) (hc : c ≤ m) : c ≤ deduction y c m := by
  simp [deduction, h, hc]

/-- A foreign rollover to a designated person recognizes no gain for surplus. -/
theorem rollover_no_gain (r : Rollover) (h : r.applies = true) : r.gain = 0 := by
  simp [Rollover.gain, Rollover.proceeds, h]; omega

/-- The transferee's cost is the affiliate's proceeds. -/
theorem cost_continuity (r : Rollover) : r.transfereeCost = r.proceeds := rfl

/-- `explain` concludes whether the amount moves to taxable earnings. -/
theorem explain_sound (i : ExemptItem) : (explain i).conclusion = i.moved := rfl

end Canteen.ITA.AffiliateEarningsRules
