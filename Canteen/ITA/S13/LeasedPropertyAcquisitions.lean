import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 13(5) to (5.4): reclassification, and acquisitions and dispositions of leased property

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-13-5-5.4.txt`):

**13(5)** When property moves from one class to another, its capital cost moves with it, and so does depreciation equal
to the greater of (i) its capital cost less the old class's undepreciated capital cost, and (ii) the allowance it would
have had alone at the rate used for the old class: so the old class is never left negative.

**13(5.1)** A lessee that acquires the property in which it had a depreciable leasehold interest is deemed to dispose of
the interest for its undepreciated amount, and to add its capital cost to the property's, with the allowance claimed on it
added to the property's class depreciation.

**13(5.2)** A taxpayer that acquires property for less than its fair market value, after it (or a non-arm's length
person) deducted rent for it, is deemed to have acquired it at the lesser of its value and its cost plus that rent (paid
to arm's length persons), the excess over the actual cost added to depreciation: so the rent already deducted is
recaptured on a later sale. **(5.3)** A gain on selling an option on such property is recaptured. **(5.4)** A lessor
whose property was rented by a non-arm's length lessee adds to its capital cost and depreciation, before a disposition,
the lesser of that rent and the property's value over its capital cost.

Amounts are given.
-/

namespace Canteen.ITA.LeasedPropertyAcquisitions

/-! ## Reclassification, 13(5) -/

/-- 13(5)(b): the depreciation transferred from the old class to the new: the greater of capital cost less the old class's
undepreciated capital cost, and the allowance the property would have had alone. -/
def transferredDepreciation (capitalCost oldUcc notionalAllowance : Cents) : Cents :=
  max (capitalCost - oldUcc) notionalAllowance

/-- The old class's undepreciated capital cost afterwards (signed, to show it is never negative). -/
def oldUccAfter (capitalCost oldUcc notionalAllowance : Cents) : Int :=
  (oldUcc : Int) - capitalCost + transferredDepreciation capitalCost oldUcc notionalAllowance

/-! ## A leasehold interest's owner acquiring the property, 13(5.1) -/

structure Leasehold where
  capitalCost : Cents
  /-- The capital cost allowance claimed on the leasehold interest in earlier years. -/
  claimed : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (a): the deemed proceeds for the leasehold interest. -/
def Leasehold.proceeds (l : Leasehold) : Cents := l.capitalCost - l.claimed

/-- (b), (c): added to the property's capital cost, and to its class's depreciation. -/
def Leasehold.addedCost (l : Leasehold) : Cents := l.capitalCost
def Leasehold.addedDepreciation (l : Leasehold) : Cents := l.claimed

/-! ## A lessee's bargain purchase, 13(5.2) -/

structure Purchase where
  /-- The cost or capital cost otherwise. -/
  cost : Cents
  /-- Fair market value, ignoring any option. -/
  fairMarketValue : Cents
  /-- Rent for the property deducted by the taxpayer or a non-arm's length person, paid to arm's length persons. -/
  rent : Cents
  deriving Repr, DecidableEq, Inhabited

def Purchase.applies (p : Purchase) : Bool := decide (p.cost < p.fairMarketValue) && decide (0 < p.rent)

/-- (a): the deemed cost. -/
def Purchase.deemedCost (p : Purchase) : Cents := if p.applies then min p.fairMarketValue (p.cost + p.rent) else p.cost

/-- (b): added to depreciation. -/
def Purchase.addedDepreciation (p : Purchase) : Cents := p.deemedCost - p.cost

/-! ## An option, 13(5.3) -/

/-- 13(5.3): a gain on disposing of an option on leased property is recapture. -/
def optionRecapture (proceeds cost : Cents) : Cents := proceeds - cost

/-! ## A lessor's disposition, 13(5.4) -/

/-- 13(5.4)(a): added to the capital cost (and (b) to depreciation) immediately before the disposition: the lesser of the
deductible rent paid by the non-arm's length lessee to others and the value over capital cost. -/
def lessorAddition (rent fairMarketValue capitalCost : Cents) : Cents := min rent (fairMarketValue - capitalCost)

def explain (p : Purchase) : Finding :=
  let c := formatCents
  ⟨p.applies, [⟨s!"Bought for {c p.cost}, worth {c p.fairMarketValue}, after {c p.rent} of rent was deducted: deemed cost " ++
    s!"{c p.deemedCost}, {c p.addedDepreciation} of it treated as allowance already claimed.", "ITA 13(5.2)"⟩], []⟩

/-! ## Truths -/

/-- 13(5): the old class is never left negative. -/
theorem old_class_nonneg (a b n : Cents) : 0 ≤ oldUccAfter a b n := by
  unfold oldUccAfter transferredDepreciation
  have : ((a - b : Nat) : Int) ≤ ((max (a - b) n : Nat) : Int) := Int.ofNat_le.mpr (Nat.le_max_left _ _)
  have h2 : (a : Int) - b ≤ ((a - b : Nat) : Int) := by omega
  omega

/-- 13(5.1): the undepreciated amount moves intact: the added cost less the added depreciation is the deemed proceeds. -/
theorem leasehold_moves (l : Leasehold) : l.addedCost - l.addedDepreciation = l.proceeds := rfl

/-- 13(5.2): the undepreciated capital cost is still only what was paid; the rest is depreciation already allowed. -/
theorem ucc_is_cost (p : Purchase) : p.deemedCost - p.addedDepreciation = p.cost := by
  unfold Purchase.addedDepreciation Purchase.deemedCost; split
  · rename_i ha
    have : p.cost ≤ min p.fairMarketValue (p.cost + p.rent) := by
      simp only [Purchase.applies, Bool.and_eq_true, decide_eq_true_eq] at ha
      exact Nat.le_min.mpr ⟨Nat.le_of_lt ha.1, Nat.le_add_right _ _⟩
    exact sub_sub_self this
  · simp
where sub_sub_self {a b : Nat} (h : a ≤ b) : b - (b - a) = a := by omega

/-- 13(5.2): never above fair market value when it applies. -/
theorem deemed_le_value (p : Purchase) (h : p.applies = true) : p.deemedCost ≤ p.fairMarketValue := by
  simp only [Purchase.deemedCost, h, ite_true]; exact Nat.min_le_left _ _

/-- 13(5.4): never more than the rent. -/
theorem lessor_le (r v c : Cents) : lessorAddition r v c ≤ r := Nat.min_le_left _ _

end Canteen.ITA.LeasedPropertyAcquisitions
