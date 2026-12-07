import Canteen.ITA.S169.Appeals

/-!
# Tests: 166.1, 166.2, 167, 169(1), (2) to (4)

Constructed examples.
-/

set_option maxRecDepth 8000

namespace Canteen.Tests.Appeals

open Canteen Canteen.ITA Canteen.ITA.Appeals

-- 166.1(7): a corporation's objection was due on 2026-06-15; it applies on 2027-02-01 showing it intended to object:
-- may be granted; on 2027-06-16: too late; without showing it acted as soon as it could: no.
example : lastApplicationDay ⟨2026, 6, 15⟩ = ⟨2027, 6, 15⟩ := by decide
example : objectionExtension ⟨2026, 6, 15⟩ ⟨2027, 2, 1⟩ {} = true := by decide
example : objectionExtension ⟨2026, 6, 15⟩ ⟨2027, 6, 16⟩ {} = false := by decide
example : objectionExtension ⟨2026, 6, 15⟩ ⟨2027, 2, 1⟩ { asSoonAsPermitted := false } = false := by decide
-- (6): granted by a letter sent 2027-03-10: the objection is served then.
example : servedOn ⟨2027, 3, 10⟩ = ⟨2027, 3, 10⟩ := by decide

-- 166.2(1): applied 2027-02-01, no decision: may go to the Tax Court from 2027-05-02; refused on 2027-03-10: until
-- 2027-06-08.
example : mayApplyToCourt ⟨2027, 2, 1⟩ none ⟨2027, 5, 2⟩ = true ∧ mayApplyToCourt ⟨2027, 2, 1⟩ none ⟨2027, 4, 1⟩ = false := by
  decide
example : mayApplyToCourt ⟨2027, 2, 1⟩ (some ⟨2027, 3, 10⟩) ⟨2027, 6, 8⟩ = true := by decide
example : mayApplyToCourt ⟨2027, 2, 1⟩ (some ⟨2027, 3, 10⟩) ⟨2027, 6, 9⟩ = false := by decide

-- 169(1): objection served 2026-01-10 and confirmed on 2026-09-01: appeal by 2026-11-30; no decision: any time from
-- 2026-04-10.
example : appealDue ⟨2026, 9, 1⟩ = ⟨2026, 11, 30⟩ := by decide
example : mayAppeal ⟨2026, 1, 10⟩ (some ⟨2026, 9, 1⟩) ⟨2026, 11, 30⟩ = true := by decide
example : mayAppeal ⟨2026, 1, 10⟩ (some ⟨2026, 9, 1⟩) ⟨2026, 12, 1⟩ = false := by decide
example : mayAppeal ⟨2026, 1, 10⟩ none ⟨2026, 4, 10⟩ = true ∧ mayAppeal ⟨2026, 1, 10⟩ none ⟨2026, 4, 9⟩ = false := by
  decide
-- 167(5): the Court extends if applied by 2027-11-30 with reasonable grounds for the appeal; without them: no.
example : appealExtension ⟨2026, 11, 30⟩ ⟨2027, 5, 1⟩ {} = true := by decide
example : appealExtension ⟨2026, 11, 30⟩ ⟨2027, 5, 1⟩ { reasonableGrounds := false } = false := by decide

-- 169(2): a loss carryback reassessment: only matters arising from it; (2.2): a waived issue: never.
example : issueAppealable true false false = false ∧ issueAppealable true true false = true := by decide
example : issueAppealable false true true = false := by decide
-- 169(2.1): a large corporation seeking $2,000,000 on appeal for an issue specified at $1,200,000: $1,200,000; an issue
-- not described: nothing; a new issue in the reassessment: all.
example : largeRelief true false 1200000_00 2000000_00 = 1200000_00 := by decide
example : largeRelief false false 1200000_00 2000000_00 = 0 ∧ largeRelief false true 0 2000000_00 = 2000000_00 := by decide

example : (explain ⟨2026, 1, 10⟩ (some ⟨2026, 9, 1⟩) ⟨2026, 10, 1⟩).conclusion = true := by decide

end Canteen.Tests.Appeals
