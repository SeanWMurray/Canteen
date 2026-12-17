import Canteen.ITA.S88.AffiliateElectionDeadlines

/-!
# Tests: when foreign affiliate elections must be made (Regulation 5911)

Constructed examples.
-/

namespace Canteen.Tests.AffiliateElectionDeadlines

open Canteen Canteen.ITA Canteen.ITA.AffiliateElectionDeadlines

-- Canco (December year-end, filing-due June 30) liquidates its US affiliate, whose year ends September 30, 2026: the
-- 88(3.1) election is due June 30, 2027.
def canco : Elector := .taxpayer ⟨2027, 6, 30⟩
example : deadline [canco] = some ⟨2027, 6, 30⟩ := by decide
example : onTime [canco] ⟨2027, 6, 30⟩ = true := by decide
example : onTime [canco] ⟨2027, 7, 1⟩ = false := by decide

-- A partnership whose members' filing-due dates are June 30, March 31 and September 30, 2027: due March 31.
def lp : Elector := .partnership [⟨2027, 6, 30⟩, ⟨2027, 3, 31⟩, ⟨2027, 9, 30⟩]
example : deadline [lp] = some ⟨2027, 3, 31⟩ := by decide
-- A joint 90(3) election by Canco and a connected partnership: the earlier, March 31.
example : deadline [canco, lp] = some ⟨2027, 3, 31⟩ := by decide

-- An 88(3.3) election made on time on June 1, 2027, amended May 30, 2037 (within ten years of June 30, 2027) after
-- reasonable efforts, with the Minister's consent: allowed; July 1, 2037: too late; without the consent: not allowed.
example : amendable .distribution88_3_3 [canco] ⟨2027, 6, 1⟩ ⟨2037, 5, 30⟩ true true = true := by decide
example : amendable .distribution88_3_3 [canco] ⟨2027, 6, 1⟩ ⟨2037, 6, 30⟩ true true = true := by decide
example : amendable .distribution88_3_3 [canco] ⟨2027, 6, 1⟩ ⟨2037, 7, 1⟩ true true = false := by decide
example : amendable .distribution88_3_3 [canco] ⟨2027, 6, 1⟩ ⟨2030, 1, 1⟩ true false = false := by decide
-- A late original, or an 88(3.1) election: cannot be amended this way.
example : amendable .distribution88_3_3 [canco] ⟨2027, 8, 1⟩ ⟨2030, 1, 1⟩ true true = false := by decide
example : amendable .liquidation88_3_1 [canco] ⟨2027, 6, 1⟩ ⟨2030, 1, 1⟩ true true = false := by decide

#guard (explain [canco] ⟨2027, 6, 1⟩).conclusion

end Canteen.Tests.AffiliateElectionDeadlines
