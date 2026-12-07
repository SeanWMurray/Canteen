import Canteen.ITA.S222.CollectionMeasures

/-!
# Tests: 223, 225, 225.2, 226

Constructed examples.
-/

namespace Canteen.Tests.CollectionMeasures

open Canteen Canteen.ITA Canteen.ITA.CollectionMeasures

-- 223(1): unremitted CPP and EI are certifiable; a GST debt is not (another Act).
example : Source.pensionPlan.certifiable = true ∧ Source.other.certifiable = false := by decide
-- (3), (4): $180,000 certified, $9,000 of interest, $1,200 of registration costs: $190,200.
example : judgmentAmount 180000_00 9000_00 1200_00 = 190200_00 := by decide
-- (6): a bank mortgage registered before the memorial ranks ahead; one after, behind.
example : ranksBehind ⟨2025, 5, 1⟩ ⟨2024, 1, 10⟩ = true ∧ ranksBehind ⟨2025, 5, 1⟩ ⟨2025, 9, 1⟩ = false := by decide
-- A $700,000 sale, a $600,000 prior mortgage: the memorial recovers $100,000 of its $190,200.
example : memorialRecovery 700000_00 600000_00 190200_00 = 100000_00 := by decide
-- (9): a sheriff's sale without the Minister's consent: not allowed.
example : saleAllowed false = false := by decide

-- 225(1): notice March 1, 2025: seizure from April 1 if unpaid.
example : seizureAllowed ⟨2025, 3, 1⟩ ⟨2025, 4, 1⟩ false = true ∧ seizureAllowed ⟨2025, 3, 1⟩ ⟨2025, 3, 20⟩ false = false := by decide
-- (2): seized April 2: auction after April 12.
example : auctionAllowed ⟨2025, 4, 2⟩ ⟨2025, 4, 13⟩ false = true ∧ auctionAllowed ⟨2025, 4, 2⟩ ⟨2025, 4, 10⟩ false = false := by decide
-- (4): equipment sold for $60,000 on a $45,000 debt with $2,000 of costs: $13,000 back to the owner.
example : surplus 60000_00 45000_00 2000_00 = 13000_00 := by decide
-- (5): tools of the trade exempt under provincial law: not seizable.
example : seizable true = false := by decide

-- 225.2: reasonable grounds: authorized; served 48 hours later: in time; 96 hours: not, unless the judge so ordered.
example : authorized true = true ∧ servedInTime 48 false = true ∧ servedInTime 96 false = false ∧ servedInTime 96 true = true := by decide
-- (8), (9): served May 1, review applied May 20, heard May 27: timely; applied June 10: not, unless extended.
example : reviewTimely ⟨2025, 5, 1⟩ ⟨2025, 5, 20⟩ ⟨2025, 5, 27⟩ false = true := by decide
example : reviewTimely ⟨2025, 5, 1⟩ ⟨2025, 6, 10⟩ ⟨2025, 6, 20⟩ false = false := by decide
example : reviewTimely ⟨2025, 5, 1⟩ ⟨2025, 6, 10⟩ ⟨2025, 6, 20⟩ true = true := by decide
-- (13): no appeal.
example : appealable .setAside = false := by decide

-- 226: an owner selling up and moving abroad: $40,000 due and $25,000 not yet due, all demandable.
example : demandable true 40000_00 25000_00 = 65000_00 ∧ demandable false 40000_00 25000_00 = 40000_00 := by decide

example : (explain 60000_00 45000_00 2000_00).conclusion = true := by decide

end Canteen.Tests.CollectionMeasures
