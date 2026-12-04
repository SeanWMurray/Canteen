import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Stapled securities: 18.3 and 12.6

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-18.3-12.6.txt`):

**18.3(1)** A *security* of an entity is a liability, a share (or a right to control its votes held to avoid (3)), a
trust interest or a partnership interest. A *stapled security* of a particular entity is one where (a) another security
(the *reference security*) is or may be required to be transferred with it, or trades with it under a single symbol,
(b) one of them is listed or traded on a public market, and (c) (i) both are the particular entity's and it is a
corporation, SIFT trust or SIFT partnership, (ii) they are of two entities, one a subsidiary of the other, and either
is a corporation, SIFT trust or SIFT partnership, or (iii) they are of two entities and either is a real estate
investment trust or a REIT's subsidiary. A *subsidiary* of an entity is one in which it holds securities worth more
than 10% of the equity value, or a subsidiary of such a subsidiary.

**(2)** A receipt representing the security counts as the security for (a) and (b). **(3)** No deduction is allowed for
an amount paid or payable after July 19, 2011 (outside the transition period) that is (b)(i) interest on a liability
that is a stapled security, unless each reference security is a liability, or (ii) where a security of the payer, its
subsidiary or its parent is a reference security for a stapled security of a REIT or a REIT's subsidiary, an amount
paid to the REIT, its subsidiary, or anyone on condition that an amount be paid to them.

**12.6(2), (3)** When a security becomes a stapled security again, the entity includes in income every amount it (or
the issuer of a security it was substituted for) deducted since it last ceased to be one that (3) would have denied.
**(4)** Interest under 161(1) runs as though that tax were outstanding from the year of the deduction.

The transition periods (ended by 2016) and 12.6(4)'s interest are not modelled.
-/

namespace Canteen.ITA.StapledSecurities

open Canteen

inductive EntityKind where
  | corporation
  | siftTrust
  | siftPartnership
  | reit
  | otherTrust
  | otherPartnership
  deriving Repr, DecidableEq, Inhabited

structure Entity where
  id : Nat
  kind : EntityKind
  equityValue : Cents
  deriving Repr

/-- Securities held by `holder` in `issuer`, at fair market value. -/
structure Holding where
  holder : Nat
  issuer : Nat
  value : Cents
  deriving Repr

structure World where
  entities : List Entity
  holdings : List Holding
  deriving Repr

def World.kindOf (w : World) (e : Nat) : Option EntityKind := (w.entities.find? (·.id == e)).map (·.kind)

def World.direct (w : World) (p e : Nat) : Bool :=
  match w.entities.find? (·.id == e) with
  | some en => 10 * ((w.holdings.filter fun h => h.holder == p && h.issuer == e).map (·.value)).sum > en.equityValue
  | none => false

/-- The subsidiaries of `p`, following chains up to the number of entities. -/
def World.subsidiaries (w : World) (p : Nat) : List Nat :=
  let step (found : List Nat) : List Nat :=
    (found ++ (w.entities.map (·.id)).filter fun e => !found.contains e && found.any fun f => w.direct f e).eraseDups
  (Nat.repeat step w.entities.length ((w.entities.map (·.id)).filter (w.direct p))).filter (· != p)

def World.subsidiary (w : World) (e p : Nat) : Bool := (w.subsidiaries p).contains e

def corpOrSift (k : Option EntityKind) : Bool :=
  k == some .corporation || k == some .siftTrust || k == some .siftPartnership

def World.reitOrSub (w : World) (e : Nat) : Bool :=
  w.kindOf e == some .reit || w.entities.any fun r => r.kind == .reit && w.subsidiary e r.id

inductive SecurityKind where
  | liability
  | share
  | interest
  deriving Repr, DecidableEq, Inhabited

structure Security where
  issuer : Nat
  kind : SecurityKind
  /-- Listed or traded on a public market (itself or through a receipt, (2)). -/
  listed : Bool
  deriving Repr

/-- (a): the reference securities stapled to it (by terms, agreement or a single trading symbol). -/
structure Staple where
  security : Security
  references : List Security
  deriving Repr

/-- (1) "stapled security", for one reference security. -/
def stapledTo (w : World) (s r : Security) : Bool :=
  (s.listed || r.listed) &&
    (if s.issuer == r.issuer then corpOrSift (w.kindOf s.issuer)
     else ((w.subsidiary s.issuer r.issuer || w.subsidiary r.issuer s.issuer) &&
            (corpOrSift (w.kindOf s.issuer) || corpOrSift (w.kindOf r.issuer))) ||
          w.reitOrSub s.issuer || w.reitOrSub r.issuer)

def Staple.stapled (w : World) (st : Staple) : Bool := st.references.any (stapledTo w st.security)

/-- (3)(b)(i): interest on the security is not deductible. -/
def interestDenied (w : World) (st : Staple) : Bool :=
  st.security.kind == .liability && st.stapled w &&
    !(st.references.filter (stapledTo w st.security)).all (·.kind == .liability)

/-- (3)(b)(ii): an amount `payer` pays to `payee` (or, `conduit`, to anyone on condition of a payment to a REIT group
member) is not deductible. -/
def paymentDenied (w : World) (staples : List Staple) (payer payee : Nat) (conduit : Bool := false) : Bool :=
  let related (e : Nat) := e == payer || w.subsidiary e payer || w.subsidiary payer e
  let reitStaple := staples.any fun st =>
    w.reitOrSub st.security.issuer && st.references.any fun r => related r.issuer && stapledTo w st.security r
  reitStaple && (w.reitOrSub payee || conduit)

/-- 12.6(3): the income inclusion on re-stapling: amounts deducted since destapling that (3) would have denied. -/
def recapture (deductedWhileUnstapled : List (Cents × Bool)) : Cents :=
  ((deductedWhileUnstapled.filter (·.2)).map (·.1)).sum

/-! ## Results -/

/-- Neither listed: not stapled. -/
theorem unlisted (w : World) (s r : Security) (h1 : s.listed = false) (h2 : r.listed = false) :
    stapledTo w s r = false := by
  simp [stapledTo, h1, h2]

/-- Staples made only of debt: interest stays deductible. -/
theorem all_debt (w : World) (st : Staple) (h : ∀ r ∈ st.references, r.kind = .liability) : interestDenied w st = false := by
  unfold interestDenied
  have : (st.references.filter (stapledTo w st.security)).all (·.kind == .liability) = true := by
    simp only [List.all_eq_true, List.mem_filter, beq_iff_eq]
    intro x hx; exact h x hx.1
  simp [this]

theorem share_no_interest (w : World) (st : Staple) (h : st.security.kind = .share) : interestDenied w st = false := by
  simp [interestDenied, h]

theorem recapture_le (xs : List (Cents × Bool)) : recapture xs ≤ (xs.map (·.1)).sum := by
  induction xs with
  | nil => simp [recapture]
  | cons x xs ih =>
    unfold recapture at *
    cases hx : x.2
    · simp only [List.filter, hx, List.map_cons, List.sum_cons]
      exact Nat.le_trans ih (Nat.le_add_left _ _)
    · simp only [List.filter, hx, List.map_cons, List.sum_cons]
      exact Nat.add_le_add_left ih _

def explain (w : World) (st : Staple) : Finding :=
  ⟨interestDenied w st,
    [⟨if st.stapled w then "A stapled security." else "Not a stapled security.", "ITA 18.3(1)"⟩,
     ⟨if interestDenied w st then "Interest on it is not deductible." else "Interest is not denied.", "ITA 18.3(3)"⟩], []⟩

end Canteen.ITA.StapledSecurities
