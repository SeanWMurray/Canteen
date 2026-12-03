import Canteen.ITA.S135.CooperativeShares

/-!
# Tests: tax deferred cooperative shares, section 135.1

Constructed examples.
-/

namespace Canteen.Tests.CooperativeShares

open Canteen Canteen.ITA Canteen.ITA.CooperativeShares

-- A grain cooperative issues a farmer $5,000 of shares as a 2024 patronage dividend: a tax deferred cooperative share;
-- not if issued in 2031, nor if redeemable for more than the patronage amount.
example : ({ issuedYear := 2024, member := .individual, patronage := 500000, redeemable := 500000 } : Share).qualifies = true := by decide
example : ({ issuedYear := 2031, member := .individual, patronage := 500000, redeemable := 500000 } : Share).qualifies = false := by decide
example : ({ issuedYear := 2024, member := .individual, patronage := 500000, redeemable := 600000 } : Share).qualifies = false := by decide

-- Year 1: $5,000 of shares received, no election: nothing included. Year 2: $3,000 received, electing to include
-- $1,000. Year 3: $4,000 redeemed: $3,000 included (the $1,000 already taxed is the tax paid balance).
example : inclusions 0 [{ received := 500000 }, { received := 300000, elected := 100000 }, { proceeds := 400000 }] = [0, 100000, 300000] := by decide
-- Electing more than received is capped at what was received.
example : ({ received := 300000, elected := 900000 } : Year).inclusion 0 = 300000 := by decide
-- Proceeds within the tax paid balance: nothing more included, and the balance falls.
example : ({ proceeds := 50000 } : Year).inclusion 100000 = 0 ∧ ({ proceeds := 50000 } : Year).balance 100000 = 50000 := by decide

-- (3): $10,000 paid in shares, $8,000 of member income: $6,800 deductible.
example : cooperativeDeduction 1000000 800000 = 680000 := by decide
-- (4): pledged as security: disposed of at the $5,000 patronage amount.
example : deemedProceeds { issuedYear := 2024, member := .individual, patronage := 500000, redeemable := 500000 } false true = some 500000 := by decide
-- (6), (7): nothing withheld on the issue; $600 on redeeming $4,000; nothing for an exempt plan trust or a stranger.
example : issueWithholding = 0 ∧ redemptionWithholding 400000 true false = 60000 ∧ redemptionWithholding 400000 true true = 0 ∧
    redemptionWithholding 400000 false false = 0 := by decide
-- "allowable disposition": redeemed after three years on leaving the cooperative; not after six.
example : allowable 3 false true false = true ∧ allowable 6 false true false = false := by decide

end Canteen.Tests.CooperativeShares
