import Canteen.ITA.S10_1.DerivativesMarkToMarket

/-!
# Paragraphs 87(2)(e.41), (e.42), (g.3), (xx) and 88(1)(g) to (j): derivatives, suspended losses, Part VI.2, insurers
# and mark-to-market shares on an amalgamation or a winding-up

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-87-2-e.41-xx-88-1-g-j.txt`):

**87(2)(e.41)** Where 10.1(6) applied to a predecessor for its last taxation year, each of its eligible derivatives is
deemed reacquired (or reissued or renewed) by the new corporation at its fair market value just before the amalgamation.
**(e.42)** For 10.1(7) (the transition to the election), the new corporation is the same corporation as, and a
continuation of, each predecessor. **(g.3)** For 13(21.2), 18(15) and 40(3.4), applied to property a predecessor disposed
of before the amalgamation, the new corporation is the same corporation as each predecessor (so a suspended loss is not
lost on the amalgamation, and the new corporation's affiliates and events count). **(xx)** For Part VI.2, it is the same
corporation as each predecessor. 88(1)(e.2) applies (e.42), (g.3) and (xx) to an 88(1) winding-up, the parent in place
of the new corporation.

**88(1)(g)** Where the subsidiary was an insurance corporation, (i) the parent is the same corporation as the
subsidiary for the insurance provisions (12(1)(d), (e), (e.1), (i), (s), 12.5(8), 20(1)(l), (l.1), (p), (jj), 20(7)(c),
20(22), 20.4(4), 138, 138.1, 140, 142, 148 and Part XII.3); and (ii) for 138(9) gross investment revenue and the gains
and losses on insurance property, each has an extra taxation year ending just before the transfer, the property is
deemed transferred on the last day of that year, and the parent continues the subsidiary for it afterwards. **(h)** For
112(5) to (5.2), (5.4) and "mark-to-market property" (142.2(1)), the parent is the same corporation as the subsidiary
for each property distributed to it. **(i)** For 142.5(2), and **(j)** for 10.1(6), the subsidiary's year is deemed to
end just before the property (an eligible derivative, for (j)) is distributed to or assumed by the parent.

Values may be negative (a liability), so they are integers, as in `DerivativesMarkToMarket`. Whether the predecessor
was subject to a loss restriction event on the amalgamation, and the holding periods and dividends, are given.
-/

namespace Canteen.ITA.ContinuityDeemings

open Canteen Canteen.ITA DerivativesMarkToMarket

/-! ## Which corporation continues which -/

inductive Reorg where
  | amalgamation
  /-- A winding-up to which 88(1) applies. -/
  | windingUp
  deriving Repr, DecidableEq, Inhabited

inductive Purpose where
  /-- 10.1(7): the transition to the mark-to-market election. -/
  | derivativeTransition
  /-- 13(21.2), 18(15), 40(3.4): losses suspended on property disposed of before the amalgamation or winding-up. -/
  | suspendedLosses
  /-- Part VI.2. -/
  | partVI_2
  /-- 88(1)(g)(i): the insurance provisions. -/
  | insurance
  /-- 88(1)(h): 112(5) to (5.2), (5.4) and "mark-to-market property", for each property distributed. -/
  | markToMarketShares
  deriving Repr, DecidableEq, Inhabited

/-- The paragraph deeming the new corporation (or the parent) the same corporation as, and a continuation of, the
predecessor (or the subsidiary) for the purpose, if these paragraphs do; `insurer`: the subsidiary was an insurance
corporation. -/
def continuation (r : Reorg) (p : Purpose) (insurer : Bool := false) : Option String :=
  match r, p with
  | .amalgamation, .derivativeTransition => some "ITA 87(2)(e.42)"
  | .amalgamation, .suspendedLosses => some "ITA 87(2)(g.3)"
  | .amalgamation, .partVI_2 => some "ITA 87(2)(xx)"
  | .windingUp, .derivativeTransition => some "ITA 88(1)(e.2); 87(2)(e.42)"
  | .windingUp, .suspendedLosses => some "ITA 88(1)(e.2); 87(2)(g.3)"
  | .windingUp, .partVI_2 => some "ITA 88(1)(e.2); 87(2)(xx)"
  | .windingUp, .insurance => if insurer then some "ITA 88(1)(g)(i)" else none
  | .windingUp, .markToMarketShares => some "ITA 88(1)(h)"
  | .amalgamation, _ => none

/-! ## Eligible derivatives, 87(2)(e.41), (e.42), 88(1)(j) -/

/-- 87(2)(e.41): where 10.1(6) applied to the predecessor for its last year, the new corporation carries each eligible
derivative at its value just before the amalgamation (the predecessor having marked it then). -/
def newCarried (applied : Bool) (p : Position) : Option Int := if applied then some p.value else none

/-- 88(1)(j): the subsidiary marks an eligible derivative at its value just before it is distributed to (or assumed by)
the parent, its year being deemed to end then; the parent carries it at that value. -/
def windUpMark (p : Position) (valueBefore : Int) : Int × Int := Position.mark { p with value := valueBefore }

/-- 87(2)(e.42): the predecessor's deferred 10.1(7) amount is the new corporation's, realized on its actual disposition. -/
def inheritedOnDisposition (t : Transition) (proceeds : Int) : Int := t.onDisposition proceeds

/-! ## Suspended losses, 87(2)(g.3) -/

structure Suspended where
  /-- The predecessor's loss suspended by 13(21.2), 18(15) or 40(3.4). -/
  loss : Cents
  /-- The predecessor is subject to a loss restriction event on the amalgamation (a release time:
  40(3.4)(b)(iii) and the like). -/
  lossRestrictionEvent : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- What the new corporation keeps suspended, as the same corporation. -/
def Suspended.continued (s : Suspended) : Cents := if s.lossRestrictionEvent then 0 else s.loss

/-- What is released to the predecessor just before a loss restriction event. -/
def Suspended.released (s : Suspended) : Cents := if s.lossRestrictionEvent then s.loss else 0

/-! ## Insurers, 88(1)(g)(ii) -/

/-- 88(1)(g)(ii)(A): the extra taxation years ending just before the transfer, for 138(9) and insurance property gains. -/
def insurerExtraYears (insurer : Bool) : List String := if insurer then ["the subsidiary", "the parent"] else []

/-! ## Mark-to-market shares and the 112(5.2) adjustment, 88(1)(h) -/

structure DistributedShare where
  /-- Days held by the subsidiary before the distribution, and by the parent after. -/
  subsidiaryDays : Nat
  parentDays : Nat
  /-- Dividends received on it by the subsidiary, and by the parent. -/
  subsidiaryDividends : Cents
  parentDividends : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 88(1)(h): the days the parent is treated as having held the share. -/
def DistributedShare.heldDays (s : DistributedShare) : Nat := s.subsidiaryDays + s.parentDays

/-- 88(1)(h): the dividends the parent is treated as having received on it, for 112(5.2). -/
def DistributedShare.dividends (s : DistributedShare) : Cents := s.subsidiaryDividends + s.parentDividends

/-- 112(5)(b), with 88(1)(h): held less than 365 days. -/
def DistributedShare.shortHeld (s : DistributedShare) : Bool := decide (s.heldDays < 365)

def explain (s : Suspended) : Finding :=
  let c := formatCents
  ⟨s.continued > 0, [
    if s.lossRestrictionEvent then
      ⟨s!"The predecessor is subject to a loss restriction event on the amalgamation: its suspended loss of {c s.loss} is released to it just before.", "ITA 40(3.4)(b)(iii)"⟩
    else
      ⟨s!"The new corporation is the same corporation as the predecessor: the suspended loss of {c s.loss} continues.", "ITA 87(2)(g.3)"⟩], []⟩

/-! ## Truths -/

/-- An amalgamation continues the predecessor for the 10.1(7) transition, suspended losses and Part VI.2. -/
theorem amalgamation_continues :
    (continuation .amalgamation .derivativeTransition).isSome ∧ (continuation .amalgamation .suspendedLosses).isSome ∧
      (continuation .amalgamation .partVI_2).isSome := ⟨rfl, rfl, rfl⟩

/-- 88(1)(g): only an insurer's winding-up continues it for the insurance provisions. -/
theorem insurer_only : continuation .windingUp .insurance false = none := rfl

/-- 87(2)(e.41): the predecessor's last mark and the new corporation's marks from then add up to the whole change:
nothing is taxed twice or lost. -/
theorem no_gain_lost (p : Position) (later : Int) :
    (Position.mark p).1 + (Position.mark ⟨(newCarried true p).getD 0, later⟩).1 = later - p.carried := by
  simp [newCarried, Position.mark]; omega

/-- 88(1)(j): the subsidiary's mark and the parent's later mark add up to the whole change. -/
theorem wind_up_adds (p : Position) (before later : Int) :
    (windUpMark p before).1 + (Position.mark ⟨(windUpMark p before).2, later⟩).1 = later - p.carried := by
  simp [windUpMark, Position.mark]; omega

/-- 87(2)(g.3): the suspended loss is either continued or released, never lost or doubled. -/
theorem loss_kept (s : Suspended) : s.continued + s.released = s.loss := by
  unfold Suspended.continued Suspended.released; cases s.lossRestrictionEvent <;> simp

/-- 88(1)(h): the subsidiary's holding counts, so the parent's own days never decide the 365-day test alone. -/
theorem held_counts (s : DistributedShare) : s.parentDays ≤ s.heldDays := Nat.le_add_left _ _

/-- `explain` concludes that a loss continues exactly when it does. -/
theorem explain_sound (s : Suspended) : (explain s).conclusion = decide (s.continued > 0) := rfl

end Canteen.ITA.ContinuityDeemings
