import Canteen.ITA.S152.Determinations

/-!
# Tests: 152(1), (1.1) to (3), (3.4), (3.5), (4.4), (7) to (10)

Constructed examples.
-/

namespace Canteen.Tests.Determinations

open Canteen Canteen.ITA Canteen.ITA.Determinations

set_option maxRecDepth 8000

-- 152(1.1), (1.2)(b): a corporation reported a $200,000 non-capital loss; the Minister finds $150,000: determined on
-- request; not on its own motion.
example : lossDetermined true 200000_00 150000_00 = true ∧ lossDetermined false 200000_00 150000_00 = false := by decide
-- (1.11), (1.12): a GAAR amount relevant to a 2027 year can be determined in 2026; one relevant only to 2024: not.
example : gaarAmountDeterminable [⟨2027, 12, 31⟩] ⟨2026, 6, 1⟩ = true := by decide
example : gaarAmountDeterminable [⟨2024, 12, 31⟩] ⟨2026, 6, 1⟩ = false := by decide
example : gaarDetermination true = true := by decide

-- Regulation 229(5): a December 31, 2024 fiscal period: individuals March 31, 2025; corporations May 31, 2025; mixed
-- March 31, 2025; a June 30, 2024 period with corporate members: November 30, 2024.
example : returnDue .individuals ⟨2024, 12, 31⟩ = ⟨2025, 3, 31⟩ ∧ returnDue .corporations ⟨2024, 12, 31⟩ = ⟨2025, 5, 31⟩ := by decide
example : returnDue .mixed ⟨2024, 12, 31⟩ = ⟨2025, 3, 31⟩ ∧ returnDue .corporations ⟨2024, 6, 30⟩ = ⟨2024, 11, 30⟩ := by decide
-- (1.4): filed on time: until March 31, 2028; filed late on September 15, 2025: until September 15, 2028.
example : determinationDeadline .individuals ⟨2024, 12, 31⟩ ⟨2025, 3, 20⟩ = ⟨2028, 3, 31⟩ := by decide
example : determinationDeadline .individuals ⟨2024, 12, 31⟩ ⟨2025, 9, 15⟩ = ⟨2028, 9, 15⟩ := by decide
-- (1.9): a waiver by the designated member: valid.
example : waiverValid true false = true ∧ waiverValid false false = false := by decide
-- (1.7)(b): appeals ended March 1, 2030: members reassessed until March 1, 2031.
example : memberDeadline ⟨2030, 3, 1⟩ = ⟨2031, 3, 1⟩ := by decide
-- (1.8): the Tax Court finds on June 1, 2029 that an investor was never a member: until June 1, 2030 for related
-- matters.
example : nonExistenceDeadline ⟨2029, 6, 1⟩ true = some ⟨2030, 6, 1⟩ ∧ nonExistenceDeadline ⟨2029, 6, 1⟩ false = none := by decide
-- (1.6): two members not notified: still valid.
example : determinationValid true 2 = true := by decide

-- (3), (7): tax of $50,000 is owed whether $30,000 was assessed or reported.
example : liability 50000_00 30000_00 30000_00 = 50000_00 := by decide
-- (9): an assessment of $80,000 defended as business income rather than capital gains: up to $80,000, even if the new
-- basis supports $95,000; lost evidence the court will not admit: no.
example : alternativeBasis false false 80000_00 95000_00 = some 80000_00 ∧ alternativeBasis true false 80000_00 95000_00 = none := by decide
example : alternativeBasis true true 80000_00 60000_00 = some 60000_00 := by decide
-- (10): security held: not yet assessed for the provinces.
example : assessedForAgreements true false = false ∧ assessedForAgreements false false = true := by decide

example : (explain .individuals ⟨2024, 12, 31⟩ ⟨2025, 3, 20⟩).conclusion = true := by decide

end Canteen.Tests.Determinations
