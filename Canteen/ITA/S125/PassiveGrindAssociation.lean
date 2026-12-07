import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 125(3.1) and (5.2): business limit assigned away, and corporations deemed associated for the passive
# income grind

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-125-3.1-5.2.txt`):

**125(3.1)** A corporation's business limit under 125(2), (3) or (4) is reduced by the portions it assigns to other
corporations under 125(3.2). **125(5.2)** For the 125(5.1)(b) passive income grind, a corporation is deemed associated
with another at a time if (a) it lent or transferred property to the other (directly, through a trust or by any other
means), (b) the other is then related to it but not associated with it, and (c) one of the reasons for the loan or
transfer may reasonably be considered to be to reduce E (the group's adjusted aggregate investment income) for it or a
corporation associated with it.

The purpose test is a judgment call; investment income is given.
-/

namespace Canteen.ITA.PassiveGrindAssociation

open Canteen

/-- (3.1): the business limit left after assignments. -/
def limitAfterAssignments (limit : Cents) (assigned : List Cents) : Cents := limit - assigned.sum

/-- A related corporation, and whether (5.2) deems it associated. -/
structure Related where
  /-- Its adjusted aggregate investment income for the preceding year. -/
  aaii : Cents
  /-- Associated in fact (256). -/
  associated : Bool := false
  /-- (a): the corporation lent or transferred property to it. -/
  loanOrTransfer : Bool := false
  /-- (c): one of the reasons was to reduce E. -/
  toReduceE : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (5.2): deemed associated (only for (5.1)(b)). -/
def Related.deemedAssociated (r : Related) : Bool := !r.associated && r.loanOrTransfer && r.toReduceE

def Related.countsInE (r : Related) : Bool := r.associated || r.deemedAssociated

/-- 125(5.1)(b) E: the corporation's own and its associated (and deemed associated) corporations' adjusted aggregate
investment income. -/
def e (own : Cents) (related : List Related) : Cents := own + ((related.filter (·.countsInE)).map (·.aaii)).sum

/-- The 125(5.1)(b) grind on a $500,000 limit: $5 for each $1 of E over $50,000. -/
def grind (eAmount : Cents) : Cents := min 50000000 (5 * (eAmount - 5000000))

theorem limit_le (l : Cents) (a : List Cents) : limitAfterAssignments l a ≤ l := Nat.sub_le _ _

theorem own_le (own : Cents) (rs : List Related) : own ≤ e own rs := Nat.le_add_right _ _

theorem no_purpose (r : Related) (h : r.toReduceE = false) : r.deemedAssociated = false := by
  simp [Related.deemedAssociated, h]

def explain (own : Cents) (rs : List Related) : Finding :=
  ⟨decide (0 < grind (e own rs)),
    [⟨s!"E, with deemed associated corporations: {formatCents (e own rs)}.", "ITA 125(5.1)(b), (5.2)"⟩,
     ⟨s!"The business limit is ground by {formatCents (grind (e own rs))}.", "ITA 125(5.1)(b)"⟩], []⟩

end Canteen.ITA.PassiveGrindAssociation
