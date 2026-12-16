import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Specified persons or partnerships, specified purchasers, antecedent, specified predecessor and designated acquired
# corporations, and exempt trusts: 95(1), (2.6)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-95-1-specified-persons-purchasers.txt`):

**95(1) "antecedent corporation"** of a corporation is (a) a predecessor in an amalgamation to which 87(11) applied that
formed it, (b) a predecessor of a first amalco whose minority shares were cashed out in the series before the first
amalco was so amalgamated into it, (c) a corporation wound up into it under 88(1), or (d) an antecedent corporation of
one of those. **"specified predecessor corporation"** is (a) an antecedent corporation, (b) an 87(1) predecessor in an
amalgamation that formed it, or (c) a specified predecessor of one. **"designated acquired corporation"** of a taxpayer
is an antecedent corporation whose control (or that of a corporation it is an antecedent of) the taxpayer or another
of its antecedents acquired, where immediately before (or the series) the acquirer (or a resident parent of which it is
a wholly-owned subsidiary) dealt at arm's length with it (other than because of a 251(5)(b) right).

**"specified person or partnership"** in respect of a taxpayer is the taxpayer, or a person (other than a designated
acquired corporation of the taxpayer) or partnership that is (a) a person (not a partnership) resident in Canada not
dealing at arm's length with the taxpayer, (b) a specified predecessor of the taxpayer or of a specified person or
partnership, (c) a foreign affiliate of the taxpayer, of an (a) or (b) person or of a (d) partnership, or (d) a
partnership with a specified person or partnership as a member. **95(2.6)** For (a) to (d), a person or partnership not
dealing at arm's length with another at a time is deemed to have dealt with it, and with each of its specified
predecessors, not at arm's length since each came into existence.

**"specified purchaser"** in respect of a resident taxpayer is (a) the taxpayer, (b) a resident entity not dealing at
arm's length with it, (c) a foreign affiliate of an (a), (b) or (d) to (f) entity, (d) a trust (not an exempt trust) in
which an (a) to (c), (e) or (f) entity is beneficially interested, (e) a partnership of which an (a) to (d) or (f)
entity is a member, or (f) an entity not dealing at arm's length with an (a) to (e) entity. **"exempt trust"** is a
trust each of whose beneficiaries' interests is always a specified fixed interest where (a) it is an eligible trust, (b)
at least 150 beneficiaries each hold a specified fixed interest worth at least $500, and (c) specified purchasers hold
no more than 10% of the value of all interests.

The entities, who deals with whom not at arm's length, which corporations are foreign affiliates of which, partnership
memberships, trust beneficiaries, amalgamations and wind-ups, and acquisitions of control are given; the definitions'
recursions are taken to a fixed point. A trust's exempt status for specified purchaser (d) is given; `exemptTrust`
applies the definition to a trust. 95(2.6) is applied by `deemedSince`, the earliest date the relationship is deemed
to have existed.
-/

namespace Canteen.ITA.SpecifiedPersons

open Canteen

inductive Kind where
  | individual
  | corporation
  | partnership
  | trust
  deriving Repr, DecidableEq, Inhabited

structure Entity where
  id : Nat
  kind : Kind
  resident : Bool := true
  /-- When it came into existence (95(2.6)). -/
  formed : Date := ⟨2000, 1, 1⟩
  /-- For a trust: whether it is an exempt trust (specified purchaser (d)). -/
  exemptTrust : Bool := false
  deriving Repr, DecidableEq, Inhabited

inductive LinkKind where
  /-- Antecedent (a): an amalgamation to which 87(11) applied. -/
  | verticalAmalgamation
  /-- Antecedent (b): a predecessor of a first amalco whose cashed-out minority made way for the 87(11) amalgamation. -/
  | cashOutAmalgamation
  /-- Antecedent (c): a winding-up to which 88(1) applied. -/
  | windingUp
  /-- Specified predecessor (b): any other amalgamation. -/
  | amalgamation
  deriving Repr, DecidableEq, Inhabited

structure Link where
  predecessor : Nat
  successor : Nat
  kind : LinkKind
  deriving Repr, DecidableEq, Inhabited

/-- An acquisition of control, with whether the acquirer (or its resident parent) dealt at arm's length with the target
immediately before (other than because of a 251(5)(b) right). -/
structure Acquisition where
  acquirer : Nat
  target : Nat
  armsLength : Bool
  deriving Repr, DecidableEq, Inhabited

structure World where
  entities : List Entity
  nonArmsLength : List (Nat × Nat) := []
  /-- (affiliate, the entity it is a foreign affiliate of). -/
  affiliateOf : List (Nat × Nat) := []
  /-- (member, partnership). -/
  memberOf : List (Nat × Nat) := []
  /-- (beneficiary, trust). -/
  beneficiaryOf : List (Nat × Nat) := []
  links : List Link := []
  acquisitions : List Acquisition := []
  deriving Repr, DecidableEq, Inhabited

def World.ids (w : World) : List Nat := w.entities.map (·.id)
def World.kindOf (w : World) (x : Nat) : Option Kind := (w.entities.find? (·.id == x)).map (·.kind)
def World.isPartnership (w : World) (x : Nat) : Bool := w.kindOf x == some .partnership
def World.resident (w : World) (x : Nat) : Bool := (w.entities.find? (·.id == x)).any (·.resident)
def World.nal (w : World) (x y : Nat) : Bool := w.nonArmsLength.any (fun p => p == (x, y) || p == (y, x))

/-- Everything reachable backwards along the edges from the start, in at most `n` steps. -/
def closure (edges : List (Nat × Nat)) (start : List Nat) : Nat → List Nat
  | 0 => start
  | n + 1 =>
    let s := closure edges start n
    s ++ ((edges.filter (fun e => s.contains e.2 && !s.contains e.1)).map (·.1)).eraseDups

def World.edges (w : World) (antecedentOnly : Bool) : List (Nat × Nat) :=
  (w.links.filter (fun l => !antecedentOnly || l.kind != .amalgamation)).map (fun l => (l.predecessor, l.successor))

def World.predecessors (w : World) (antecedentOnly : Bool) (c : Nat) : List Nat :=
  let e := w.edges antecedentOnly
  closure e ((e.filter (·.2 == c)).map (·.1)) e.length

def World.antecedents (w : World) (c : Nat) : List Nat := w.predecessors true c
def World.specifiedPredecessors (w : World) (c : Nat) : List Nat := w.predecessors false c

def World.designatedAcquired (w : World) (t : Nat) : List Nat :=
  let ant := w.antecedents t
  ant.filter (fun a => w.acquisitions.any (fun q => q.armsLength && (q.acquirer == t || ant.contains q.acquirer) &&
    (q.target == a || (w.antecedents q.target).contains a)))

/-! ## Specified person or partnership -/

/-- The entities qualifying by the taxpayer itself or (a), (b), (c), (d). -/
structure Spp where
  a : List Nat := []
  b : List Nat := []
  c : List Nat := []
  d : List Nat := []
  deriving Repr, DecidableEq, Inhabited

def Spp.all (s : Spp) (t : Nat) : List Nat := t :: (s.a ++ s.b ++ s.c ++ s.d)

def World.sppRound (w : World) (t : Nat) (s : Spp) : Spp :=
  let dac := w.designatedAcquired t
  let ok := fun x => x == t || !dac.contains x
  let all := s.all t
  { a := w.ids.filter (fun x => x != t && ok x && !w.isPartnership x && w.resident x && w.nal x t)
    b := w.ids.filter (fun x => ok x && all.any (fun y => (w.specifiedPredecessors y).contains x))
    c := w.ids.filter (fun x => ok x && w.affiliateOf.any (fun p => p.1 == x &&
      (p.2 == t || s.a.contains p.2 || s.b.contains p.2 || s.d.contains p.2)))
    d := w.ids.filter (fun x => w.isPartnership x && w.memberOf.any (fun p => p.2 == x && all.contains p.1)) }

def World.sppIter (w : World) (t : Nat) : Nat → Spp
  | 0 => {}
  | n + 1 => w.sppRound t (w.sppIter t n)

def World.specifiedPersons (w : World) (t : Nat) : List Nat :=
  ((w.sppIter t (2 * w.ids.length + 2)).all t).eraseDups

def World.isSpecifiedPerson (w : World) (t x : Nat) : Bool := (w.specifiedPersons t).contains x

/-- 95(2.6): a person not dealing at arm's length with the particular person is deemed not to have since the particular
person, or the earliest of its specified predecessors, came into existence. -/
def World.deemedSince (w : World) (particular : Nat) : Option Date :=
  let dates := (particular :: w.specifiedPredecessors particular).filterMap
    (fun x => (w.entities.find? (·.id == x)).map (·.formed))
  dates.foldl (fun acc d => match acc with
    | some a => if d.toDays < a.toDays then some d else some a
    | none => some d) none

/-! ## Specified purchaser -/

structure Sp where
  b : List Nat := []
  c : List Nat := []
  d : List Nat := []
  e : List Nat := []
  f : List Nat := []
  deriving Repr, DecidableEq, Inhabited

def World.spRound (w : World) (t : Nat) (s : Sp) : Sp :=
  let without := fun (xs : List Nat) => t :: xs
  let notC := without (s.b ++ s.d ++ s.e ++ s.f)
  let notD := without (s.b ++ s.c ++ s.e ++ s.f)
  let notE := without (s.b ++ s.c ++ s.d ++ s.f)
  let notF := without (s.b ++ s.c ++ s.d ++ s.e)
  { b := w.ids.filter (fun x => x != t && w.resident x && w.nal x t)
    c := w.ids.filter (fun x => w.affiliateOf.any (fun p => p.1 == x && notC.contains p.2))
    d := w.ids.filter (fun x => w.kindOf x == some .trust &&
      !(w.entities.find? (·.id == x)).any (·.exemptTrust) &&
      w.beneficiaryOf.any (fun p => p.2 == x && notD.contains p.1))
    e := w.ids.filter (fun x => w.isPartnership x && w.memberOf.any (fun p => p.2 == x && notE.contains p.1))
    f := w.ids.filter (fun x => notF.any (fun y => y != x && w.nal x y)) }

def World.spIter (w : World) (t : Nat) : Nat → Sp
  | 0 => {}
  | n + 1 => w.spRound t (w.spIter t n)

def World.specifiedPurchasers (w : World) (t : Nat) : List Nat :=
  let s := w.spIter t (2 * w.ids.length + 2)
  (t :: (s.b ++ s.c ++ s.d ++ s.e ++ s.f)).eraseDups

/-! ## Exempt trust -/

structure Trust where
  /-- An eligible trust, every interest always a specified fixed interest. -/
  eligible : Bool
  allSpecifiedFixed : Bool
  /-- The interests held by listed entities, with their values. -/
  interests : List (Nat × Cents)
  /-- Other beneficiaries, none a specified purchaser: how many hold specified fixed interests worth $500 or more, and
  the value of all their interests. -/
  othersOver500 : Nat := 0
  othersValue : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def exemptTrust (w : World) (t : Nat) (tr : Trust) : Bool :=
  let sp := w.specifiedPurchasers t
  let count := tr.othersOver500 + (tr.interests.filter (·.2 ≥ 500_00)).length
  let total := tr.othersValue + (tr.interests.map (·.2)).sum
  let held := ((tr.interests.filter (fun i => sp.contains i.1)).map (·.2)).sum
  tr.eligible && tr.allSpecifiedFixed && decide (150 ≤ count) && decide (held * 10 ≤ total)

/-! ## Truths -/

theorem taxpayer_specified (w : World) (t : Nat) : w.isSpecifiedPerson t t = true := by
  simp [World.isSpecifiedPerson, World.specifiedPersons, Spp.all, List.mem_eraseDups]

theorem taxpayer_purchaser (w : World) (t : Nat) : (w.specifiedPurchasers t).contains t = true := by
  simp [World.specifiedPurchasers, List.mem_eraseDups]

theorem no_links_no_predecessors (w : World) (c : Nat) (h : w.links = []) : w.specifiedPredecessors c = [] := by
  simp [World.specifiedPredecessors, World.predecessors, World.edges, h, closure]

def explain (w : World) (t x : Nat) : Finding :=
  let y := w.isSpecifiedPerson t x
  ⟨y, [⟨s!"Entity {x} is {if y then "" else "not "}a specified person or partnership in respect of entity {t}.",
    "ITA 95(1) specified person or partnership"⟩], []⟩

end Canteen.ITA.SpecifiedPersons
