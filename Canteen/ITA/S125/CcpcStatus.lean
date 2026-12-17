import Canteen.Core.Answer
import Canteen.Core.Finding

/-!
# Subsection 125(7) "Canadian-controlled private corporation" and 248(1) "substantive CCPC"

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-125-7-ccpc-248-1-substantive.txt`):

**125(7) "Canadian-controlled private corporation"** a private corporation that is a Canadian corporation, other than
(a) one controlled, directly or indirectly in any manner whatever, by non-residents, public corporations (other than
prescribed venture capital corporations), corporations in (c), or any combination of them; (b) one that would be
controlled by a single person if that person owned all the shares owned by such persons; (c) one with a class of shares
listed on a designated stock exchange; or (d) for the general and low rate income pool rules, one that elected under
89(11) (and has not revoked).

**248(1) "substantive CCPC"** a private corporation (other than a CCPC) that (a) is controlled, directly or indirectly in
any manner whatever, by Canadian resident individuals, or (b) would be controlled by one individual if that individual
owned all the shares Canadian resident individuals own. Substantive CCPCs pay the refundable tax on investment income
(123.3, 129(4)) and are kept out of the general rate income pool, like CCPCs.

Each shareholder's votes (in basis points of the votes) and category are given; control by a group, and control in fact,
are facts or judgment calls.

Whether a corporation is Canadian, private or public (89(1)) is computed in `CorporationClasses`.
-/

namespace Canteen.ITA.CcpcStatus

inductive Holder where
  | residentIndividual
  | residentCorporation
  | nonResident
  /-- A public corporation (other than a prescribed venture capital corporation), or one with listed shares. -/
  | publicOrListed
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  /-- 89(1) "Canadian corporation", and 89(1) "private corporation". -/
  canadian : Bool := true
  privateCorporation : Bool := true
  /-- Each shareholder's category and votes, in basis points. -/
  shareholders : List (Holder × Nat)
  /-- (a): the non-residents and public corporations control it as a group, or in fact. Often a judgment call. -/
  foreignGroupControl : Answer := .fact false
  /-- (c): a class of shares listed on a designated stock exchange. -/
  listed : Bool := false
  /-- (d): an 89(11) election (relevant only for the income pool rules). -/
  elected89_11 : Bool := false
  /-- "substantive CCPC" (a): resident individuals control it as a group, or in fact. -/
  residentGroupControl : Answer := .fact false
  deriving Repr, Inhabited

/-- The votes held by holders of a category. -/
def votes (f : Facts) (p : Holder → Bool) : Nat := ((f.shareholders.filter fun x => p x.1).map (·.2)).sum

def foreignVotes (f : Facts) : Nat := votes f fun h => h == .nonResident || h == .publicOrListed
def residentIndividualVotes (f : Facts) : Nat := votes f (· == .residentIndividual)

/-- 125(7) "Canadian-controlled private corporation" (`forPools`: applying (d)). -/
def ccpc (f : Facts) (forPools : Bool := false) : Bool :=
  f.canadian && f.privateCorporation && !f.foreignGroupControl.value && !decide (5000 < foreignVotes f) && !f.listed &&
    !(forPools && f.elected89_11)

/-- 248(1) "substantive CCPC". -/
def substantive (f : Facts) : Bool :=
  f.privateCorporation && !ccpc f && (f.residentGroupControl.value || decide (5000 < residentIndividualVotes f))

def judgments (f : Facts) : List String := mergeIds f.foreignGroupControl.judgments f.residentGroupControl.judgments

def explain (f : Facts) : Finding :=
  ⟨ccpc f, [⟨if ccpc f then "A Canadian-controlled private corporation."
      else if substantive f then "Not a CCPC, but a substantive CCPC: controlled by Canadian resident individuals."
      else "Neither a CCPC nor a substantive CCPC.", "ITA 125(7) \"Canadian-controlled private corporation\"; 248(1)"⟩],
    judgments f⟩

/-! ## Truths -/

/-- (b): over half the votes held by non-residents and public corporations together: not a CCPC. -/
theorem foreign_majority (f : Facts) (h : 5000 < foreignVotes f) : ccpc f = false := by simp [ccpc, h]

/-- (c): a listed class: not a CCPC. -/
theorem listed_out (f : Facts) (h : f.listed = true) : ccpc f = false := by simp [ccpc, h]

/-- A CCPC is never a substantive CCPC. -/
theorem exclusive (f : Facts) (h : ccpc f = true) : substantive f = false := by simp [substantive, h]

/-- (d): the 89(11) election changes the status only for the income pools. -/
theorem election_pools_only (f : Facts) : ccpc { f with elected89_11 := true } false = ccpc f false := rfl

end Canteen.ITA.CcpcStatus
