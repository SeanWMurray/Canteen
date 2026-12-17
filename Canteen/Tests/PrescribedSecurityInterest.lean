import Canteen.ITA.S227.PrescribedSecurityInterest

/-!
# Tests: mortgages that rank ahead of the deemed trust (227(4.2), Regulation 2201)

Constructed examples.
-/

namespace Canteen.Tests.PrescribedSecurityInterest

open Canteen Canteen.ITA Canteen.ITA.PrescribedSecurityInterest

-- A manufacturer fails to remit $80,000 of source deductions on 15 June 2025. Its bank's mortgage on the plant was
-- registered on 1 March 2020; $500,000 is outstanding at the failure; the bank also holds the owner's guarantee, worth
-- $100,000, and applies $20,000 of collections to the loan after the failure. Prescribed: $500,000 − $120,000 =
-- $380,000.
def bank : Mortgage :=
  { registered := some ⟨2020, 3, 1⟩, trustArose := ⟨2025, 6, 15⟩, outstanding := 50000000, otherRights := 10000000,
    appliedAfter := 2000000 }
example : bank.prescribed = 38000000 := by decide
-- The plant sells for $450,000: $380,000 to the bank first, $70,000 to the Receiver General, nothing more to the bank.
example : distribute 8000000 45000000 bank = (38000000, 7000000, 0, 0) := by decide
-- Without the guarantee and the collections the whole $500,000 is prescribed: the bank takes all $450,000.
example : distribute 8000000 45000000 { bank with otherRights := 0, appliedAfter := 0 } = (45000000, 0, 0, 0) := by decide
-- Registered the day the trust arose: not before it, so the Crown's $80,000 comes first and the bank takes $370,000.
example : distribute 8000000 45000000 { bank with registered := some ⟨2025, 6, 15⟩ } = (0, 8000000, 37000000, 0) := by
  decide
-- Unregistered, or a general security agreement over equipment, rents or a statutory lien: nothing prescribed.
example : ({ bank with registered := none } : Mortgage).prescribed = 0 := by decide
example : ({ bank with charge := .removableEquipment } : Mortgage).prescribed = 0 := by decide
example : ({ bank with charge := .rents } : Mortgage).prescribed = 0 := by decide
example : ({ bank with charge := .statutory } : Mortgage).prescribed = 0 := by decide
-- A failure before 2000: no reduction for other rights.
example : ({ bank with failureAfter1999 := false } : Mortgage).prescribed = 50000000 := by decide
-- Other security worth more than the loan: nothing prescribed.
example : ({ bank with otherRights := 60000000 } : Mortgage).prescribed = 0 := by decide

#guard (explain 8000000 45000000 bank).conclusion
#guard !(explain 8000000 45000000 { bank with registered := none }).conclusion

end Canteen.Tests.PrescribedSecurityInterest
