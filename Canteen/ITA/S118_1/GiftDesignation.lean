import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 118.1(5.4) to (7.1): designating the proceeds of a gift of capital property, and gifts of art

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-118.1-5.4-7.1.txt`):

**118.1(5.4)** (6) applies where an individual gives capital property to a qualified donee (or, a non-resident,
Canadian real property to a prescribed donee holding it for the public interest), and its value exceeds (b)(i) for
depreciable property, the lesser of the class's undepreciated capital cost at the end of the year and its adjusted
cost base, or (ii) otherwise its adjusted cost base.

**118.1(6)** The amount the individual designates is the proceeds of the property and, for 248(31), the value of the
gift; but it may not exceed the value, nor be less than the greater of (a) the advantage and (b) the (5.4)(b) amount.

**118.1(7), (7.1)** For a work of art the artist created and holds as inventory (or acquired under 70(3), or an
estate's from its creator's inventory): (a) given as a cultural gift, with value over its cost amount, its proceeds
are the greater of its cost amount and the advantage; (b) given as a charitable gift, the designated amount is the
proceeds and the value for 248(31), not more than the value nor less than the greater of the advantage and the cost
amount. (The graduated rate estate rules in (7.1)(a)(ii) and (b)(iii), (iv) are not encoded.)

The designation is the taxpayer's; an amount outside the bounds is brought within them (the statute says it "may not"
or "is of no effect" beyond them). The undepreciated capital cost, adjusted cost base, cost amount and advantage are
given.
-/

namespace Canteen.ITA.GiftDesignation

/-- A gift of capital property under 118.1(5.4), (6). -/
structure Gift where
  value : Cents
  adjustedCostBase : Cents
  /-- (5.4)(b)(i): for depreciable property, the class's undepreciated capital cost at the end of the year. -/
  ucc : Option Cents := none
  advantage : Cents := 0
  /-- (6): the amount designated. -/
  designated : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (5.4)(b): the floor from the property's tax cost. -/
def Gift.taxCost (g : Gift) : Cents := match g.ucc with
  | some u => min u g.adjustedCostBase
  | none => g.adjustedCostBase

/-- (5.4): (6) applies where the value exceeds the tax cost. -/
def Gift.applies (g : Gift) : Bool := g.taxCost < g.value

/-- The bound below: the greater of the advantage and the tax cost. -/
def Gift.floor (g : Gift) : Cents := max g.advantage g.taxCost

/-- (6): the proceeds, and the value of the gift for 248(31). -/
def Gift.proceeds (g : Gift) : Cents := if g.applies then min g.value (max g.floor g.designated) else g.value

/-- The eligible amount under 248(31) with that value. -/
def Gift.eligibleAmount (g : Gift) : Cents := g.proceeds - g.advantage

/-! ## (7), (7.1): art from the artist's inventory -/

inductive ArtGift where
  | cultural
  | charitable
  deriving Repr, DecidableEq, Inhabited

structure Art where
  kind : ArtGift
  value : Cents
  costAmount : Cents
  advantage : Cents := 0
  designated : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (7.1)(a)(i), (b)(i), (ii): the artist's proceeds. -/
def Art.proceeds (a : Art) : Cents :=
  if a.costAmount < a.value then
    match a.kind with
    | .cultural => max a.costAmount a.advantage
    | .charitable => min a.value (max (max a.advantage a.costAmount) a.designated)
  else a.value

/-- (7.1)(b): the value of a charitable gift of art for 248(31) is the designated proceeds; a cultural gift keeps its value. -/
def Art.giftValue (a : Art) : Cents := match a.kind with
  | .cultural => a.value
  | .charitable => a.proceeds

def explain (g : Gift) : Finding :=
  let c := formatCents
  ⟨g.applies, [
    if g.applies then ⟨s!"A gift of property worth {c g.value} with a tax cost of {c g.taxCost}: the designated proceeds of {c g.proceeds} " ++
        s!"(between {c g.floor} and the value) are also the gift's value, for an eligible amount of {c g.eligibleAmount}.", "ITA 118.1(5.4), (6)"⟩
    else ⟨"The property is worth no more than its tax cost: 118.1(6) does not apply.", "ITA 118.1(5.4)"⟩], []⟩

/-! ## Truths -/

/-- (6): the designated proceeds never exceed the value. -/
theorem proceeds_le (g : Gift) : g.proceeds ≤ g.value := by
  unfold Gift.proceeds; split
  · exact Nat.min_le_left _ _
  · exact Nat.le_refl _

/-- (6): within bounds, never below the tax cost, so no loss is designated. -/
theorem no_loss (g : Gift) (h : g.applies = true) : g.taxCost ≤ g.proceeds := by
  have hv : g.taxCost ≤ g.value := Nat.le_of_lt (by simpa [Gift.applies] using h)
  simp only [Gift.proceeds, h, ite_true, Gift.floor]
  exact Nat.le_min.mpr ⟨hv, Nat.le_trans (Nat.le_max_right _ _) (Nat.le_max_left _ _)⟩

/-- Designating the tax cost: no gain, and the gift's value is the tax cost. -/
theorem at_cost (g : Gift) (h : g.applies = true) (ha : g.advantage ≤ g.taxCost) (hd : g.designated = g.taxCost) :
    g.proceeds = g.taxCost := by
  have hv : g.taxCost ≤ g.value := Nat.le_of_lt (by simpa [Gift.applies] using h)
  simp [Gift.proceeds, h, Gift.floor, Nat.max_eq_right ha, hd, Nat.min_eq_right hv]

/-- (7.1)(a): a cultural gift of the artist's work is at its cost amount (no income), and the gift keeps its value. -/
theorem cultural_art (a : Art) (h : a.kind = .cultural) (hv : a.costAmount < a.value) (ha : a.advantage ≤ a.costAmount) :
    a.proceeds = a.costAmount ∧ a.giftValue = a.value := by
  simp [Art.proceeds, Art.giftValue, h, hv, Nat.max_eq_left ha]

end Canteen.ITA.GiftDesignation
