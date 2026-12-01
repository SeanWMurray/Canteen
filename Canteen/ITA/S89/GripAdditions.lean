import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 89(4) to (6): additions to the general rate income pool on becoming a CCPC, amalgamation and winding-up

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-89-4-6.txt`):

**89(4)** A corporation that becomes a CCPC (from a resident non-CCPC) may add to its general rate income pool A + B + C −
D − E − F − G − H at the end of its preceding year: its property's cost amounts and its money, the 111(1) losses it
could have deducted with unlimited income but did not, less its debts, paid-up capital, reserves, capital dividend
account and low rate income pool. **89(5)** A CCPC formed on an amalgamation adds, for each predecessor that was a CCPC,
its pool less its eligible dividends of its last year beyond its excessive designations (positive or negative), and for
each that was not, the (4) amount. **89(6)** A CCPC parent on an 88(1) winding-up adds the same for the subsidiary, at
the end of the year after the one in which it receives the assets.

The amounts are given; a formula that would be negative is nil (257), except the CCPC predecessor's pool, which may be
negative.
-/

namespace Canteen.ITA.GripAdditions

/-- The (4) formula's inputs for a non-CCPC (or a predecessor or subsidiary that was one). -/
structure NetWorth where
  costAmounts : Cents
  money : Cents := 0
  /-- C: 111(1) losses deductible with unlimited income, less those deducted. -/
  unusedLosses : Cents := 0
  debts : Cents := 0
  paidUpCapital : Cents := 0
  reserves : Cents := 0
  capitalDividendAccount : Cents := 0
  lowRateIncomePool : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- A + B + C − D − E − F − G − H, nil if negative. -/
def NetWorth.addition (n : NetWorth) : Cents :=
  (n.costAmounts + n.money + n.unusedLosses) - (n.debts + n.paidUpCapital + n.reserves + n.capitalDividendAccount + n.lowRateIncomePool)

/-- A predecessor (or subsidiary). -/
inductive Predecessor where
  /-- A CCPC: its pool (positive or negative) less last year's eligible dividends beyond its excessive designations. -/
  | ccpc (pool : Int) (eligiblePaid excessive : Cents)
  /-- Not a CCPC: the (4) amount. -/
  | other (n : NetWorth)
  deriving Repr, DecidableEq, Inhabited

def Predecessor.addition : Predecessor → Int
  | .ccpc pool paid excessive => pool - (paid - excessive : Nat)
  | .other n => n.addition

/-- 89(5), (6): the total added to the new corporation's (or parent's) pool. -/
def total (ps : List Predecessor) : Int := (ps.map Predecessor.addition).sum

def explain (ps : List Predecessor) : Finding :=
  ⟨total ps > 0, [⟨s!"Added to the general rate income pool: {total ps} cents.", "ITA 89(5), (6)"⟩], []⟩

/-! ## Truths -/

/-- A non-CCPC's addition is never negative, and never more than its assets and unused losses. -/
theorem other_le (n : NetWorth) : (Predecessor.other n).addition ≤ (n.costAmounts + n.money + n.unusedLosses : Nat) := by
  simp only [Predecessor.addition, NetWorth.addition]; exact Int.ofNat_le.mpr (Nat.sub_le _ _)

/-- A CCPC predecessor that paid no eligible dividends brings its pool as it was. -/
theorem ccpc_whole (pool : Int) (e : Cents) : (Predecessor.ccpc pool 0 e).addition = pool := by
  simp [Predecessor.addition]

end Canteen.ITA.GripAdditions
