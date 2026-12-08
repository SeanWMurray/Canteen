import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 68: allocating a lump sum among property, services and a restrictive covenant

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-68.txt`):

**68** Where an amount received or receivable can reasonably be regarded as being in part consideration for the
disposition of a particular property, for particular services or for a restrictive covenant (56.4(1)), whatever the
form or legal effect of the contract: (a) the part reasonably regarded as consideration for the property is its
proceeds of disposition, and the person acquiring it is deemed to acquire it for that part; (b) the part for the
services is an amount receivable by the taxpayer for them and payable by the person served; and (c) the part for the
covenant is an amount receivable for the covenant and payable by the person it was granted to.

A sale of a business for one price is split among land, a building (depreciable property, where the split decides
recapture and the purchaser's capital cost), other property such as goodwill, services and a covenant. What can
reasonably be regarded as the consideration for each is taken as its share of the price in proportion to its fair
market value; each share is rounded down to the cent and land takes the remainder, so the parts add up to the price.
Where 56.4(3) applies to the covenant (a covenant 56.4(5) protects from section 68), its value is given as nil. The
allocation in the contract is shown beside the reasonable one but does not govern. The covenant rules are in
`RestrictiveCovenants`.
-/

namespace Canteen.ITA.ConsiderationAllocation

open Canteen

/-- The fair market values (or a contract's allocation) of the things a lump sum pays for. -/
structure Parts where
  land : Cents := 0
  building : Cents := 0
  otherProperty : Cents := 0
  services : Cents := 0
  covenant : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Parts.total (p : Parts) : Cents := p.land + p.building + p.otherProperty + p.services + p.covenant

/-- 68: the part of the price reasonably regarded as consideration for each, in proportion to fair market value; land
takes what rounding leaves. With no value at all, the whole price is for the land. -/
def allocate (price : Cents) (fmv : Parts) : Parts :=
  if fmv.total = 0 then { land := price } else
    let b := price * fmv.building / fmv.total
    let o := price * fmv.otherProperty / fmv.total
    let s := price * fmv.services / fmv.total
    let c := price * fmv.covenant / fmv.total
    { land := price - (b + o + s + c), building := b, otherProperty := o, services := s, covenant := c }

/-- 68(a): the vendor's proceeds and the purchaser's cost of each property are the same part. -/
def vendorProceeds (price : Cents) (fmv : Parts) : Cents × Cents × Cents :=
  let a := allocate price fmv
  (a.land, a.building, a.otherProperty)

def purchaserCost (price : Cents) (fmv : Parts) : Cents × Cents × Cents :=
  let a := allocate price fmv
  (a.land, a.building, a.otherProperty)

/-- How much the contract's allocation to the building is displaced (positive if the contract put more there). -/
def buildingShift (price : Cents) (fmv contract : Parts) : Int :=
  (contract.building : Int) - ((allocate price fmv).building : Int)

private theorem total_mk (a b c d e : Cents) :
    ({ land := a, building := b, otherProperty := c, services := d, covenant := e } : Parts).total =
      a + b + c + d + e := rfl

private theorem sub_add4 (p b o s c : Nat) (h : b + o + s + c ≤ p) : p - (b + o + s + c) + b + o + s + c = p := by
  omega

private theorem add_div_le (a b t : Nat) : a / t + b / t ≤ (a + b) / t := by
  by_cases ht : t = 0
  · simp [ht]
  · apply (Nat.le_div_iff_mul_le (Nat.pos_of_ne_zero ht)).mpr
    rw [Nat.add_mul]
    exact Nat.add_le_add (Nat.div_mul_le_self a t) (Nat.div_mul_le_self b t)

private theorem four_le (p w x y z t : Nat) (h : w + x + y + z ≤ t) :
    p * w / t + p * x / t + p * y / t + p * z / t ≤ p := by
  have h1 := add_div_le (p * w) (p * x) t
  have h2 := add_div_le (p * w + p * x) (p * y) t
  have h3 := add_div_le (p * w + p * x + p * y) (p * z) t
  have h4 : p * w + p * x + p * y + p * z ≤ p * t := by
    rw [← Nat.mul_add, ← Nat.mul_add, ← Nat.mul_add]; exact Nat.mul_le_mul_left _ h
  have h5 : (p * w + p * x + p * y + p * z) / t ≤ p := Nat.div_le_of_le_mul (by rw [Nat.mul_comm t p]; exact h4)
  omega

/-- The parts add up to the price. -/
theorem allocate_total (price : Cents) (fmv : Parts) : (allocate price fmv).total = price := by
  unfold allocate; split
  · simp [Parts.total]
  · rename_i h
    have hle := four_le price fmv.building fmv.otherProperty fmv.services fmv.covenant fmv.total
      (by simp only [Parts.total]; omega)
    rw [total_mk]; exact sub_add4 _ _ _ _ _ hle

/-- 68(a): what the vendor is deemed to receive for each property, the purchaser is deemed to pay. -/
theorem symmetric (price : Cents) (fmv : Parts) : vendorProceeds price fmv = purchaserCost price fmv := rfl

/-- The contract's form does not matter: the allocation depends only on the price and the values. -/
theorem contract_irrelevant (price : Cents) (fmv c₁ c₂ : Parts) :
    buildingShift price fmv c₁ - buildingShift price fmv c₂ = (c₁.building : Int) - c₂.building := by
  unfold buildingShift; omega

def explain (price : Cents) (fmv contract : Parts) : Finding :=
  let c := formatCents
  let a := allocate price fmv
  ⟨decide (contract.building ≤ a.building), [
    ⟨s!"The price of {c price} is allocated by value: land {c a.land}, building {c a.building}, other property " ++
      s!"{c a.otherProperty}, services {c a.services}, covenant {c a.covenant}.", "ITA 68"⟩,
    ⟨s!"The contract put {c contract.building} on the building; the reasonable part, {c a.building}, is the " ++
      "vendor's proceeds and the purchaser's capital cost.", "ITA 68(a)"⟩], []⟩

end Canteen.ITA.ConsiderationAllocation
