import Canteen.Core.Answer
import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 69(1), (1.1), (1.2), (4) and (5): inadequate consideration

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-69-1-1.2-4-5.txt`):

**69(1)** Except as the Act expressly provides otherwise, (a) a taxpayer that acquires anything from a person with whom
it does not deal at arm's length for more than its fair market value is deemed to acquire it at that value; (b) a
taxpayer that disposes of anything (i) to such a person for less than its value (or nothing), (ii) by gift, or (iii) to
a trust without a change in beneficial ownership is deemed to receive proceeds equal to that value; (c) a taxpayer that
acquires property by gift, bequest or inheritance (or without a change in beneficial ownership) acquires it at its
value. **(1.1)** For a right or thing under 70(3), (c) does not apply: the cost is the deceased's undeducted cost plus
the taxpayer's own expenditures. **(1.2)** Where property is disposed of for at least its value but subject to an
agreement under which a non-arm's length person pays less than a reasonable rent or royalty for its use, the proceeds
are the greater of those proceeds and its value ignoring the agreement.

**69(4)** Corporate property appropriated to or for a shareholder for less than its value, where a sale at value would
have increased income (or reduced a loss), is deemed disposed of at its value. **(5)** On a winding-up, property
appropriated to a shareholder is deemed disposed of at its value, the shareholder acquires it at that value (52(1), (2)
not applying), and the stop-loss rules (13(21.2), 18(15), 40(3.4), (3.6)) do not apply.

The rule is one-sided: a non-arm's length sale below value gives the vendor proceeds at value but the purchaser keeps its
lower cost; a purchase above value gives the purchaser a cost at value but the vendor keeps its higher proceeds. Arm's
length is a fact or a judgment call; values are given.
-/

namespace Canteen.ITA.InadequateConsideration

inductive How where
  | sale
  | gift
  /-- (b)(iii), (c): to a trust without a change in beneficial ownership. -/
  | sameBeneficialOwner
  /-- (c), (1.1): bequest or inheritance (with whether 70(3) applies to the right or thing). -/
  | inheritance (rightOrThing : Bool)
  deriving Repr, DecidableEq, Inhabited

structure Transfer where
  how : How := .sale
  /-- The price agreed (nil for a gift). -/
  price : Cents
  fairMarketValue : Cents
  /-- The parties do not deal at arm's length. -/
  notArmsLength : Answer := .fact true
  /-- 69(1.2): an agreement for less than reasonable rent or royalty with a non-arm's length person, and the value
  ignoring it. -/
  underpricedUse : Bool := false
  valueWithoutAgreement : Cents := 0
  /-- 69(1.1)(b): for a 70(3) right or thing: the deceased's undeducted cost and the taxpayer's own expenditures. -/
  deceasedCost : Cents := 0
  ownExpenditures : Cents := 0
  deriving Repr, Inhabited

/-- 69(1)(b), (1.2): the vendor's proceeds. -/
def proceeds (t : Transfer) : Cents :=
  let p := match t.how with
    | .sale => if t.notArmsLength.value && t.price < t.fairMarketValue then t.fairMarketValue else t.price
    | _ => t.fairMarketValue
  if t.underpricedUse && t.fairMarketValue ≤ p then max p t.valueWithoutAgreement else p

/-- 69(1)(a), (c), (1.1): the acquirer's cost. -/
def cost (t : Transfer) : Cents :=
  match t.how with
  | .sale => if t.notArmsLength.value && t.fairMarketValue < t.price then t.fairMarketValue else t.price
  | .inheritance true => t.deceasedCost + t.ownExpenditures
  | _ => t.fairMarketValue

/-- The amount taxed twice (or never deducted): the excess of the vendor's proceeds over the purchaser's cost, or the
reverse. -/
def mismatch (t : Transfer) : Cents := (proceeds t - cost t) + (cost t - proceeds t)

/-- The double-counted gap where a non-arm's length sale is below value: the vendor's proceeds over the purchaser's cost. -/
def undervalueGap (t : Transfer) : Cents := proceeds t - cost t

/-- 69(4), (5): a corporation's property appropriated to a shareholder: the corporation's proceeds. -/
def appropriation (consideration value : Cents) (wouldIncreaseIncome windingUp : Bool) : Cents :=
  if windingUp || (wouldIncreaseIncome && consideration < value) then value else consideration

/-- 69(5)(b): the shareholder's cost on a winding-up. -/
def windingUpCost (value : Cents) : Cents := value

def explain (t : Transfer) : Finding :=
  let c := formatCents
  ⟨mismatch t > 0, [
    ⟨s!"The vendor's proceeds: {c (proceeds t)}; the acquirer's cost: {c (cost t)} (value {c t.fairMarketValue}, price {c t.price}).",
      "ITA 69(1)"⟩,
    ⟨s!"Counted on one side only: {c (mismatch t)}.", "ITA 69(1)(a), (b)"⟩], t.notArmsLength.judgments⟩

/-! ## Truths -/

/-- 69(1)(b): a non-arm's length sale below value: proceeds at value, cost at the price; the gap is taxed with no cost
to match. -/
theorem below_value (t : Transfer) (hs : t.how = .sale) (hn : t.notArmsLength.value = true) (hp : t.price < t.fairMarketValue)
    (hu : t.underpricedUse = false) : proceeds t = t.fairMarketValue ∧ cost t = t.price := by
  have : ¬ t.fairMarketValue < t.price := Nat.not_lt.mpr (Nat.le_of_lt hp)
  simp [proceeds, cost, hs, hn, hp, hu, this]

/-- 69(1)(a): a non-arm's length purchase above value: cost at value, proceeds at the price. -/
theorem above_value (t : Transfer) (hs : t.how = .sale) (hn : t.notArmsLength.value = true) (hp : t.fairMarketValue < t.price)
    (hu : t.underpricedUse = false) : proceeds t = t.price ∧ cost t = t.fairMarketValue := by
  have : ¬ t.price < t.fairMarketValue := Nat.not_lt.mpr (Nat.le_of_lt hp)
  simp [proceeds, cost, hs, hn, hp, hu, this]

/-- At arm's length, the price stands on both sides. -/
theorem arms_length (t : Transfer) (hs : t.how = .sale) (hn : t.notArmsLength.value = false) (hu : t.underpricedUse = false) :
    proceeds t = t.price ∧ cost t = t.price := by
  simp [proceeds, cost, hs, hn, hu]

/-- 69(1)(b)(ii), (c): a gift is at value on both sides. -/
theorem gift (t : Transfer) (hs : t.how = .gift) (hu : t.underpricedUse = false) :
    proceeds t = t.fairMarketValue ∧ cost t = t.fairMarketValue := by
  simp [proceeds, cost, hs, hu]

/-- 69(5): on a winding-up, the corporation's proceeds and the shareholder's cost match at value. -/
theorem winding_up (c v : Cents) (w : Bool) : appropriation c v w true = windingUpCost v := by
  simp [appropriation, windingUpCost]

end Canteen.ITA.InadequateConsideration
