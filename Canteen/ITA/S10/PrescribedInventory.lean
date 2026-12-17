import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S10.Inventory

/-!
# Regulations 1800 to 1802: the prescribed manner of valuing inventory, and the unit-price method for livestock

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-1800-1802.txt`):

10(1) values a business's inventory at the lower of cost and fair market value "or in a prescribed manner"
(`Inventory`). Part XVIII is that manner.

**1800** For section 230, an inventory shows the quantities and nature of its property in enough detail to value it
under this Part or section 10.

**1801** Except as 1802 provides, all the property in all the inventories of a business may be valued at fair market
value: one method for the whole business, not item by item.

**1802(1)** A business that includes breeding and raising animals may elect in prescribed form, for a year and later
years, to value each animal of a species at a unit price for its class: not registered animals, animals bought for
feedlot or similar operations, or animals a drover or like person bought for resale. **(2)** The election may be revoked
in writing, after which another needs the Minister's concurrence. **(3)** The unit price of a class is (a) if the class
was in the inventory at the end of the year before the first elected year, that inventory's total value for the class
divided by its number of animals; (b) otherwise as the Minister determines, considering the unit prices others in the
district use for comparable classes. **(4)** If the class's value at the unit price exceeds its market value, it may be
valued at fair market value. **(5)** A *class of animal* is a group of a species divided by age, breed or other
recognized division, as the taxpayer sets it when electing; a *registered animal* has a breed or national livestock
registration certificate; a *taxation year* includes a business's fiscal period.

Unit prices are rounded down.
-/

namespace Canteen.ITA.PrescribedInventory

open Canteen.ITA.Inventory

/-! ## Records, 1800 -/

/-- 1800: the inventory shows quantities and nature in enough detail to value it. -/
def recordsSufficient (showsQuantities showsNature detailedEnough : Bool) : Bool :=
  showsQuantities && showsNature && detailedEnough

/-! ## Fair market value, 1801 -/

/-- 1801: every item at fair market value (10(4) for work in progress and supplies); derivatives are not inventory. -/
def atMarket (i : Item) : Cents := if i.kind == .derivative then 0 else i.fairMarketValue

/-- 1801: the closing inventory of the whole business at fair market value. -/
def marketClosing (items : List Item) : Cents := (items.map atMarket).sum

/-! ## Livestock, 1802 -/

/-- 1802(1): animals outside the unit-price method. -/
inductive Excluded where
  | none
  /-- A registered animal (5). -/
  | registered
  /-- Bought for feedlot or similar operations. -/
  | feedlot
  /-- Bought by a drover or like person for resale. -/
  | drover
  deriving Repr, DecidableEq

/-- 1802(5): a class of animals, as the taxpayer divided them when electing. -/
structure AnimalClass where
  name : String
  /-- The animals of the class in the inventory at the end of the year. -/
  number : Nat
  /-- Their fair market value then. -/
  marketValue : Cents
  /-- 1802(3)(a): the class's number and total value in the inventory at the end of the year before the first elected
  year, if it was there. -/
  priorNumber : Nat
  priorValue : Cents
  /-- 1802(3)(b): the unit price the Minister determined, if the class was not there. -/
  ministerPrice : Cents
  excluded : Excluded
  deriving Repr, DecidableEq

/-- 1802(3): the unit price. -/
def AnimalClass.unitPrice (c : AnimalClass) : Cents :=
  if c.priorNumber = 0 then c.ministerPrice else c.priorValue / c.priorNumber

/-- 1802(1), (4): the class's value at the unit price, or at market value if lower and the taxpayer chooses. -/
def AnimalClass.value (useMarket : Bool) (c : AnimalClass) : Cents :=
  let atUnit := c.number * c.unitPrice
  if useMarket && c.marketValue < atUnit then c.marketValue else atUnit

/-- 1802(1), (2): the election, its first year, and a revocation, if any. -/
structure Election where
  firstYear : Nat
  revokedIn : Option Nat
  deriving Repr, DecidableEq

/-- 1802(1), (2): the election applies to the year. -/
def Election.applies (e : Election) (year : Nat) : Bool :=
  e.firstYear ≤ year &&
    match e.revokedIn with
    | some r => year < r
    | none => true

/-- 1802(2): after a revocation, a further election needs the Minister's concurrence. -/
def mayElectAgain (revoked concurrence : Bool) : Bool := !revoked || concurrence

/-- How the excluded animals (and a herd without an election) are valued: 10(1) or 1801. -/
inductive Fallback where
  | lowerOfCostAndValue (cost : Cents)
  | market
  deriving Repr, DecidableEq

/-- 1802: the closing value of a class: at the unit price under an election that applies, unless excluded; otherwise
the fallback. -/
def AnimalClass.closing (e : Option Election) (year : Nat) (useMarket : Bool) (fallback : Fallback)
    (c : AnimalClass) : Cents :=
  let elected := match e with
    | some e => e.applies year
    | none => false
  if elected && c.excluded == .none then c.value useMarket
  else match fallback with
    | .lowerOfCostAndValue cost => min cost c.marketValue
    | .market => c.marketValue

def explain (c : AnimalClass) : Finding :=
  ⟨true, [⟨s!"{c.name}: {c.number} animals at a unit price of {c.unitPrice} (cents): {c.value false}.",
    "ITR 1802(1), (3)"⟩], []⟩

/-! ## Properties -/

/-- 1801: at market, the inventory is at least what 10(1) gives a business (the lower of cost and value). -/
theorem market_ge (items : List Item) : closing .business items ≤ marketClosing items := by
  induction items with
  | nil => simp [closing, marketClosing]
  | cons i is ih =>
    simp only [closing, marketClosing, List.map_cons, List.sum_cons] at *
    have : i.valuation .business ≤ atMarket i := by
      unfold Item.valuation atMarket
      split
      · exact Nat.zero_le _
      · exact Nat.min_le_right _ _
    exact Nat.add_le_add this ih

/-- 1802(4): choosing market value never raises the class's value. -/
theorem market_option_le (c : AnimalClass) : c.value true ≤ c.value false := by
  unfold AnimalClass.value
  generalize c.number * c.unitPrice = u
  by_cases h : c.marketValue < u
  · simp [h]; exact Nat.le_of_lt h
  · simp [h]

/-- 1802(1): a registered animal is never on the unit-price method. -/
theorem registered_out (e : Option Election) (y : Nat) (m : Bool) (f : Fallback) (c : AnimalClass)
    (h : c.excluded = .registered) :
    c.closing e y m f = match f with
      | .lowerOfCostAndValue cost => min cost c.marketValue
      | .market => c.marketValue := by
  simp [AnimalClass.closing, h]

end Canteen.ITA.PrescribedInventory
