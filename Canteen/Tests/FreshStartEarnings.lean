import Canteen.ITA.Reg5900.FreshStartEarnings

/-!
# Tests: a foreign affiliate's earnings when its business is deemed to start in Canada (Regulation 5907(2.9))

Constructed examples.
-/

namespace Canteen.Tests.FreshStartEarnings

open Canteen Canteen.ITA Canteen.ITA.FreshStartEarnings

-- A Bermuda affiliate's reinsurance business was active in 2025 and becomes an investment business in 2026, so 95(2)(k)
-- catches it and (k.1) gives it a fresh start in Canada from January 1, 2026.
def bermuda : AffiliateRegulatedBusiness.Business :=
  { insurance := true, status := .investment, priorStatus := some .active, wouldBeRegulated := true }
example : bermuda.k = true := by decide

-- It actually claimed $5,000,000 of reserves for 2025; (k.1) deems $3,000,000 claimed. A bond portfolio held as
-- inventory is worth $12,000,000 against a $10,000,000 cost (no capital gain); a capital property is worth $1,500,000
-- against $1,000,000 (a $500,000 capital gain); an office lease interest is worth $800,000 against $1,000,000.
def bonds : Property := ⟨1200000000, 1000000000, 0⟩
def capital : Property := ⟨150000000, 100000000, 50000000⟩
def lease : Property := ⟨80000000, 100000000, 0⟩
def op : Operator := .affiliate 300000000 500000000 [bonds, capital, lease]
-- Earnings get $2,000,000 of excess reserves and the $2,000,000 bond gain (the capital gain stays a capital gain).
example : bonds.toEarnings = 200000000 ∧ capital.toEarnings = 0 := by decide
example : op.earningsAddition = 400000000 := by decide
-- The loss gets the $200,000 shortfall on the lease.
example : op.lossAddition = 20000000 := by decide

def fresh : FreshStart := ⟨bermuda, op⟩
example : fresh.adjustment = 380000000 := by decide
-- 2025 earnings of $7,000,000 become $10,800,000.
def y2025 : AffiliateEarnings.Year := { amount := 700000000 }
example : fresh.precedingEarnings y2025 = 1080000000 := by decide
-- For 5907 the bonds are reacquired at $12,000,000.
example : bonds.reacquiredCost = 1200000000 := by decide

-- Through a partnership the amounts come from 5908(13).
example : ({ fresh with operator := .partnership 100000000 30000000 }).adjustment = 70000000 := by decide

-- The business was already an investment business in 2025: no fresh start and no adjustment.
def already : FreshStart := ⟨{ bermuda with priorStatus := some .investment }, op⟩
example : already.applies = false ∧ already.precedingEarnings y2025 = 700000000 := by decide

#guard (explain fresh).conclusion
