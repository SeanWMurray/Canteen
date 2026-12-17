import Canteen.ITA.S186.PartIVExemptions

/-!
# Tests: corporations and dividends exempt from Part IV (186.1, 186.2, Regulations 6703, 6704)

Constructed examples.
-/

namespace Canteen.Tests.PartIVExemptions

open Canteen Canteen.ITA Canteen.ITA.PartIVExemptions

-- A private holding corporation with $38,333 of Part IV tax computed: it pays it.
def holdco : Facts := {}
example : partIVTax holdco 3833300 = 3833300 := by decide
-- A bankrupt for part of the year: nothing.
example : partIVTax { bankruptInYear := true } 3833300 = 0 := by decide
-- A private insurance corporation throughout the year: nothing.
example : partIVTax { throughoutYear := some .insurer } 3833300 = 0 := by decide
-- A prescribed labour-sponsored venture capital corporation: nothing.
example : partIVTax { throughoutYear := some .labourSponsored } 1000000 = 0 := by decide
example : (explain { throughoutYear := some .bank }).conclusion = true ∧ (explain holdco).conclusion = false := by decide

-- 186.2: a provincial venture capital corporation receives $50,000 of dividends from a business it invested in under
-- its statute, and $20,000 from a listed bank: only the $20,000 counts for 186(1).
def fromInvestee : Dividend := { amount := 5000000, recipientVentureCapitalThroughout := true, qualifyingWhenAcquired := true }
def fromBank : Dividend := { amount := 2000000, recipientVentureCapitalThroughout := true, qualifyingWhenAcquired := false }
example : counted [fromInvestee, fromBank] = 2000000 := by decide
-- Registered only part of the year: both count.
example : counted [{ fromInvestee with recipientVentureCapitalThroughout := false }, fromBank] = 7000000 := by decide

end Canteen.Tests.PartIVExemptions
