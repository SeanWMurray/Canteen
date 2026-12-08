import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Winding up a subsidiary: resource property, partnership interests and financial institutions' debts, and the bump
# on a partnership interest: 88(1)(a)(i), (a.1) to (a.3), (c)(i), (d)(ii.1), (e)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-88-1-a-a.3-c-d-ii.1-e.txt`):

**88(1)(a)** Subject to (a.1) and (a.3), each property other than a partnership interest that the subsidiary
distributes to the parent is disposed of for (i) nil, if a Canadian or foreign resource property (or a right to
production to which a matchable expenditure relates), or (iii) otherwise its cost amount just before. **(a.1)** For
88(2.1)(b) and (e), no distributed property is disposed of. **(a.2)** A partnership interest distributed is not
disposed of (except for 98(5)(g)). **(a.3)** Where both corporations are financial institutions, a specified debt
obligation (not mark-to-market property) is not disposed of (except for 69(11)).

**88(1)(c)** The parent's cost is (i) for a partnership interest, its cost apart from this paragraph; (ii) otherwise,
the (a) proceeds less any section 80 reduction of the subsidiary's cost amount on the winding-up; plus, for capital
property (not ineligible property) the subsidiary held without interruption since the parent last acquired control,
the bump designated under (d).

**88(1)(d)(ii.1)** For the (d)(ii) limit on the bump, a partnership interest's fair market value when control was
acquired is A − B: A its value, and B the part of its value over its cost amount reasonably attributable to the
partnership's (directly or through other partnerships) depreciable property's value over cost, resource property's
full value, and non-capital property's (such as inventory's) value over cost. **(e)** For A, the value excludes
property the subsidiary dropped into a partnership under 97(2), or a partnership interest it acquired from a
non-arm's length person under 85, in the series in which control was acquired, where the partnership then held (A) to
(C) property.

Values, cost amounts and the reasonable attribution are given; whether the series and holdings conditions are met is
a fact.
-/

namespace Canteen.ITA.WindUpPartnerships

open Canteen

inductive Kind where
  | resourceProperty
  | partnershipInterest
  /-- A specified debt obligation (not mark-to-market property), where both corporations are financial institutions. -/
  | institutionDebt
  | other
  deriving Repr, DecidableEq, Inhabited

/-- 88(1)(a), (a.2), (a.3): the subsidiary's proceeds; none where the property is deemed not disposed of. -/
def proceeds (k : Kind) (costAmount : Cents) : Option Cents :=
  match k with
  | .resourceProperty => some 0
  | .partnershipInterest => none
  | .institutionDebt => none
  | .other => some costAmount

/-- 88(1)(a.1): for 88(2.1)(b) and (e), nothing distributed is disposed of. -/
def disposedFor88_2_1 (_k : Kind) : Bool := false

/-- 88(1)(c): the parent's cost before the bump. -/
def baseCost (k : Kind) (costAmount costApartFrom88 section80Reduction : Cents) : Cents :=
  match k with
  | .partnershipInterest => costApartFrom88
  | .institutionDebt => costApartFrom88
  | _ => (proceeds k costAmount).getD 0 - section80Reduction

/-- 88(1)(c): plus the designated bump on eligible capital property. -/
def parentCost (k : Kind) (costAmount costApartFrom88 section80Reduction bump : Cents) : Cents :=
  baseCost k costAmount costApartFrom88 section80Reduction + bump

/-! ## The bump on a partnership interest, 88(1)(d)(ii.1), (e) -/

structure Interest where
  /-- A: the interest's fair market value when control was last acquired. -/
  fairMarketValue : Cents
  costAmount : Cents
  /-- The partnership's depreciable property's value over its cost amount. -/
  depreciableGain : Cents
  /-- The partnership's resource property's value. -/
  resourceValue : Cents
  /-- The partnership's non-capital property's value over its cost amount. -/
  inventoryGain : Cents
  /-- (e): the value of property dropped in under 97(2), or interests acquired under 85, in the series. -/
  droppedInValue : Cents := 0
  /-- (e)(ii): the partnership then held (A) to (C) property. -/
  holdsIneligible : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- (e): A, without the dropped-in property's value. -/
def Interest.valueA (i : Interest) : Cents :=
  if i.holdsIneligible then i.fairMarketValue - i.droppedInValue else i.fairMarketValue

/-- (d)(ii.1) B: the accrued gain reasonably attributable to the (A) to (C) amounts, at most the whole accrued gain. -/
def Interest.excluded (i : Interest) : Cents :=
  min (i.fairMarketValue - i.costAmount) (i.depreciableGain + i.resourceValue + i.inventoryGain)

/-- (d)(ii.1): the value deemed for the bump limit, A − B. -/
def Interest.bumpValue (i : Interest) : Cents := i.valueA - i.excluded

/-- (d)(ii): the most the bump can be on the interest, its deemed value over its cost amount. -/
def Interest.bumpRoom (i : Interest) (costAmountAtWindUp : Cents) : Cents :=
  i.bumpValue - max i.costAmount costAmountAtWindUp

theorem resource_nil (c : Cents) : proceeds .resourceProperty c = some 0 := rfl

theorem partnership_not_disposed (c : Cents) : proceeds .partnershipInterest c = none := rfl

theorem bumpValue_le (i : Interest) : i.bumpValue ≤ i.fairMarketValue := by
  unfold Interest.bumpValue Interest.valueA
  split
  · exact Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)
  · exact Nat.sub_le _ _

theorem room_le (i : Interest) (c : Cents) : i.bumpRoom c ≤ i.fairMarketValue :=
  Nat.le_trans (Nat.sub_le _ _) (bumpValue_le i)

def explain (i : Interest) (c : Cents) : Finding :=
  let fc := formatCents
  ⟨decide (0 < i.bumpRoom c),
    [⟨s!"Partnership interest deemed worth {fc i.bumpValue} for the bump; room {fc (i.bumpRoom c)}.",
      "ITA 88(1)(d)(ii), (ii.1), (e)"⟩], []⟩

end Canteen.ITA.WindUpPartnerships
