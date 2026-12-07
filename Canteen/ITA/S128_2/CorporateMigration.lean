import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S219.CorporateEmigration

/-!
# Corporate migration on amalgamation, and the emigration tax's paid-up capital restoration for foreign affiliate
# dumping: 128.2, 219.1(3) to (5)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-128.2-219.1-3-5.txt`):

**128.2(1)** When predecessors amalgamate or merge (or reorganize under an arrangement) into a corporation resident in
Canada, a non-resident predecessor becomes resident immediately before; **(2)** into a non-resident one, a resident
predecessor ceases to be resident immediately before (so 128.1 and 219.1 apply to it). **(3)** Not where one corporation
merely buys another's property or receives it on a winding-up.

**219.1(3), (4)** On a corporation's emigration (other than one to which 219.1(2) applies), if its paid-up capital was
ground under 212.3(2)(b) or (7) for a CRIC's investment in a subject corporation (and 212.3(9) never reinstated any of
it), the paid-up capital counted in B of 219.1(1) is increased by the lesser of (a) those reductions and (b) the value
of the subject corporation shares, substituted foreign affiliate shares (to that extent) and non-pertinent-loan debts
of subject corporations it holds. **(5)** The 212.3 definitions apply.

Values and reductions are given.
-/

namespace Canteen.ITA.CorporateMigration

open Canteen

/-! ## Amalgamations, 128.2 -/

inductive Reorg where
  | amalgamation | merger | arrangement
  /-- (3): a purchase of property, or a distribution on winding-up. -/
  | purchase | windingUp
  deriving Repr, DecidableEq, Inhabited

def Reorg.covered : Reorg → Bool
  | .purchase | .windingUp => false
  | _ => true

inductive Change where
  | becomesResident | ceasesToBeResident | none
  deriving Repr, DecidableEq, Inhabited

/-- (1), (2): the predecessor's change of residence immediately before the amalgamation. -/
def change (r : Reorg) (predecessorResident successorResident : Bool) : Change :=
  if !r.covered then .none
  else if !predecessorResident && successorResident then .becomesResident
  else if predecessorResident && !successorResident then .ceasesToBeResident
  else .none

/-! ## The paid-up capital restoration, 219.1(3) to (5) -/

structure Restoration where
  /-- (3)(b): the 212.3(2)(b) or (7) reductions for a CRIC's investment in subject corporations. -/
  reductions : Cents
  /-- (3)(c): 212.3(9) has reinstated some reduction; (d) 219.1(2) applies. -/
  reinstated : Bool := false
  dumpingNil : Bool := false
  /-- (4)(b): subject corporation shares, the related part of substituted affiliate shares, and non-pertinent-loan
  debts of subject corporations held immediately before. -/
  subjectShares : Cents := 0
  substitutedPart : Cents := 0
  subjectDebts : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Restoration.applies (r : Restoration) : Bool := !r.reinstated && !r.dumpingNil

/-- (4): the increase: the lesser of the reductions and the subject corporation holdings. -/
def Restoration.increase (r : Restoration) : Cents :=
  if r.applies then min r.reductions (r.subjectShares + r.substitutedPart + r.subjectDebts) else 0

/-- The emigration tax with the paid-up capital increased. -/
def taxWithRestoration (f : CorporateEmigration.Facts) (r : Restoration) : Cents :=
  ({ f with paidUpCapital := f.paidUpCapital + r.increase } : CorporateEmigration.Facts).tax

theorem purchase_no_change (p s : Bool) : change .purchase p s = .none := by simp [change, Reorg.covered]

theorem increase_le (r : Restoration) : r.increase ≤ r.reductions := by
  unfold Restoration.increase; split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

def explain (r : Restoration) : Finding :=
  ⟨decide (0 < r.increase),
    [⟨s!"The paid-up capital for the emigration tax is increased by {formatCents r.increase}.", "ITA 219.1(4)"⟩], []⟩

end Canteen.ITA.CorporateMigration
