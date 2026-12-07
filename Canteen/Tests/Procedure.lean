import Canteen.ITA.S244.Procedure

/-!
# Tests: 244(1) to (6.1), (14) to (15), (20) to (22)

Constructed examples.
-/

set_option maxRecDepth 8000

namespace Canteen.Tests.Procedure

open Canteen Canteen.ITA Canteen.ITA.Procedure

-- 244(1), (3): a CRA investigator lays an information in Toronto against a company carrying on business there.
example : mayLay .craOfficer = true ∧ mayLay .other = false := by decide
example : jurisdiction false true false false = true := by decide

-- 244(4): a false return filed on 2019-06-30: the information must be laid by 2027-06-30.
example : limitationEnds ⟨2019, 6, 30⟩ = ⟨2027, 6, 30⟩ := by decide
example : timely ⟨2019, 6, 30⟩ ⟨2027, 6, 30⟩ = true ∧ timely ⟨2019, 6, 30⟩ ⟨2027, 7, 1⟩ = false := by decide

-- 244(14), (15): a notice of reassessment dated 2026-03-15 and mailed on 2026-03-20: presumed sent, and the
-- reassessment made, on 2026-03-15.
example : assessedOn (.mailOrElectronic ⟨2026, 3, 15⟩) = some ⟨2026, 3, 15⟩ := by decide
-- (14.2): a corporation's notice posted to My Business Account on 2026-05-01: sent and received then; if it asked on
-- 2026-03-01 for mail: no presumption; if it asked on 2026-04-20 (fewer than 30 days before): still posted.
example : presumedSent (.businessAccount ⟨2026, 5, 1⟩ none) = some ⟨2026, 5, 1⟩ := by decide
example : presumedSent (.businessAccount ⟨2026, 5, 1⟩ (some ⟨2026, 3, 1⟩)) = none := by decide
example : presumedSent (.businessAccount ⟨2026, 5, 1⟩ (some ⟨2026, 4, 20⟩)) = some ⟨2026, 5, 1⟩ := by decide
-- (14.1): an individual sole proprietor's notice with online mail authorized: the alert date.
example : presumedSent (.individualAccount ⟨2026, 5, 2⟩ true) = some ⟨2026, 5, 2⟩ := by decide
example : presumedSent (.individualAccount ⟨2026, 5, 2⟩ false) = none := by decide

-- 244(20): a notice sent to an LP's office or to its general partner reaches every member; to a limited partner: not.
example : givenToAllMembers .partnership = true ∧ givenToAllMembers (.member false) = true := by decide
example : givenToAllMembers (.member true) = false := by decide

example : (explain (.mailOrElectronic ⟨2026, 3, 15⟩)).conclusion = true := by decide

end Canteen.Tests.Procedure
