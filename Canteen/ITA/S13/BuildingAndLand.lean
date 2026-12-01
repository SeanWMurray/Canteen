import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsection 13(21.1): a building sold with its land, for less than its tax value

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-13-21.1.txt`):

**13(21.1)** Where a taxpayer disposes of a building of a prescribed class for proceeds (before this subsection and
13(21.2)) less than the lesser of its cost amount and its capital cost immediately before, for the undepreciated
capital cost and the capital gains rules:

(a) where in the year the taxpayer (or a non-arm's length person) disposes of the land under or next to it and
necessary for its use, the building's proceeds are the lesser of (i) the excess of (A) the building's and the land's
values over (B) the lesser of the land's value and its cost amount less the capital gains on dispositions of it within
3 years among the taxpayer and non-arm's length persons, and (ii) the greater of (A) the building's value and (B) the
lesser of its cost amount and capital cost; and the land's proceeds are (iii) the total proceeds of both less (iv) the
building's proceeds so determined (the purchaser's cost of the land is unaffected);

(b) otherwise, where the taxpayer (or a non-arm's length person) owned that land before, the building's proceeds are
its proceeds plus half the excess of the greater of its cost amount and value over those proceeds.

The building's cost amount is its share of the class's undepreciated capital cost (given), and the values are
immediately before (or at) the disposition. 13(21.2) (transfers to affiliates) is in `DepreciableLossTransfer`.
-/

namespace Canteen.ITA.BuildingAndLand

structure Facts where
  /-- Proceeds of the building and of the land, as the parties allocated them. -/
  buildingProceeds : Cents
  landProceeds : Cents := 0
  buildingValue : Cents
  landValue : Cents := 0
  /-- The building's cost amount and capital cost immediately before. -/
  buildingCostAmount : Cents
  buildingCapitalCost : Cents
  /-- (a)(i)(B): the land's cost amount to the vendor, and capital gains on it within 3 years among non-arm's length persons. -/
  landCostAmount : Cents := 0
  landGains3Years : Cents := 0
  /-- (a): the taxpayer or a non-arm's length person disposes of the land in the year. -/
  landDisposed : Bool := true
  /-- (b): the taxpayer or a non-arm's length person owned the land before. -/
  landOwnedBefore : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- The building's tax value: the lesser of its cost amount and capital cost. -/
def taxValue (f : Facts) : Cents := min f.buildingCostAmount f.buildingCapitalCost

/-- 13(21.1) is triggered: the building's proceeds fall short of its tax value. -/
def applies (f : Facts) : Bool := f.buildingProceeds < taxValue f

/-- (a)(i). -/
def paraAi (f : Facts) : Cents := (f.buildingValue + f.landValue) - min f.landValue (f.landCostAmount - f.landGains3Years)

/-- (a)(ii). -/
def paraAii (f : Facts) : Cents := max f.buildingValue (taxValue f)

/-- The building's proceeds. -/
def buildingProceeds (f : Facts) : Cents :=
  if !applies f then f.buildingProceeds
  else if f.landDisposed then min (paraAi f) (paraAii f)
  else if f.landOwnedBefore then f.buildingProceeds + (max f.buildingCostAmount f.buildingValue - f.buildingProceeds) / 2
  else f.buildingProceeds

/-- (a)(iii), (iv): the land's proceeds. -/
def landProceeds (f : Facts) : Cents :=
  if applies f && f.landDisposed then (f.buildingProceeds + f.landProceeds) - buildingProceeds f else f.landProceeds

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨applies f, [
    if !applies f then ⟨s!"The building's proceeds of {c f.buildingProceeds} are not less than its tax value of {c (taxValue f)}: 13(21.1) does not apply.", "ITA 13(21.1)"⟩
    else if f.landDisposed then
      ⟨s!"Sold with its land for less than its tax value: the building's proceeds become {c (buildingProceeds f)}, and the land's " ++
        s!"{c (landProceeds f)}, so the terminal loss is cut by the land's gain.", "ITA 13(21.1)(a)"⟩
    else ⟨s!"The land was owned before: the building's proceeds become {c (buildingProceeds f)}, half the loss being denied.", "ITA 13(21.1)(b)"⟩],
    []⟩

/-! ## Truths -/

/-- Not triggered: nothing changes. -/
theorem not_applies (f : Facts) (h : applies f = false) : buildingProceeds f = f.buildingProceeds ∧ landProceeds f = f.landProceeds := by
  simp [buildingProceeds, landProceeds, h]

/-- (a)(ii): never more than the greater of the building's value and its tax value. -/
theorem building_le (f : Facts) (h : applies f = true) (hl : f.landDisposed = true) : buildingProceeds f ≤ paraAii f := by
  simp only [buildingProceeds, h, hl, Bool.not_true, Bool.false_eq_true, ite_false, ite_true]
  exact Nat.min_le_right _ _

private theorem resplit (t b : Nat) (h : b ≤ t) : b + (t - b) = t := by omega

/-- (a)(iii), (iv): the total proceeds are only reallocated, where the building's new proceeds fit in them. -/
theorem total_kept (f : Facts) (h : applies f = true) (hl : f.landDisposed = true)
    (hb : buildingProceeds f ≤ f.buildingProceeds + f.landProceeds) :
    buildingProceeds f + landProceeds f = f.buildingProceeds + f.landProceeds := by
  have : landProceeds f = (f.buildingProceeds + f.landProceeds) - buildingProceeds f := by simp [landProceeds, h, hl]
  rw [this]; exact resplit _ _ hb

/-- (b): half the shortfall is added back. -/
theorem half_denied (f : Facts) (h : applies f = true) (hl : f.landDisposed = false) (ho : f.landOwnedBefore = true) :
    buildingProceeds f = f.buildingProceeds + (max f.buildingCostAmount f.buildingValue - f.buildingProceeds) / 2 := by
  simp [buildingProceeds, h, hl, ho]

end Canteen.ITA.BuildingAndLand
