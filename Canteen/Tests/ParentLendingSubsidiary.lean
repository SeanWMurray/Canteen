import Canteen.ITA.S218.ParentLendingSubsidiary

/-!
# Tests: 218

Constructed examples.
-/

namespace Canteen.Tests.ParentLendingSubsidiary

open Canteen Canteen.ITA Canteen.ITA.ParentLendingSubsidiary

-- A US parent issues Canadian-dollar notes to Canadian pension funds and lends the money at the same rate to its
-- Canadian finance subsidiary; election filed 90 days after the payment: $2,000,000 of interest is paid by the
-- subsidiary straight to the funds, none to the parent.
def notes : Arrangement := { electionLag := some 90 }
example : notes.applies = true ∧ notes.paidToNonResident 2000000_00 = 0 := by decide
-- Interest paid 400 days before the election: outside it.
example : ({ electionLag := some 400 } : Arrangement).paidToNonResident 2000000_00 = 2000000_00 := by decide
-- (2): through a Canadian holding company to its lending subsidiary: the same.
example : ({ notes with route := .throughHolding } : Arrangement).applies = true := by decide
-- US-dollar notes, a higher rate to the subsidiary, or no election: no.
example : ({ notes with canadianCurrency := false } : Arrangement).applies = false := by decide
example : ({ notes with sameRate := false } : Arrangement).applies = false := by decide
example : ({} : Arrangement).applies = false := by decide

example : (explain notes).conclusion = true := by decide

end Canteen.Tests.ParentLendingSubsidiary
