import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S95.AffiliateRegulatedBusiness
import Canteen.ITA.Reg5900.AffiliateEarnings

/-!
# A foreign affiliate's earnings when its business is deemed to start in Canada: Regulation 5907(2.9)

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-5907-2.9.txt`):

**5907(2.9)** If 95(2)(k.1) applies for a taxation year of a foreign affiliate of a taxpayer, or for a fiscal period of a
partnership with a foreign affiliate member (the "operator" and the "specified taxation year"), then (a) in computing
the affiliate's earnings or loss from the foreign business for its year that includes the day before the specified year
(the "preceding taxation year"), (i) there is added to its earnings, where the operator is the affiliate, (I) the excess
of the reserves it actually claimed for that year (in respect of amounts for which a reserve could have been claimed
under 20(1)(l), (l.1), 20(7)(c) and 138(3)(a)(i), (ii) and (iv)) over the reserves deemed claimed under 95(2)(k.1), and
(II) for each property deemed disposed of at the end of that year, (A − B) − C, where A is its fair market value, B its
relevant cost base and C the capital gain on the disposition, and, where the operator is the partnership, the amount
under 5908(13); and (ii) there is added to its loss, where the operator is the affiliate, (I) the excess of the deemed
reserves over the actual reserves and (II) for each such property the excess of B over A, and, where the operator is the
partnership, the amount under 5908(13); and (b) property deemed disposed of and reacquired under 95(2)(k.1) is deemed
disposed of and reacquired in the same way for 5907.

The reserves, the property values, the capital gains and the partnership amounts are given. Each property's (A − B) − C
is taken as nil when negative, the shortfall of A below B being the property's addition to the loss under (ii)(A)(II).
-/

namespace Canteen.ITA.FreshStartEarnings

open Canteen

/-- Nil when negative. -/
def pos (x : Int) : Int := max x 0

/-- A property deemed disposed of at the end of the preceding taxation year. -/
structure Property where
  fmv : Cents
  /-- The relevant cost base under 95(4) "relevant cost base" (a), immediately before the disposition. -/
  rcb : Cents
  capitalGain : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (a)(i)(A)(II): the income part of the gain. -/
def Property.toEarnings (p : Property) : Int := pos (((p.fmv : Int) - p.rcb) - p.capitalGain)

/-- (a)(ii)(A)(II): the shortfall of value below cost. -/
def Property.toLoss (p : Property) : Int := pos ((p.rcb : Int) - p.fmv)

/-- (b): the cost of the reacquired property for 5907. -/
def Property.reacquiredCost (p : Property) : Cents := p.fmv

inductive Operator where
  /-- The affiliate itself. -/
  | affiliate (deemedReserves actualReserves : Cents) (properties : List Property)
  /-- A partnership of which the affiliate is a member: the amounts under 5908(13). -/
  | partnership (toEarnings toLoss : Cents)
  deriving Repr, DecidableEq, Inhabited

/-- (a)(i): the addition to earnings. -/
def Operator.earningsAddition : Operator → Int
  | .affiliate deemed actual ps => pos ((actual : Int) - deemed) + (ps.map Property.toEarnings).sum
  | .partnership e _ => e

/-- (a)(ii): the addition to the loss. -/
def Operator.lossAddition : Operator → Int
  | .affiliate deemed actual ps => pos ((deemed : Int) - actual) + (ps.map Property.toLoss).sum
  | .partnership _ l => l

/-- The fresh start, for a business 95(2)(k) catches this year. -/
structure FreshStart where
  business : AffiliateRegulatedBusiness.Business
  operator : Operator
  deriving Repr, DecidableEq, Inhabited

/-- 95(2)(k.1) applies (the business is caught by (k)). -/
def FreshStart.applies (f : FreshStart) : Bool := f.business.k

/-- The net change to the preceding year's earnings from the foreign business. -/
def FreshStart.adjustment (f : FreshStart) : Int :=
  if f.applies then f.operator.earningsAddition - f.operator.lossAddition else 0

/-- The preceding year's earnings under 5907(1) and (2), with the 5907(2.9) adjustment. -/
def FreshStart.precedingEarnings (f : FreshStart) (y : AffiliateEarnings.Year) : Int :=
  y.earnings + f.adjustment

def explain (f : FreshStart) : Finding :=
  ⟨f.applies,
    [⟨if f.applies then s!"95(2)(k.1) applies: the preceding year's earnings change by {f.adjustment}¢."
      else "95(2)(k.1) does not apply: no adjustment.", "ITR 5907(2.9)"⟩,
     ⟨"The business became an investment, non-qualifying, separate or (l) business this year.", "ITA 95(2)(k)"⟩],
    ["the reserves", "the property values", "the capital gains", "the partnership amounts"]⟩

/-! ## Truths -/

theorem pos_sub (a b : Int) : pos (a - b) - pos (b - a) = a - b := by unfold pos; omega

/-- The reserve parts net to the actual reserves less the deemed reserves. -/
theorem reserves_net (deemed actual : Cents) :
    (Operator.affiliate deemed actual []).earningsAddition - (Operator.affiliate deemed actual []).lossAddition
      = (actual : Int) - deemed := by
  simp [Operator.earningsAddition, Operator.lossAddition, pos_sub]

/-- A property with a gain: its income part is the value above cost, less the capital gain. -/
theorem property_gain (p : Property) (h : (p.rcb : Int) + p.capitalGain ≤ p.fmv) :
    p.toEarnings - p.toLoss = (p.fmv : Int) - p.rcb - p.capitalGain := by
  unfold Property.toEarnings Property.toLoss pos; omega

/-- A property with a loss adds its shortfall to the loss and nothing to earnings. -/
theorem property_loss (p : Property) (h : (p.fmv : Int) ≤ p.rcb) : p.toEarnings = 0 ∧ p.toLoss = (p.rcb : Int) - p.fmv := by
  unfold Property.toEarnings Property.toLoss pos; omega

/-- Without (k.1), the preceding year's earnings are unchanged. -/
theorem no_fresh_start (f : FreshStart) (y : AffiliateEarnings.Year) (h : f.applies = false) :
    f.precedingEarnings y = y.earnings := by
  simp [FreshStart.precedingEarnings, FreshStart.adjustment, h]

/-- An active business that stays active is never a fresh start. -/
theorem active_never (f : FreshStart) (h : f.business.status = .active) : f.applies = false :=
  AffiliateRegulatedBusiness.active_stays f.business h

/-- `explain` concludes whether 95(2)(k.1) applies. -/
theorem explain_sound (f : FreshStart) : (explain f).conclusion = f.applies := rfl

end Canteen.ITA.FreshStartEarnings
