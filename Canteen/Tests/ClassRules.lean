import Canteen.ITA.S13.ClassRules

/-!
# Tests: which class a property joins, ITR 1101(1), (1a), (5b.1), (5p), (5q); 1102(14), (14.11), (14.12)

Constructed examples.
-/

namespace Canteen.Tests.ClassRules

open Canteen Canteen.ITA Canteen.ITA.ClassRules

-- 1101(1): a restaurant's furniture ($20,000) and a catering business's furniture ($5,000), both Class 8: two classes.
example : pools [{ cls := "8", source := .business 1, capitalCost := 2000000 }, { cls := "8", source := .business 2, capitalCost := 500000 }] =
    [(⟨"8", .business 1, none⟩, 2000000), (⟨"8", .business 2, none⟩, 500000)] := by decide
-- Two pieces of furniture in the same business: one class of $25,000.
example : pools [{ cls := "8", source := .business 1, capitalCost := 2000000 }, { cls := "8", source := .business 1, capitalCost := 500000 }] =
    [(⟨"8", .business 1, none⟩, 2500000)] := by decide
-- A rental building's equipment (property income) is apart from the business's.
example : ({ cls := "8", source := .property, capitalCost := 100 } : Property).key ≠ ({ cls := "8", source := .business 1, capitalCost := 100 } : Property).key := by
  decide

-- 1102(14): a computer bought from the owner's other corporation, which had it in Class 8 (acquired before Class 50
-- existed), stays in Class 8.
example : ({ cls := "50", source := .business 1, acquisition := .rollover "8" none, capitalCost := 300000 } : Property).key.cls = "8" := by decide
-- Bought at arm's length: Class 50.
example : ({ cls := "50", source := .business 1, capitalCost := 300000 } : Property).key.cls = "50" := by decide
-- 1101(5b.1): an elected eligible non-residential building is in a class of its own.
example : ({ cls := "1", source := .business 1, electedSeparate := some 7, capitalCost := 50000000 } : Property).key = ⟨"1", .business 1, some 7⟩ := by
  decide

-- 1101(5p): $1,500 of software in Class 8 may be elected separately; $900 may not.
example : officeEquipmentEligible "8" 150000 true = true ∧ officeEquipmentEligible "8" 90000 true = false := by decide

-- 1102(14.12): $10,000 of Class 41 mining property from a related corporation whose Class 41 balance was $6,000 (reduced
-- by $7,000 if it could be): $6,000 stays in Class 41, $4,000 goes to Class 41.2.
example : class41Split 1000000 600000 700000 = (600000, 400000) := by decide

end Canteen.Tests.ClassRules
