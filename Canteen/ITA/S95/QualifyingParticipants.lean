import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Qualifying members and shareholders, designated corporations and partnerships, and related-group extensions:
# 95(2)(n) to (t), (v), (y) and (z)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-95-2-n-t-v-y-z.txt`):

**95(2)(o)** A member of a partnership is a qualifying member if, throughout its membership in the fiscal period, it (i)
is actively engaged, regularly, continuously and substantially, in the partnership's principal business (or a similar
business of its own), other than in financing it, or (ii) owns at least 1% of the fair market value of all the
partnership interests, and with related persons (not trusts) at least 10%. **(p)** A person is a qualifying shareholder
of a corporation if, throughout its shareholding in the year, it owns at least 1% of the fully voting shares, at least
10% with related persons (not trusts), and the same 1% and 10% of the fair market value of all the shares. **(q)** For
(o) and (p), equity interests held by a partnership are owned by its members, and those held by a non-discretionary
trust by its beneficiaries, in proportion to the fair market value of their interests; **(v)** for (p), shares held by a
corporation are owned by its shareholders in proportion to value, who are then shareholders. **(y)** For 95(2)(a), and
(2.2) and (2.21) as they apply to it, equity interests held by a partnership are owned by its members by value in
deciding whether there is a qualifying interest.

**(s)** For "investment business", a corporation is a designated corporation in respect of a foreign affiliate if (i) a
qualifying shareholder of the affiliate, or a person related to one, is a qualifying shareholder of it, (ii) it is
controlled by a qualifying shareholder of the affiliate, or would be by one owning all the shares the affiliate's
qualifying shareholders and their related persons own, and (iii) those persons own more than 50% of its shares by value.
**(t)** A partnership is a designated partnership in respect of an affiliate if (i) the affiliate or a related person is
a qualifying member of it, and (ii) the affiliate, related persons and (where the affiliate carries on the business as a
qualifying member of another partnership) that partnership's qualifying members hold more than 50% of its interests by
value.

**(n)** For 95(2)(a) and (g), FAPI's A(b), (2.2), (2.21), 93.1(5) and the 5907(1) exempt earnings and loss rules, a
non-resident corporation is a foreign affiliate with a qualifying interest of a Canadian corporation if it is one of a
related Canadian corporation (not related only by a 251(5)(b) right). **(r)** Likewise, a partnership of which a related
Canadian corporation's qualifying-interest affiliate is a qualifying member is treated as one of the particular
corporation's. **(z)** An affiliate's FAPI excludes its share of a partnership's income or loss attributable to the FAPI
of another qualifying-interest (or controlled) affiliate of the taxpayer that 95(2)(a) makes active business income of
that other affiliate.

Fair market values, votes, related-person holdings, activity, control and relationships are given; "throughout the
period" tests take the lowest holding in the period. Look-through amounts are rounded down.
-/

namespace Canteen.ITA.QualifyingParticipants

open Canteen

/-! ## Look-through, (q), (v), (y) -/

/-- (q)(i), (y): a partnership's (or (q)(ii) a non-discretionary trust's, or (v) a holding corporation's) equity
interests owned by a member (beneficiary, shareholder) in proportion to the value of its interest. -/
def lookThrough (held : Nat) (memberValue allValue : Cents) : Nat :=
  if allValue = 0 then 0 else held * memberValue / allValue

/-- A chain of holders above the interest: each level's (member value, all value). -/
def lookThroughChain (held : Nat) : List (Cents × Cents) → Nat
  | [] => held
  | (m, a) :: rest => lookThroughChain (lookThrough held m a) rest

/-! ## Qualifying member, (o) -/

structure Membership where
  /-- (i): actively engaged in the principal business (or a similar business of its own), not just financing it. -/
  activelyEngaged : Bool := false
  /-- (ii): the lowest fair market value of its interests in the period, with related persons (not trusts), and of all
  members' interests. -/
  ownValue : Cents := 0
  withRelatedValue : Cents := 0
  allValue : Cents
  deriving Repr, DecidableEq, Inhabited

def Membership.qualifying (m : Membership) : Bool :=
  m.activelyEngaged || (decide (100 * m.ownValue ≥ m.allValue) && decide (10 * m.withRelatedValue ≥ m.allValue))

/-! ## Qualifying shareholder, (p) -/

structure Shareholding where
  /-- Fully voting shares: its own, with related persons (not trusts), and all issued (lowest in the period). -/
  votingOwn : Nat
  votingWithRelated : Nat
  votingIssued : Nat
  /-- Fair market value of the shares: its own, with related persons (not trusts), and all. -/
  valueOwn : Cents
  valueWithRelated : Cents
  valueAll : Cents
  deriving Repr, DecidableEq, Inhabited

def Shareholding.qualifying (s : Shareholding) : Bool :=
  decide (100 * s.votingOwn ≥ s.votingIssued) && decide (10 * s.votingWithRelated ≥ s.votingIssued) &&
    decide (100 * s.valueOwn ≥ s.valueAll) && decide (10 * s.valueWithRelated ≥ s.valueAll)

/-! ## Designated corporation and partnership, (s), (t) -/

structure Corporation where
  /-- (i): a qualifying shareholder of the affiliate, or a person related to one, is a qualifying shareholder of it. -/
  commonQualifyingShareholder : Bool
  /-- (ii)(A): controlled by a qualifying shareholder of the affiliate; (B): would be by one owning all the shares the
  affiliate's qualifying shareholders and their related persons own. -/
  controlledByOne : Bool := false
  controlledTogether : Bool := false
  /-- (iii): the value of the shares those persons own, and of all its shares. -/
  groupValue : Cents
  allValue : Cents
  deriving Repr, DecidableEq, Inhabited

def Corporation.designated (c : Corporation) : Bool :=
  c.commonQualifyingShareholder && (c.controlledByOne || c.controlledTogether) &&
    decide (2 * c.groupValue > c.allValue)

structure Partnership where
  /-- (i): the affiliate or a related person is a qualifying member. -/
  qualifyingMember : Bool
  /-- (ii): interests held by the affiliate, related persons, and (if it carries on the business as a qualifying member
  of another partnership) that partnership's qualifying members; and all interests. -/
  affiliateValue : Cents := 0
  relatedValue : Cents := 0
  otherPartnershipMembersValue : Cents := 0
  throughOtherPartnership : Bool := false
  allValue : Cents
  deriving Repr, DecidableEq, Inhabited

def Partnership.designated (p : Partnership) : Bool :=
  let v := p.affiliateValue + p.relatedValue + (if p.throughOtherPartnership then p.otherPartnershipMembersValue else 0)
  p.qualifyingMember && decide (2 * v > p.allValue)

/-! ## Related Canadian corporations, (n), (r) -/

/-- How the other Canadian corporation is related to the particular one. -/
inductive Relation where
  | none
  | related
  /-- Only because of a 251(5)(b) right. -/
  | onlyByRight
  deriving Repr, DecidableEq, Inhabited

def Relation.counts : Relation → Bool
  | .related => true
  | _ => false

/-- (n): the particular corporation's own status, or that of a related Canadian corporation (a foreign affiliate of it
in which it has a qualifying interest). -/
def deemedQualifyingAffiliate (own : Bool) (others : List (Relation × Bool)) : Bool :=
  own || others.any (fun x => x.1.counts && x.2)

/-- (r): a partnership of which a related Canadian corporation's qualifying-interest affiliate is a qualifying
member. -/
def deemedQualifyingPartnership (own : Bool) (others : List (Relation × Bool × Bool)) : Bool :=
  own || others.any (fun x => x.1.counts && x.2.1 && x.2.2)

/-! ## FAPI through a partnership, (z) -/

/-- (z): the affiliate's FAPI share from a partnership, less the part attributable to another qualifying-interest
affiliate's FAPI that 95(2)(a) makes that affiliate's active business income. -/
def fapiThroughPartnership (share attributable recharacterized : Cents) : Cents :=
  share - min attributable recharacterized

/-! ## Truths -/

theorem engaged_qualifies (m : Membership) (h : m.activelyEngaged = true) : m.qualifying = true := by
  simp [Membership.qualifying, h]

theorem majority_needed (c : Corporation) (h : 2 * c.groupValue ≤ c.allValue) : c.designated = false := by
  simp [Corporation.designated]; intro _ _; omega

theorem right_only (b : Bool) : deemedQualifyingAffiliate false [(.onlyByRight, b)] = false := by
  simp [deemedQualifyingAffiliate, Relation.counts]

theorem through_le (s a r : Cents) : fapiThroughPartnership s a r ≤ s := Nat.sub_le _ _

theorem lookThrough_le (h m a : Nat) (hm : m ≤ a) : lookThrough h m a ≤ h := by
  unfold lookThrough; split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm a h]; exact Nat.mul_le_mul_left _ hm)

def explain (s : Shareholding) : Finding :=
  ⟨s.qualifying, [⟨s!"Voting shares {s.votingOwn} of {s.votingIssued} ({s.votingWithRelated} with related persons); " ++
    s!"value {formatCents s.valueOwn} of {formatCents s.valueAll} ({formatCents s.valueWithRelated} with related " ++
    "persons).",
    "ITA 95(2)(p)"⟩], []⟩

end Canteen.ITA.QualifyingParticipants
