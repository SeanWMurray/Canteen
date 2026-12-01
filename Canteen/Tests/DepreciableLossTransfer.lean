import Canteen.ITA.S13.DepreciableLossTransfer

/-!
# Tests: a terminal loss on depreciable property transferred to an affiliate (13(21.2))

Opco sells its only Class 8 equipment (cost $100,000, UCC $80,000, worth $50,000) to its sister corporation for
$50,000. Constructed examples.
-/

namespace Canteen.Tests.DepreciableLossTransfer

open Canteen Canteen.ITA Canteen.ITA.DepreciableLossTransfer

def sale : Facts := { capitalCost := 10000000, classUcc := 8000000, propertyValue := 5000000, classValue := 5000000, proceeds := 5000000 }

-- The $30,000 terminal loss is suspended: Opco's proceeds are $80,000, and it keeps a $30,000 property of the class.
example : applies sale = true ∧ transferorProceeds sale = 8000000 ∧ suspended sale = 3000000 := by decide
-- The sister's capital cost is $100,000 with $50,000 of allowance treated as taken: $50,000 to depreciate.
example : ownerCapitalCost sale = 10000000 ∧ ownerDeemedAllowance sale = 5000000 := by decide
-- Sold to a stranger: no suspension, a terminal loss as usual.
example : suspended { sale with affiliatedOwns := false } = 0 := by decide
-- Other equipment in the class (UCC $120,000 in all, worth $150,000): this property's share of UCC is $40,000, below
-- the $50,000 proceeds: no loss to suspend.
example : applies { sale with classUcc := 12000000, classValue := 15000000 } = false := by decide
-- Two years later the sister sells to a stranger: what is left of the $30,000 (say $22,000 after allowance) is released.
example : released 2200000 { leftGroup := true } = 2200000 ∧ released 2200000 {} = 0 := by decide

end Canteen.Tests.DepreciableLossTransfer
