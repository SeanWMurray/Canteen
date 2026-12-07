import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Substituted property, series of transactions, identical debt obligations and beneficial interests in trusts:
# 248(5), (10), (12), (25)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-248-5-10-12-25.txt`):

**248(5)** Except for 98(1)(a), property acquired in substitution for a particular property, and property acquired by
further substitutions, is substituted for it; and a stock dividend share is substituted for the share it was received
on. **(10)** A series of transactions or events includes related transactions or events completed in contemplation of
it. **(12)** Two obligations of one debtor are identical if all their rights are identical, apart from principal.
**(25)** (a) A person is beneficially interested in a trust if it has any right (immediate or future, absolute or
contingent, or subject to a discretion) as a beneficiary to its income or capital, directly or through other trusts or
partnerships; (b) a person not otherwise interested is deemed interested if, because of the trust's terms or an
arrangement, it might become interested through a discretion, and the trust has acquired property from, or received a
guarantee or other financial assistance from, the person, a non-arm's length person, a person not at arm's length with
that person, a controlled foreign affiliate of either, or (for a partnership) a corporation that would be its CFA; and
(c) a member of an interested partnership is interested.

Rights, relationships and the facts are given. Properties and events are numbered.
-/

namespace Canteen.ITA.SubstitutionAndSeries

open Canteen

/-! ## Substituted property, 248(5) -/

/-- A disposition or exchange of `given` with `received` acquired in substitution, or (b) a stock dividend share
`received` on the share `given`. -/
structure Substitution where
  given : Nat
  received : Nat
  stockDividend : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- The properties reached in one more substitution. -/
def step (subs : List Substitution) (held : List Nat) : List Nat :=
  (held ++ subs.filterMap fun s => if held.contains s.given then some s.received else none).eraseDups

def reach (subs : List Substitution) : Nat → List Nat → List Nat
  | 0, held => held
  | n + 1, held => reach subs n (step subs held)

/-- 248(5): `p` is substituted for `original` through any chain of substitutions (not for 98(1)(a)). -/
def substituted (for98_1a : Bool) (subs : List Substitution) (original p : Nat) : Bool :=
  !for98_1a && original != p && (reach subs subs.length [original]).contains p

/-! ## Series of transactions, 248(10) -/

structure Event where
  id : Nat
  /-- Part of the series at common law (pre-ordained). -/
  inSeries : Bool := false
  /-- Related to the series and completed in contemplation of it (before or after). -/
  related : Bool := false
  inContemplation : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 248(10): the events in the series. -/
def series (es : List Event) : List Nat :=
  (es.filter fun e => e.inSeries || (e.related && e.inContemplation)).map (·.id)

/-! ## Identical obligations, 248(12) -/

structure Obligation where
  debtor : Nat
  couponBp : Nat
  maturityDay : Nat
  /-- Every other right (conversion, security, ranking, currency, redemption), as a list. -/
  rights : List Nat := []
  principal : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 248(12): same debtor and the same rights, whatever the principal. -/
def identical (a b : Obligation) : Bool :=
  a.debtor == b.debtor && a.couponBp == b.couponBp && a.maturityDay == b.maturityDay && a.rights == b.rights

/-! ## Beneficially interested, 248(25) -/

/-- (b)(iii): who the trust acquired property from, or received a guarantee or other assistance from. -/
inductive Link where
  /-- (I) the person or partnership itself. -/
  | self
  /-- (II) a person not at arm's length with it (or a member). -/
  | nonArmsLength
  /-- (III) a person not at arm's length with that person. -/
  | nonArmsLengthOfThat
  /-- (IV) a CFA of the person or of a non-arm's length person. -/
  | cfa
  /-- (V) a non-resident corporation that would be the partnership's CFA. -/
  | partnershipCfa
  | unrelated
  deriving Repr, DecidableEq, Inhabited

def Link.tainted : Link → Bool
  | .unrelated => false
  | _ => true

structure Interest where
  /-- (a): any right as a beneficiary to income or capital, directly or through trusts or partnerships. -/
  hasRight : Bool := false
  /-- (b)(ii): might become interested through a discretion under the terms or an arrangement. -/
  mightBecome : Bool := false
  /-- (b)(iii)(A): the trust acquired property from. -/
  propertyFrom : List Link := []
  /-- (b)(iii)(B): a guarantee or other financial assistance from. -/
  assistanceFrom : List Link := []
  /-- (c): a member of a partnership interested in the trust. -/
  memberOfInterestedPartnership : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (b): deemed interested. -/
def Interest.deemed (i : Interest) : Bool :=
  !i.hasRight && i.mightBecome && (i.propertyFrom.any (·.tainted) || i.assistanceFrom.any (·.tainted))

def Interest.interested (i : Interest) : Bool := i.hasRight || i.deemed || i.memberOfInterestedPartnership

theorem substituted_self (f : Bool) (s : List Substitution) (o : Nat) : substituted f s o o = false := by
  simp [substituted]

theorem series_length_le (es : List Event) : (series es).length ≤ es.length := by
  simp [series]; exact List.length_filter_le _ _

theorem identical_principal (a : Obligation) (p : Cents) : identical { a with principal := p } a = true := by
  simp [identical]

theorem right_interested (i : Interest) (h : i.hasRight = true) : i.interested = true := by
  simp [Interest.interested, h]

def explain (i : Interest) : Finding :=
  ⟨i.interested,
    [⟨if i.interested then "The person is beneficially interested in the trust."
        else "The person is not beneficially interested in the trust.", "ITA 248(25)"⟩], []⟩

end Canteen.ITA.SubstitutionAndSeries
