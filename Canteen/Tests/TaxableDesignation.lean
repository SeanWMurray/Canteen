import Canteen.ITA.Reg5900.TaxableDesignation

/-!
# Tests: designating exempt surplus dividends as taxable (Regulations 5900(2), (3), 5901(2.2), (3))

Constructed examples.
-/

namespace Canteen.Tests.TaxableDesignation

open Canteen Canteen.ITA Canteen.ITA.SurplusOrdering Canteen.ITA.TaxableDesignation

-- A $1,000,000 dividend from a UK affiliate: $700,000 out of exempt surplus and $300,000 out of taxable surplus.
-- Canco designates $200,000 so that underlying foreign tax comes with it (or to absorb a loss): $500,000 exempt,
-- $500,000 taxable.
def paid : Parts := ⟨70000000, 0, 30000000, 0⟩
example : designate paid 20000000 = ⟨50000000, 0, 50000000, 0⟩ := by decide
-- Designating $900,000: only the $700,000 exempt part moves.
example : designate paid 90000000 = ⟨0, 0, 100000000, 0⟩ := by decide
example : (designate paid 90000000).total = paid.total := by decide
-- A share with a 93(1) election: no designation.
example : designate paid 20000000 true = paid := by decide
-- An individual's $10,000 dividend from a US affiliate: taxable surplus.
example : individual 1000000 = ⟨0, 0, 1000000, 0⟩ := by decide
-- A late 5901(2.1) election: counts only with the Minister's consent.
example : lateElectionCounts false true = true ∧ lateElectionCounts false false = false := by decide

#guard (explain paid 20000000).conclusion
#guard !(explain paid 0).conclusion

end Canteen.Tests.TaxableDesignation
