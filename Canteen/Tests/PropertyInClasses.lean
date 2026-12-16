import Canteen.ITA.S13.PropertyInClasses

/-!
# Tests: what the capital cost allowance classes leave out, leaseholds, additions and alterations, and the additional
# allowance for non-residential buildings, Regulations 1100(1)(a.1), (a.2), 1102, 1104(2)

Constructed examples.
-/

namespace Canteen.Tests.PropertyInClasses

open Canteen Canteen.ITA Canteen.ITA.PropertyInClasses

-- 1102(1)(e): a law firm's $15,000 painting by a foreign artist is not depreciable; by a Canadian artist it is; a $150
-- print is.
def painting (canadian : Bool) (cost : Cents) : Property :=
  { description := "Painting", art := some (.work cost canadian), acquired := ⟨2025, 4, 1⟩ }
example : (painting false 15000_00).inClass = false ∧ (painting true 15000_00).inClass = true ∧
    (painting false 150_00).inClass = true := by decide
-- A 6 m² hand-woven carpet: at $1,200 ($200 a square metre) it is depreciable; at $1,500 it is not.
example : (Art.textile 1200_00 600 false).caught = false ∧ (Art.textile 1500_00 600 false).caught = true := by decide
-- A 120-year-old desk costing $5,000 is not; an 1850 map is not; the same painting bought from a related company on a
-- 1102(14) rollover keeps its class.
example : (Art.antique 5000_00 120).caught = true ∧ (Art.engraving 1850).caught = true := by decide
example : ({ painting false 15000_00 with rolledOver := true } : Property).inClass = true := by decide
-- Land, inventory, and a partner's share of partnership equipment: none in a class.
example : ({ land := true } : Property).reasons = [.land] ∧
    ({ inventory := true, partnershipInterest := true } : Property).reasons = [.inventory, .partnershipInterest] := by
  decide

-- (5): a tenant who builds a warehouse on leased land has a building; one who paints and re-carpets has a leasehold
-- interest; a building bought in 1980 from the tenant who built it is a building, in 1972 it is not.
example : leasehold .built = .building ∧ leasehold .improved = .leaseholdInterest := by decide
example : leasehold (.fromFormerLessee ⟨1980, 5, 1⟩ false) = .building ∧
    leasehold (.fromFormerLessee ⟨1972, 5, 1⟩ false) = .leaseholdInterest := by decide

-- (19): an extension to a Class 3 building that would now be Class 1 is Class 1; were it a different kind of property
-- it keeps its own class.
example : additionClass "1" "3" "1" true = "1" ∧ additionClass "8" "3" "1" false = "8" := by decide
-- (20), (20.1).
example : nonArmsLengthFor1102_14 true true = false ∧ nonArmsLengthForIncentives false true = true := by decide

-- 1100(1)(a.1): a factory bought in 2024, in its own class, 95% used for manufacturing: 6% of $1,000,000 extra; 50%
-- manufacturing and 100% non-residential: 2%. Bought used before 2007: nothing.
def factory : Building := { acquired := ⟨2024, 6, 1⟩, separateClass := true, floorSpace := 1000,
                            manufacturingSpace := 950, nonResidentialSpace := 1000 }
example : factory.additionalAllowance 1000000_00 = 60000_00 := by decide
example : ({ factory with manufacturingSpace := 500 } : Building).additionalAllowance 1000000_00 = 20000_00 := by decide
example : ({ factory with usedBefore := true } : Building).additionalAllowance 1000000_00 = 0 := by decide
-- 1102(23), (24): a 500 m² manufacturing addition to a 1,000 m² warehouse not in its own class is a separate building;
-- together, 500 of 1,500 m² is manufacturing and all non-residential: 2% of the addition's $400,000.
def addition : Addition := { building := { factory with separateClass := false, manufacturingSpace := 0 },
                             floorSpace := 500, manufacturingSpace := 500, nonResidentialSpace := 500 }
example : addition.additionalAllowance 400000_00 = 8000_00 := by decide
-- (25): costs of a building under construction, incurred in 2006, are deemed incurred on March 19, 2007.
example : costDate ⟨2006, 9, 1⟩ false = ⟨2007, 3, 19⟩ ∧ costDate ⟨2006, 9, 1⟩ true = ⟨2006, 9, 1⟩ := by decide

example : (explain (painting false 15000_00)).conclusion = false := by decide

end Canteen.Tests.PropertyInClasses
