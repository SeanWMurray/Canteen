import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Canadian, taxable Canadian, private and public corporations: 89(1) and Regulations 4800 and 4803

*Income Tax Act* and *Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in
`statute/ITA-89-1-corporations-ITR-4800-4803.txt`):

**89(1) "Canadian corporation"** at any time: a corporation resident in Canada then that was (a) incorporated in Canada,
or (b) resident in Canada throughout since June 18, 1971; one formed by amalgamation, merger or arrangement of two or
more corporations (other than by a purchase of property or a winding-up) is Canadian under (a) only if (c) the
reorganization was under the laws of Canada or a province and (d) each of those corporations was Canadian immediately
before. **"taxable Canadian corporation"**: a Canadian corporation not exempt from Part I tax by a statutory provision.
**"private corporation"** at a time: a corporation resident in Canada, not a public corporation, and not controlled by
public corporations (other than prescribed venture capital corporations), prescribed federal Crown corporations or a
combination of them; one private since the start of its 1972 year last became private at the end of its 1971 year, and
one incorporated after 1971 and private since incorporation last became private immediately before incorporation.
**"public corporation"** at a time: a corporation resident in Canada then that (a) has a class of shares listed on a
designated stock exchange in Canada; (b) (other than a prescribed labour-sponsored venture capital corporation) elected
before that time, or was designated by the Minister before the day 30 days before that day, to be public, complying
with the prescribed conditions when it did, unless it since ceased to be public under (c); or (c) (with the same
exception) was public at an earlier time after June 18, 1971, unless after it last became public it elected, or was so
designated, not to be public, complying with the prescribed conditions. One that becomes public by the filing-due date
for its first year may elect to be public from the beginning of that year.

**Regulation 4800(1)** To elect in: a class designated by the corporation (or the Minister) is qualified for
distribution to the public; at least 150 (equity shares) or 300 (other shares) persons other than insiders each hold at
least one block of the class and shares of the class worth at least $500; and insiders hold at most 80% of the class.
**(2)** To elect out: insiders hold more than 90% of each class listed in Canada since the corporation last became
public, and of the class by which it last became public; fewer than 50 (equity) or 100 (other) non-insiders each hold
a block and $500 of that class; and no class is qualified for distribution and meets (1)(b) and (c). **(3)** On an
amalgamation, a new class into which such a class of a public predecessor is converted is treated as the class by
which the new corporation last became public. **(4)** The election is filed with the prescribed form, a certified copy
of the directors' resolution (or of the authorization by those entitled to administer the corporation, if the directors
are not), and a director's statutory declaration that the conditions are met.

**Regulation 4803(1)** A block of shares is 100 shares if one share is worth less than $25, 25 shares if less than
$100, and 10 shares otherwise. **(2)** A class is qualified for distribution to the public only if (a) a prospectus or
similar document was filed (and accepted if required) with a Canadian public authority and shares were lawfully
distributed under it; (b) shares of it were issued after 1971, while the corporation was public, in exchange for shares
of a qualified class; or (c) shares of it were outstanding on January 1, 1972 and the class then met 4800(1)(b) and (c).
**(3)** A group of persons that together hold a block and $500 of shares of the class counts as one person, but
**(4)** no person is in more than one group, no one who individually holds a block and $500 is in a group, and the
groups are formed to give the greatest possible number of groups.

Amounts are in cents; days are numbered.
-/

namespace Canteen.ITA.CorporationClasses

open Canteen

/-! ## Canadian and taxable Canadian corporations -/

/-- An amalgamation, merger or arrangement of two or more corporations that formed the corporation (not a purchase of
property or a winding-up). -/
structure Reorganization where
  underCanadianLaw : Bool
  /-- Whether each predecessor was a Canadian corporation immediately before. -/
  predecessorsCanadian : List Bool
  deriving Repr, Inhabited

structure Corporation where
  residentInCanada : Bool := true
  incorporatedInCanada : Bool := true
  /-- (b): resident in Canada throughout since June 18, 1971. -/
  residentSince1971 : Bool := false
  formedBy : Option Reorganization := none
  /-- Exempt from Part I tax by a statutory provision (149(1), for example). -/
  exempt : Bool := false
  deriving Repr, Inhabited

/-- (a), read with (c) and (d) for a corporation formed by reorganization. -/
def Corporation.incorporatedTest (c : Corporation) : Bool :=
  match c.formedBy with
  | none => c.incorporatedInCanada
  | some r => c.incorporatedInCanada && r.underCanadianLaw && r.predecessorsCanadian.all id

def Corporation.canadian (c : Corporation) : Bool :=
  c.residentInCanada && (c.incorporatedTest || c.residentSince1971)

def Corporation.taxableCanadian (c : Corporation) : Bool := c.canadian && !c.exempt

/-! ## Public corporations: the history of listings, elections and designations -/

inductive Kind where
  | listed
  | delisted
  | electPublic
  | designatedPublic
  | electNotPublic
  | designatedNotPublic
  deriving Repr, DecidableEq, Inhabited

/-- An event after June 18, 1971; `complies`: for an election or designation, the prescribed conditions (4800(1) to be
public, 4800(2) not to be) were met when it was made, and, for an election, it was filed as 4800(4) requires. -/
structure Event where
  day : Nat
  kind : Kind
  complies : Bool := true
  deriving Repr, Inhabited

/-- Whether an event has taken effect by the particular day: an election or listing before it, a designation before the
day 30 days before it. -/
def Event.effective (e : Event) (day : Nat) : Bool :=
  match e.kind with
  | .designatedPublic | .designatedNotPublic => decide (e.day + 30 < day)
  | _ => decide (e.day < day)

/-- The first-year election: it became public on `becameDay`, on or before the filing-due date of its first year. -/
structure FirstYear where
  yearStart : Nat
  becameDay : Nat
  filingDue : Nat
  elected : Bool
  deriving Repr, Inhabited

structure History where
  resident : Bool := true
  /-- A prescribed labour-sponsored venture capital corporation, outside (b) and (c). -/
  labourSponsored : Bool := false
  /-- The events, in order of time. -/
  events : List Event
  firstYear : Option FirstYear := none
  deriving Repr, Inhabited

/-- Whether a class is listed at the day: the latest listing or delisting on or before it. -/
def History.listedAt (h : History) (day : Nat) : Bool :=
  h.events.foldl (fun l e => if e.day ≤ day then
    match e.kind with
    | .listed => true
    | .delisted => false
    | _ => l
  else l) false

/-- (b) and (c): whether, at the start of the day, the corporation last became public (by a listing, or by an
effective complying election or designation) and has not since elected or been designated out. -/
def History.carried (h : History) (day : Nat) : Bool :=
  h.events.foldl (fun p e => if !e.effective day then p else
    match e.kind with
    | .listed => true
    | .delisted => p
    | .electPublic | .designatedPublic => p || e.complies
    | .electNotPublic | .designatedNotPublic => p && !e.complies) false

def History.firstYearDeemed (h : History) (day : Nat) : Bool :=
  match h.firstYear with
  | none => false
  | some f =>
    f.elected && decide (f.becameDay ≤ f.filingDue) && decide (f.yearStart ≤ day) && decide (day < f.becameDay)

/-- 89(1) "public corporation" at the day. -/
def History.isPublic (h : History) (day : Nat) : Bool :=
  h.resident && (h.listedAt day || (!h.labourSponsored && h.carried day) || h.firstYearDeemed day)

/-! ## Private corporations -/

inductive Controller where
  /-- A public corporation other than a prescribed venture capital corporation. -/
  | publicCorporation
  | prescribedVentureCapital
  | prescribedFederalCrown
  | other
  deriving Repr, DecidableEq, Inhabited

def Controller.counts : Controller → Bool
  | .publicCorporation | .prescribedFederalCrown => true
  | _ => false

structure PrivateFacts where
  resident : Bool := true
  isPublic : Bool := false
  /-- Each person or group of persons that controls the corporation, by the kinds of its members. -/
  controllingGroups : List (List Controller) := []
  deriving Repr, Inhabited

/-- Controlled by public corporations (other than prescribed venture capital corporations), prescribed federal Crown
corporations, or a combination of them. -/
def PrivateFacts.publiclyControlled (f : PrivateFacts) : Bool :=
  f.controllingGroups.any fun g => !g.isEmpty && g.all Controller.counts

def PrivateFacts.isPrivate (f : PrivateFacts) : Bool := f.resident && !f.isPublic && !f.publiclyControlled

inductive LastBecame where
  | end1971Year
  | beforeIncorporation
  | at (day : Nat)
  deriving Repr, DecidableEq, Inhabited

/-- When a corporation last became private: the deeming rules (a) and (b), otherwise the day it last did. -/
def lastBecamePrivate (privateSince1972YearStart incorporatedAfter1971 privateSinceIncorporation : Bool)
    (day : Nat) : LastBecame :=
  if privateSince1972YearStart then .end1971Year
  else if incorporatedAfter1971 && privateSinceIncorporation then .beforeIncorporation
  else .at day

/-! ## Regulation 4803: blocks, groups and distribution to the public -/

/-- 4803(1) "block of shares". -/
def blockSize (fmvPerShare : Cents) : Nat :=
  if fmvPerShare < 25_00 then 100 else if fmvPerShare < 100_00 then 25 else 10

/-- Holding at least one block and shares worth at least $500. -/
def meets (fmvPerShare : Cents) (shares : Nat) : Bool :=
  decide (blockSize fmvPerShare ≤ shares) && decide (500_00 ≤ shares * fmvPerShare)

/-- A holder of shares of the class; `number` identical holders may be given as one entry. -/
structure Holder where
  name : String
  shares : Nat
  insider : Bool := false
  number : Nat := 1
  deriving Repr, Inhabited

structure Distribution where
  /-- (a): a prospectus or similar document filed (and accepted if required) with a public authority in Canada, and a
  lawful distribution to the public under it. -/
  prospectus : Bool := false
  lawfullyDistributed : Bool := false
  /-- (b): shares issued after 1971, while public, in exchange for shares of a qualified class. -/
  exchangedForQualified : Bool := false
  /-- (c): outstanding on January 1, 1972, and the class then met 4800(1)(b) and (c). -/
  outstanding1972Complying : Bool := false
  deriving Repr, Inhabited

/-- 4803(2). -/
def Distribution.qualified (d : Distribution) : Bool :=
  (d.prospectus && d.lawfullyDistributed) || d.exchangedForQualified || d.outstanding1972Complying

structure ShareClass where
  equity : Bool
  fmvPerShare : Cents
  issued : Nat
  holders : List Holder
  distribution : Distribution := {}
  /-- 4800(2)(a)(i): listed on a designated stock exchange in Canada since the corporation last became public. -/
  listedSinceLastPublic : Bool := false
  /-- 4800(2)(a)(ii): the class by which it last became public, or (4800(3)) one converted from such a class, or from a
  listed class, of a public predecessor on an amalgamation. -/
  electionClass : Bool := false
  convertedOnAmalgamation : Bool := false
  /-- The 4803(3) groups, by holder names, that the corporation puts forward. -/
  groups : List (List String) := []
  deriving Repr, Inhabited

def ShareClass.meets (c : ShareClass) (shares : Nat) : Bool := CorporationClasses.meets c.fmvPerShare shares

def ShareClass.insiderShares (c : ShareClass) : Nat :=
  ((c.holders.filter (·.insider)).map fun h => h.shares * h.number).sum

/-- Non-insiders who do not individually hold a block and $500: those who may be grouped. -/
def ShareClass.small (c : ShareClass) : List Holder := c.holders.filter fun h => !h.insider && !c.meets h.shares

def ShareClass.sharesOf (c : ShareClass) (names : List String) : Nat :=
  (names.map fun n => ((c.small.filter (·.name == n)).map (·.shares)).sum).sum

/-- 4803(3) and (4)(a), (b): each group is made of small holders (each named singly), no one is in two groups, and each
group holds a block and $500. -/
def ShareClass.groupsValid (c : ShareClass) : Bool :=
  let names := c.groups.flatten
  names.all (fun n => c.small.any fun h => h.name == n && h.number == 1) && decide names.Nodup &&
    c.groups.all fun g => c.meets (c.sharesOf g)

/-- The least number of shares that is a block and worth $500. -/
def ShareClass.need (c : ShareClass) : Nat :=
  max (blockSize c.fmvPerShare) (if c.fmvPerShare = 0 then 0 else (500_00 + c.fmvPerShare - 1) / c.fmvPerShare)

/-- No grouping can give more groups than the small holdings divided by `need`; a valid grouping reaching it is the
greatest possible (4803(4)(c)). -/
def ShareClass.groupBound (c : ShareClass) : Nat :=
  if c.need = 0 then 0 else (c.small.map fun h => h.shares * h.number).sum / c.need

def ShareClass.groupsGreatest (c : ShareClass) : Bool := c.groupsValid && c.groups.length == c.groupBound

/-- The persons counted for 4800(1)(b) and (2)(b): non-insiders each holding a block and $500, and each valid group. -/
def ShareClass.persons (c : ShareClass) : Nat :=
  ((c.holders.filter fun h => !h.insider && c.meets h.shares).map (·.number)).sum +
    (if c.groupsValid then c.groups.length else 0)

/-! ## Regulation 4800: the conditions for electing in and out -/

/-- 4800(1)(b) and (c) for a class. -/
def ShareClass.dispersed (c : ShareClass) : Bool :=
  decide ((if c.equity then 150 else 300) ≤ c.persons) && decide (c.insiderShares * 100 ≤ c.issued * 80)

/-- 4800(1), for the class the corporation designates in its election. -/
def ShareClass.electInConditions (c : ShareClass) : Bool := c.distribution.qualified && c.dispersed

/-- The classes 4800(2)(a) and (b) look at. -/
def ShareClass.keyClass (c : ShareClass) : Bool :=
  c.listedSinceLastPublic || c.electionClass || c.convertedOnAmalgamation

/-- 4800(2): insiders hold more than 90% of, and fewer than 50 or 100 other persons hold, each key class; and no
class is qualified for distribution and dispersed. -/
def electOutConditions (classes : List ShareClass) : Bool :=
  (classes.filter (·.keyClass)).all (fun c => decide (c.issued * 90 < c.insiderShares * 100) &&
      decide (c.persons < if c.equity then 50 else 100)) &&
    !classes.any fun c => c.distribution.qualified && c.dispersed

/-- 4800(4): the documents filed with the election. -/
structure Filing where
  form : Bool
  directorsEntitled : Bool := true
  directorsResolution : Bool := false
  otherAuthorization : Bool := false
  declaration : Bool
  deriving Repr, Inhabited

def Filing.complete (f : Filing) : Bool :=
  f.form && (if f.directorsEntitled then f.directorsResolution else f.otherAuthorization) && f.declaration

/-- Whether an election in (on the designated class) complies when made. -/
def electInComplies (f : Filing) (designated : ShareClass) : Bool := f.complete && designated.electInConditions

def electOutComplies (f : Filing) (classes : List ShareClass) : Bool := f.complete && electOutConditions classes

/-! ## Properties -/

/-- A listed resident corporation is public whatever its history. -/
theorem listed_public (h : History) (day : Nat) (hr : h.resident = true) (hl : h.listedAt day = true) :
    h.isPublic day = true := by
  simp [History.isPublic, hr, hl]

/-- A public corporation is never a private one. -/
theorem public_not_private (f : PrivateFacts) (hp : f.isPublic = true) : f.isPrivate = false := by
  simp [PrivateFacts.isPrivate, hp]

/-- A taxable Canadian corporation is a Canadian corporation. -/
theorem taxable_canadian (c : Corporation) (h : c.taxableCanadian = true) : c.canadian = true := by
  simp only [Corporation.taxableCanadian, Bool.and_eq_true] at h
  exact h.1

/-- Groups each holding at least `n` shares number at most their total holdings divided by `n`: the bound behind
`groupBound`. -/
theorem groups_le (gs : List Nat) (n : Nat) (h : gs.all (fun s => decide (n ≤ s)) = true) :
    gs.length * n ≤ gs.sum := by
  induction gs with
  | nil => simp
  | cons s gs ih =>
    simp only [List.all_cons, Bool.and_eq_true, decide_eq_true_eq] at h
    have := ih h.2
    simp only [List.length_cons, List.sum_cons, Nat.succ_mul]
    omega

/-- Blocks shrink as the share value rises. -/
theorem block_antitone : blockSize 10_00 = 100 ∧ blockSize 50_00 = 25 ∧ blockSize 100_00 = 10 := by decide

def explain (h : History) (day : Nat) : Finding :=
  ⟨h.isPublic day, [⟨s!"Public corporation on day {day}: {h.isPublic day} (listed {h.listedAt day}, carried by an " ++
    s!"election, designation or earlier listing {h.carried day}).", "ITA 89(1) \"public corporation\""⟩], []⟩

end Canteen.ITA.CorporationClasses
