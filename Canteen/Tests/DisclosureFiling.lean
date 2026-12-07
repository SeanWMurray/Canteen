import Canteen.ITA.S237_4.DisclosureFiling

/-!
# Tests: 237.3, 237.4, 237.5 (filing), 245(5.3) to (8)

Constructed examples.
-/

namespace Canteen.Tests.DisclosureFiling

open Canteen Canteen.ITA Canteen.ITA.DisclosureFiling

-- 237.4(4) to (8): the corporation expecting the benefit files unless it took prudent care; the law firm partner is
-- covered by the firm's return; an accountant unaware it was notifiable need not; the assistant who typed it: never.
example : Person.mustFile { role := .beneficiary } = true ∧ Person.mustFile { role := .beneficiary, prudent := true } = false := by decide
example : Person.mustFile { role := .advisorOrPromoter, coveredByEmployerOrPartnership := true } = false := by decide
example : Person.mustFile { role := .advisorOrPromoter, knew := false } = false := by decide
example : Person.mustFile { role := .clerical } = false := by decide

-- (9): obliged on day 10, entered on day 40: due day 100; the promoter by the earliest of the parties' days.
example : deadlineAB { obliged := some 10, entered := some 40 } = some 100 := by decide
example : deadlineCD [{ entered := some 40 }, { obliged := some 25 }] = some 115 := by decide

-- (2): the same consequences on a similar strategy: substantially similar.
example : substantiallySimilar true false true = true ∧ substantiallySimilar false true true = false := by decide
-- 237.3(14), (16): a reported flow-through share in the series: not reportable, unless issued mainly to avoid it.
example : stillReportable true true false = false ∧ stillReportable true true true = true := by decide
-- (3), (10): one return reporting steps 1 to 3 covers step 2.
example : covered [1, 2, 3] 2 = true ∧ covered [1, 3] 2 = false := by decide

-- 237.3(12.1), (12.2): voluntary returns: on time, deemed filed and 3 years; 200 days late, deemed filed and 1 year.
example : voluntary 100 120 = (true, 3) ∧ voluntary 320 120 = (true, 1) ∧ voluntary 600 120 = (false, 3) := by decide

-- 237.5: a reporting corporation with three uncertain tax treatments: three returns.
example : uncertainReturns true 3 = 3 ∧ uncertainReturns false 3 = 0 := by decide

-- 245(6) to (8): the counterparty asks on day 150 after a GAAR reassessment of the other side on day 0: valid; only
-- the $40,000 relating to the transaction is adjusted.
example : requestValid false 0 150 = true ∧ requestValid false 0 200 = false ∧ requestValid true 0 150 = false := by decide
example : permittedAdjustments true [(true, 40000_00), (false, 25000_00)] = 40000_00 := by decide

example : (explain { role := .beneficiary } { entered := some 40 }).conclusion = true := by decide

end Canteen.Tests.DisclosureFiling
