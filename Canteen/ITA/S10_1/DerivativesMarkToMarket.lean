import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 10.1: the mark-to-market election for derivatives

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-10.1.txt`):

**10.1(1)** A taxpayer may elect, by its filing-due date, for (4) to apply for the year and later years. **(2)** It may
revoke only with the Minister's permission, from years beginning after the Minister concurs; **(3)** a later election
applies to years beginning after it is filed. **(4)** Then (a) a financial institution's eligible derivatives are
mark-to-market property; (b) for anyone else, (6) applies to eligible derivatives held at year-end. **(5)** An *eligible
derivative* is a swap, forward, forward rate agreement, future, option or similar agreement that is not capital
property, resource property or a capital obligation, for which the taxpayer has audited GAAP statements or which has a
readily ascertainable fair market value (and, for a financial institution, is not tracking property other than excluded
property). **(6)** Each is deemed disposed of immediately before year-end for its fair market value and reacquired at
that amount. **(7)** At the start of the first election year, derivatives not already marked are deemed disposed of and
reacquired at fair market value, but the resulting profit or loss is deferred to the year of actual disposition (and
counts for 18(15) on that disposition). **(8)** Without the election, no method of profit computation having a
substantially similar effect may be used. **(9)** An agreement that is not property is held while the taxpayer is a
party, and disposed of on settlement or extinguishment.

Fair market values, costs and the facts are given; values may be negative (a liability), so they are integers.
-/

namespace Canteen.ITA.DerivativesMarkToMarket

/-! ## The election, (1) to (3) -/

structure Election where
  /-- The first year (1) applies, and the year a revocation takes effect, if any. -/
  firstYear : Nat
  revokedFrom : Option Nat := none
  /-- (3): a later election's first year. -/
  reElectedFrom : Option Nat := none
  deriving Repr, DecidableEq

/-- Whether (4) applies for a year. -/
def Election.applies (e : Election) (year : Nat) : Bool :=
  let first := decide (e.firstYear ≤ year) && (e.revokedFrom.map fun r => decide (year < r)).getD true
  first || (e.reElectedFrom.map fun r => decide (r ≤ year)).getD false

/-! ## Eligible derivatives, (5) -/

structure Agreement where
  /-- Capital property, resource property or a capital obligation. -/
  capital : Bool := false
  auditedStatements : Bool
  readilyValued : Bool
  /-- For a financial institution: tracking property that is not excluded property. -/
  tracking : Bool := false
  deriving Repr, DecidableEq

def Agreement.eligible (a : Agreement) : Bool :=
  !a.capital && (a.auditedStatements || a.readilyValued) && !a.tracking

/-! ## Marking, (6), (7) -/

structure Position where
  /-- The tax value carried in (cost, or last year's mark). -/
  carried : Int
  /-- Fair market value at year-end. -/
  value : Int
  deriving Repr, DecidableEq

/-- (6): the year's profit or loss on the deemed disposition, and the new carried value. -/
def Position.mark (p : Position) : Int × Int := (p.value - p.carried, p.value)

/-- (7): the transition: the deemed profit or loss at the start of the election year, deferred until actual
disposition; the derivative is carried at the start value from then on. -/
structure Transition where
  cost : Int
  startValue : Int
  /-- Already computed on a substantially similar method. -/
  alreadyMarked : Bool := false
  deriving Repr, DecidableEq

def Transition.deferred (t : Transition) : Int := if t.alreadyMarked then 0 else t.startValue - t.cost

def Transition.carried (t : Transition) : Int := if t.alreadyMarked then t.cost else t.startValue

/-- On actual disposition for `proceeds`: the deferred amount plus the gain since the start (if never marked again). -/
def Transition.onDisposition (t : Transition) (proceeds : Int) : Int := t.deferred + (proceeds - t.carried)

theorem transition_total (t : Transition) (h : t.alreadyMarked = false) (p : Int) :
    t.onDisposition p = p - t.cost := by
  simp [Transition.onDisposition, Transition.deferred, Transition.carried, h]; omega

/-- Marking over years adds up to the total change: two years' marks equal the change from the start. -/
theorem marks_add (c v1 v2 : Int) : (Position.mark ⟨c, v1⟩).1 + (Position.mark ⟨v1, v2⟩).1 = v2 - c := by
  simp [Position.mark]; omega

/-! ## (8): no mark-to-market without the election -/

def methodAllowed (elected similarMethod : Bool) : Bool := elected || !similarMethod

def explain (p : Position) : Finding :=
  ⟨decide (0 ≤ p.mark.1), [⟨s!"Carried {p.carried} cents, marked at {p.value}: {p.mark.1}.", "ITA 10.1(6)"⟩], []⟩

end Canteen.ITA.DerivativesMarkToMarket
