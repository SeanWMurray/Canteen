import Canteen.Core.Finding
import Canteen.Core.Date

/-!
# Section 98.1: a residual interest in a partnership

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-98.1.txt`):

**98.1(1)** Where a taxpayer has ceased to be a member of a partnership: (a) until all its rights (other
than to a share of income or loss under a 96(1.1) agreement) to receive property of or from the
partnership in satisfaction of its interest are satisfied in full, that interest (a "residual
interest") is, subject to sections 70, 110.6 and 128.1, deemed not disposed of and to continue as an
interest in the partnership; (b) where they are satisfied before the end of the fiscal period in which
it ceased to be a member, it is deemed not to have disposed of the residual interest until the end of
that period; (c) a negative adjusted cost base of the residual interest at the end of a fiscal period
is a gain (in `Partnership`); and (d) with a residual interest (i) because of (b), it is deemed not a
member, except for 110.1(4) and 118.1(8), and (ii) otherwise, except for 85(3).

**98.1(2)** Where the original partnership has ceased (or would have but for 98(1)) while the taxpayer
has such rights, and the members of another partnership agree to satisfy them, that other partnership
is deemed, for (1)(a), a continuation of the original.

Section 70 (death), 128.1 (emigration) and 110.6 may deem a disposition earlier; that date is given if
there is one. Whether rights remain, and when they are satisfied in full, are facts.
-/

namespace Canteen.ITA.ResidualInterest

structure Facts where
  /-- When the taxpayer ceased to be a member. -/
  ceasedOn : Date
  /-- The end of the partnership's fiscal period in which it ceased to be a member. -/
  periodEnd : Date
  /-- When all its rights to receive property in satisfaction of its interest were satisfied in full, if yet. -/
  satisfiedOn : Option Date := none
  /-- A disposition deemed by section 70, 110.6 or 128.1, if any. -/
  otherwiseDisposedOn : Option Date := none
  deriving Repr, DecidableEq, Inhabited

def later (a b : Date) : Date := if a.before b then b else a
def earlier (a b : Date) : Date := if a.before b then a else b

/-- (a), (b): when the interest is disposed of: when the rights are satisfied, but not before the end of the
fiscal period in which it ceased to be a member; subject to 70, 110.6 and 128.1. -/
def disposedOn (f : Facts) : Option Date :=
  let r := f.satisfiedOn.map (later · f.periodEnd)
  match r, f.otherwiseDisposedOn with
  | some a, some b => some (earlier a b)
  | some a, none => some a
  | none, b => b

/-- On a date after it ceased to be a member, it still has a residual interest. -/
def hasResidualInterest (f : Facts) (d : Date) : Bool :=
  !d.before f.ceasedOn && match disposedOn f with
    | some x => d.before x
    | none => true

/-- (d): the residual interest is held only because of (b): the rights were satisfied before the period's end. -/
def onlyBecauseOfB (f : Facts) (d : Date) : Bool :=
  hasResidualInterest f d && match f.satisfiedOn with
    | some s => !d.before s
    | none => false

inductive Purpose where
  /-- 110.1(4), 118.1(8): gifts by a partnership. -/
  | gifts
  /-- 85(3): a partnership disposing of property to a corporation on its winding-up. -/
  | section85_3
  | other
  deriving Repr, DecidableEq, Inhabited

/-- (d): whether a former member with a residual interest is a member, for a purpose. -/
def member (f : Facts) (d : Date) (p : Purpose) : Bool :=
  hasResidualInterest f d &&
    (if onlyBecauseOfB f d then p == .gifts else p == .section85_3)

/-- 98.1(2): another partnership whose members agree to satisfy the rights continues the original, for (1)(a). -/
def continuation (originalCeased othersAgree : Bool) : Bool := originalCeased && othersAgree

/-! ## Truths -/

private theorem later_ge (a b : Date) : ¬ (later a b).before b = true := by
  unfold later Date.before; split <;> simp_all <;> omega

/-- (b): never disposed of before the end of the fiscal period in which it ceased, unless 70, 110.6 or 128.1
deems it. -/
theorem not_before_period_end (f : Facts) (h : f.otherwiseDisposedOn = none) (x : Date) (hx : disposedOn f = some x) :
    x.before f.periodEnd = false := by
  unfold disposedOn at hx
  cases hs : f.satisfiedOn with
  | none => simp [hs, h] at hx
  | some s =>
    simp [hs, h] at hx
    subst hx
    simpa using later_ge s f.periodEnd

/-- (a): while rights remain unsatisfied (and nothing else deems a disposition), the interest continues. -/
theorem continues (f : Facts) (h : f.satisfiedOn = none) (h' : f.otherwiseDisposedOn = none) (d : Date)
    (hd : d.before f.ceasedOn = false) : hasResidualInterest f d = true := by
  simp [hasResidualInterest, disposedOn, h, h', hd]

/-- (d)(ii): a former member awaiting payment is not a member, except for 85(3). -/
theorem not_member (f : Facts) (d : Date) (h : onlyBecauseOfB f d = false) : member f d .other = false := by
  simp [member, h]

end Canteen.ITA.ResidualInterest
