import Canteen.ITA.S122_93.PersonalSupportWorker

/-!
# Tests: the personal support worker tax credit

Constructed examples.
-/

namespace Canteen.Tests.PersonalSupportWorker

open Canteen Canteen.ITA Canteen.ITA.PersonalSupportWorker

-- Ama earns $38,000 as a personal support worker at an Ontario long-term care home in 2026: 5% is $1,900, capped at
-- $1,100.
def ama : Facts :=
  { begins := 2026, ends := 2026, eligibleWorker := true, filed := true, claimed := true,
    earnings := [⟨.other, 3800000, true⟩] }
example : credit ama = 110000 := by decide

-- Part-time, $15,000: $750.
def partTime : Facts := { ama with earnings := [⟨.other, 1500000, true⟩] }
example : credit partTime = 75000 := by decide

-- $10,000 in Alberta and $20,000 in British Columbia: only the Alberta work counts, $500.
def mover : Facts := { ama with earnings := [⟨.other, 1000000, true⟩, ⟨.britishColumbia, 2000000, true⟩] }
example : yearlyEligible mover = 1000000 := by decide
example : credit mover = 50000 := by decide

-- Uncertified earnings do not count.
def uncertified : Facts := { ama with earnings := [⟨.other, 3800000, false⟩] }
example : credit uncertified = 0 := by decide

-- The 2025 year is too early, and 2031 too late.
def early : Facts := { ama with begins := 2025, ends := 2025 }
example : credit early = 0 := by decide
def late : Facts := { ama with begins := 2031, ends := 2031 }
example : credit late = 0 := by decide

-- No claim, no credit.
def noClaim : Facts := { ama with claimed := false }
example : credit noClaim = 0 := by decide

example : (explain ama).conclusion = true := by decide
