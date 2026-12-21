import Canteen.ITA.S118_1.GiftReceipts

/-!
# Tests: gifts, receipts and certificates, the order of carried-forward gifts, reassessment, the 2025 extension

Constructed examples.
-/

namespace Canteen.Tests.GiftReceipts

open Canteen Canteen.ITA Canteen.ITA.GiftReceipts

example : counts .charitable { receipt := true } = true := by decide
-- A painting given to a gallery with a receipt but no export review board certificate does not count as cultural.
example : counts .cultural { receipt := true } = false := by decide
example : counts .cultural { receipt := true, culturalCertificate := true } = true := by decide
-- An ecological gift needs both certificates.
example : counts .ecological { receipt := true, ecologicalCertificates := 1 } = false := by decide

-- Gifts carried from 2022 ($3,000) and 2023 ($2,000); $4,000 is claimed: 2022's go first.
example : applyOldestFirst [300000, 200000] 400000 = [300000, 100000] := by decide

example : reassessable true true = true := by decide

-- A $500 e-transfer to a food bank on February 20, 2025, claimed for 2024: deemed made in 2024.
def foodBank : LateGift :=
  { date := 20250220, yearEnd := 20241231, wouldBeCreditable := true, claimedForThatYear := true,
    payment := .electronic }
example : foodBank.deemedEarlier = true := by decide
example : (explain foodBank).conclusion = true := by decide
-- Made on March 3, 2025: too late.
def march : LateGift := { foodBank with date := 20250303 }
example : march.deemedEarlier = false := by decide
-- Donated shares: not eligible.
def shares : LateGift := { foodBank with payment := .securities }
example : shares.deemedEarlier = false := by decide
-- Through payroll at work: not eligible.
def payroll : LateGift := { foodBank with payroll := true }
example : payroll.deemedEarlier = false := by decide
-- Not claimed for 2024: stays in 2025.
def unclaimed : LateGift := { foodBank with claimedForThatYear := false }
example : unclaimed.deemedEarlier = false := by decide
