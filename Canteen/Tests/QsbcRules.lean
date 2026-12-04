import Canteen.ITA.S110_6.QsbcRules

/-!
# Tests: rules for qualified small business corporation shares, 110.6(14) to (16)

Constructed examples.
-/

namespace Canteen.Tests.QsbcRules

open Canteen Canteen.ITA Canteen.ITA.QsbcRules

def jan2024 : Date := ⟨2024, 1, 15⟩
def jan2026 : Date := ⟨2026, 1, 15⟩
def jan2026early : Date := ⟨2026, 1, 14⟩
def jun2025 : Date := ⟨2025, 6, 1⟩

-- Held exactly 24 months: yes; a day short: no.
example : held24 jan2024 jan2026 = true ∧ held24 jan2024 jan2026early = false := by decide

-- (14)(a): 150 identical shares from lots of 100 (2020) and 100 (2025) come 100 from the first, 50 from the second.
def lots : List (Date × Nat) := [(⟨2020, 3, 1⟩, 100), (jun2025, 100)]
example : fifo lots 150 = [(⟨2020, 3, 1⟩, 100), (jun2025, 50)] := by decide
example : fifo lots 80 = [(⟨2020, 3, 1⟩, 80)] := by decide
example : fifo lots 0 = [] := by decide

-- (14)(f): shares issued for cash in mid-2025 and sold in January 2026 fail the holding test; issued for shares, a
-- business or as a stock dividend, they pass; bought from a related person, they pass; from an unrelated one, not.
example : holdingTest jun2025 jan2026 .otherIssue true = false := by decide
example : holdingTest jun2025 jan2026 .forShares false = true ∧ holdingTest jun2025 jan2026 .forBusiness false = true ∧
    holdingTest jun2025 jan2026 .stockDividend false = true := by decide
example : holdingTest jun2025 jan2026 .transfer true = true ∧ holdingTest jun2025 jan2026 .transfer false = false := by
  decide
-- Issued for cash in 2024 and held 24 months: passes; issued before June 14, 1988: no deeming.
example : holdingTest jan2024 jan2026 .otherIssue false = true := by decide
example : deemedUnrelatedBefore .otherIssue false = false := by decide

-- (14)(c), (d), (e): a trust beneficiary, a partner, a corporation acquiring for its common shares are related.
example : ({ beneficiary := true } : Relation).holds = true ∧ ({ partner := true } : Relation).holds = true ∧
    ({ forCommonShares := true } : Relation).holds = true ∧ ({} : Relation).holds = false := by decide

-- (14)(g): on death, a share failing only the ownership test that qualified 8 months earlier counts.
example : onDeath true true = true ∧ onDeath false true = false := by decide

-- (15)(a): a $1,000,000 policy with $50,000 cash surrender value counts at $50,000 before death; after, $1,000,000 of
-- proceeds to redeem the shares counts at $50,000 within the period, and at $1,000,000 after it.
example : policyValue true 1000000_00 50000_00 0 0 false = 50000_00 := by decide
example : policyValue false 1000000_00 50000_00 1000000_00 0 true = 50000_00 := by decide
example : policyValue false 1000000_00 50000_00 1000000_00 0 false = 1000000_00 := by decide
-- Proceeds not for redemption count in full.
example : policyValue false 1000000_00 50000_00 600000_00 400000_00 true = 450000_00 := by decide

-- (15)(b): shares of a corporation connected only in the qualified share sense: nil; connected under 186(4): full.
example : connectedValue 300000_00 true false = 0 ∧ connectedValue 300000_00 true true = 300000_00 := by decide

-- "All or substantially all" and "more than 50%".
example : ninety 90 100 = true ∧ ninety 89 100 = false ∧ overHalf 51 100 = true ∧ overHalf 50 100 = false := by decide

example : (explain jun2025 jan2026 .otherIssue true).conclusion = false := by decide

end Canteen.Tests.QsbcRules
