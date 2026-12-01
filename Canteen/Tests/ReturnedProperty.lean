import Canteen.ITA.S118_1.ReturnedProperty

/-!
# Tests: property returned to a donor (118.1(25) to (27))

A donor gave a charity a painting worth $40,000 and received a receipt. Constructed examples.
-/

namespace Canteen.Tests.ReturnedProperty

open Canteen Canteen.ITA Canteen.ITA.ReturnedProperty

-- The charity returns the painting: no gift and no disposition; an information return is due.
example : gift ⟨4000000, .same, true⟩ = 0 ∧ proceeds ⟨4000000, .same, true⟩ = none ∧ informationReturn ⟨4000000, .same, true⟩ = true := by decide
-- It returns a sculpture worth $15,000 instead: the painting is disposed of for $40,000 and the gift falls to $25,000.
example : proceeds ⟨4000000, .other 1500000, true⟩ = some 4000000 ∧ gift ⟨4000000, .other 1500000, true⟩ = 2500000 := by decide
-- A returned object worth $45,000: disposed of for $45,000, no gift left.
example : proceeds ⟨4000000, .other 4500000, true⟩ = some 4500000 ∧ gift ⟨4000000, .other 4500000, true⟩ = 0 := by decide
-- A $30 item returned: no information return.
example : informationReturn ⟨4000000, .other 3000, true⟩ = false := by decide

end Canteen.Tests.ReturnedProperty
