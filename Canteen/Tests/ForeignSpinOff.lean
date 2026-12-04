import Canteen.ITA.S86_1.ForeignSpinOff

/-!
# Tests: foreign spin-offs

Constructed examples.
-/

namespace Canteen.Tests.ForeignSpinOff

open Canteen Canteen.ITA Canteen.ITA.ForeignSpinOff

-- A US parent listed on a US exchange spins off its subsidiary's common shares tax-free under the Code, reports to the
-- Minister within 90 days, and the Canadian shareholder elects.
def us : Distribution :=
  { allCommonShares := true, solelyOwnedCommon := true, sameCountry := true, unitedStates := true,
    neverCanadian := true, widelyHeld := true, traded := true, foreignTaxFree := true, infoAfter := some 90,
    elected := true }
example : us.eligible = true ∧ included us 5000_00 = 0 := by decide
-- Not traded but SEC-registered: still (c)(ii)(B).
example : { us with traded := false, secRegistered := true }.eligible = true := by decide
-- Taxable in the United States: not eligible, the $5,000 is income.
example : included { us with foreignTaxFree := false } 5000_00 = 5000_00 := by decide
-- The parent reported after seven months: not eligible.
example : { us with infoAfter := some 213 }.eligible = false := by decide
-- Shares and cash: not solely common shares.
example : { us with solelyOwnedCommon := false }.eligible = false := by decide

-- (2)(d): a UK spin-off, prescribed: eligible; the same UK spin-off not prescribed: (c) fails (not the US).
def uk : Distribution := { us with unitedStates := false, prescribed := true }
example : uk.eligible = true ∧ { uk with prescribed := false }.eligible = false := by decide

-- (3): an original share with a cost of $100; immediately after, the original is worth $120 and the spin-off $30:
-- $100 × 30 / 150 = $20 moves to the spin-off share.
example : allocate 100_00 120_00 30_00 = (80_00, 20_00) := by decide

-- (4): a dealer's inventory: $50,000 of purchases; the $3,000 spin-off share is not an acquisition.
example : inventoryAcquisitions 50000_00 us 3000_00 = 50000_00 := by decide

-- (5): the IRS later finds the spin-off taxable: the Minister may reassess at any time.
example : openReassessment us false = true ∧ openReassessment us true = false := by decide

example : (explain us 100_00 120_00 30_00).conclusion = true := by decide

end Canteen.Tests.ForeignSpinOff
