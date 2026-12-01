import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# "Qualified small business corporation share" (110.6(1)) and "small business corporation" (248(1))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-110.6-1-qsbc-248-sbc.txt`):

**248(1) "small business corporation"** a CCPC all or substantially all of the value of whose assets is attributable to
(a) assets used principally in an active business carried on primarily in Canada by it or a related corporation, (b)
shares or debt of connected small business corporations, or both.

**110.6(1) "qualified small business corporation share"** of an individual at the determination time: a share that (a)
is then a share of a small business corporation owned by the individual, the spouse or a related partnership; (b) was
owned by no one but the individual or related persons throughout the 24 months before; and (c) throughout that part of
the 24 months while so owned, was a share of a CCPC more than 50% of the value of whose assets was attributable to (i)
active business assets (as above), (ii) shares or debt of connected corporations that (A) were owned only by the
corporation or related persons for the 24 months before it acquired them, and (B) while so owned were of CCPCs more than
50% of whose assets were (iii) assets in (i) or (ii); except that (d) where, for any period, all or substantially all of
a corporation's (the corporation's, or a connected corporation's) assets are not (i) assets or (B) shares and debt, the
"more than 50%" in (B) reads "all or substantially all" for each corporation connected with it; and (e), (f) a share
substituted for another in the 24 months qualifies only if the other met the tests.

The corporations are given as a list (the share's corporation first), each with its active business assets, other
assets, and holdings of shares or debt of connected corporations in the list (with whether (A) is met); the tests are
applied to snapshots over the 24 months ("throughout" means at each snapshot given). "All or substantially all" is read
as 90% or more. Whether assets are used principally in an active business carried on primarily in Canada, and the
ownership tests (a), (b), (e) and (f), are facts.
-/

namespace Canteen.ITA.QualifiedShares

/-- A holding of shares or debt of another corporation in the list. -/
structure Holding where
  /-- Its position in the list. -/
  corp : Nat
  value : Cents
  /-- (ii)(A): owned only by the corporation or related persons for the 24 months before the corporation acquired it. -/
  heldRelated : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- A corporation, at one time. -/
structure Corp where
  name : String
  ccpc : Bool := true
  /-- (i): assets used principally in an active business carried on primarily in Canada (by it or a related corporation). -/
  active : Cents
  /-- Other assets (investments, cash beyond working capital, and so on). -/
  other : Cents := 0
  holdings : List Holding := []
  deriving Repr, DecidableEq, Inhabited

def Corp.total (c : Corp) : Cents := c.active + c.other + (c.holdings.map (·.value)).sum

/-- 248(1) "small business corporation": 90% in active assets or connected small business corporations' shares. -/
def sbc (cs : List Corp) : Nat → Nat → Bool
  | 0, _ => false
  | fuel + 1, i =>
    match cs[i]? with
    | none => false
    | some c =>
      let good := c.active + ((c.holdings.filter fun h => sbc cs fuel h.corp).map (·.value)).sum
      c.ccpc && decide (9 * c.total ≤ 10 * good)

mutual
/-- The value of a corporation's assets that counts, its holdings counted if they meet (B) at `childPct`. -/
def qualifying (cs : List Corp) : Nat → Nat → Nat → Cents
  | 0, _, _ => 0
  | fuel + 1, i, childPct =>
    match cs[i]? with
    | none => 0
    | some c => c.active + ((c.holdings.filter fun h => h.heldRelated && meets cs fuel h.corp childPct).map (·.value)).sum

/-- (B), with (d): the corporation is a CCPC with more than 50% (or, at 90, 90% or more) of its value qualifying; its own
connected corporations must meet 90% if it is not itself at 90% on the ordinary reading. -/
def meets (cs : List Corp) : Nat → Nat → Nat → Bool
  | 0, _, _ => false
  | fuel + 1, i, pct =>
    match cs[i]? with
    | none => false
    | some c =>
      let strong := decide (9 * c.total ≤ 10 * qualifying cs fuel i 50)
      let q := qualifying cs fuel i (if strong then 50 else 90)
      c.ccpc && (if pct = 50 then decide (c.total < 2 * q) else decide (9 * c.total ≤ 10 * q))
end

/-- (c): at one time, the share's corporation (the first in the list) passes the 50% test, with (d). -/
def assetTest (cs : List Corp) : Bool := meets cs (2 * cs.length + 2) 0 50

/-- The ownership facts. -/
structure Ownership where
  /-- (a): owned at the determination time by the individual, the spouse or a related partnership. -/
  ownedByFamily : Bool := true
  /-- (b): owned by no one but the individual or related persons throughout the 24 months. -/
  relatedThroughout : Bool := true
  /-- (e), (f): any share substituted for it in the 24 months met the tests. -/
  substitutionOk : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- 110.6(1): a qualified small business corporation share, given the corporations at the determination time and at the
snapshots over the 24 months. -/
def qualifies (o : Ownership) (now : List Corp) (snapshots : List (List Corp)) : Bool :=
  o.ownedByFamily && o.relatedThroughout && o.substitutionOk && sbc now (now.length + 1) 0 && snapshots.all assetTest

def explain (o : Ownership) (now : List Corp) (snapshots : List (List Corp)) : Finding :=
  ⟨qualifies o now snapshots, [
    ⟨if sbc now (now.length + 1) 0 then "A small business corporation now (all or substantially all of its value in active business assets or connected small business corporations)."
      else "Not a small business corporation now.", "ITA 248(1) \"small business corporation\"; 110.6(1) (a)"⟩,
    ⟨if snapshots.all assetTest then "More than 50% of its value in qualifying assets throughout the 24 months, connected corporations tested as (B) and (d) require."
      else "At some time in the 24 months, not more than 50% of its value in qualifying assets.", "ITA 110.6(1) (c), (d)"⟩], []⟩

/-! ## Truths -/

/-- A share that is not of a small business corporation now never qualifies. -/
theorem needs_sbc (o : Ownership) (now : List Corp) (s : List (List Corp)) (h : sbc now (now.length + 1) 0 = false) :
    qualifies o now s = false := by
  simp [qualifies, h]

/-- A share held by a stranger within the 24 months never qualifies. -/
theorem needs_related (o : Ownership) (now : List Corp) (s : List (List Corp)) (h : o.relatedThroughout = false) :
    qualifies o now s = false := by
  simp [qualifies, h]

end Canteen.ITA.QualifiedShares
