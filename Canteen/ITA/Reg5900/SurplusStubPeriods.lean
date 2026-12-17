import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S91.FapiTiming

/-!
# Foreign mergers and FAPI stub periods in the surplus computations: Regulations 5907(8)(a), (b) and (8.1)

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-5907-8-8.1.txt`):

**5907(8)** For computing the amounts in section 5907, (a) the first taxation year of a foreign affiliate formed on a
foreign merger (87(8.1)) begins at the time of the merger, and a predecessor's year that would otherwise end after that
time ends immediately before it; and (b) where 91(1.2) applies at a particular time to a foreign affiliate, the amounts
are computed, for attributed amounts for the stub period, as if the affiliate's year that would have included the
particular time ended at the stub-period end time, and all transactions or events giving rise to attributed amounts that
occurred at the particular time occurred at the stub-period end time.

**(8.1)** *Attributed amounts* for a stub period are (a) the affiliate's income, gains or losses for the stub period
relevant to the section 91 inclusions and deductions, (b) any other part of its capital gain or loss from disposing, in
the stub period or at the particular time, of property that is not excluded property, and (c) income or profits tax paid
to a country on (a) or (b). The *stub period* ends at the stub-period end time and begins immediately after the later of
the last earlier time 91(1.2) applied and the end of the affiliate's last taxation year before the particular time. The
*stub-period end time* is immediately before the particular time.

Times are counted in ticks, as in `FapiTiming`; the character of each amount is given.
-/

namespace Canteen.ITA.SurplusStubPeriods

open Canteen Canteen.ITA

/-- (8)(a): the predecessor's year ends just before a foreign merger, and the new affiliate's first year starts at it. -/
def mergerYears (mergerTime : Nat) : Nat × Nat := (mergerTime - 1, mergerTime)

/-- (8.1) "stub period": from just after the later of the last earlier 91(1.2) time and the last year end, to just
before the particular time. -/
def stubPeriod (particular lastYearEnd : Nat) (lastApplied : Option Nat) : Nat × Nat :=
  (max lastYearEnd (lastApplied.getD 0) + 1, particular - 1)

/-- The character of an amount of the affiliate. -/
inductive Kind where
  /-- (8.1)(a): relevant to section 91 (FAPI and its deductions). -/
  | fapiRelevant
  /-- (8.1)(b): another part of a capital gain or loss, on property that is (or is not) excluded property. -/
  | capitalGain (excludedProperty : Bool)
  /-- (8.1)(c): income or profits tax on an attributed amount (or not). -/
  | foreignTax (onAttributed : Bool)
  /-- Anything else (active business earnings, for instance). -/
  | other
  deriving Repr, DecidableEq

structure Amount where
  kind : Kind
  /-- When it arises. -/
  time : Nat
  amount : Cents
  deriving Repr, DecidableEq

/-- (8.1) "attributed amounts": arising in the stub period or at the particular time (which 91(1.2)(b) moves into
it). -/
def Amount.attributed (a : Amount) (start particular : Nat) : Bool :=
  let inStub := decide (start ≤ a.time) && decide (a.time < particular)
  match a.kind with
  | .fapiRelevant => inStub || a.time == particular
  | .capitalGain ex => !ex && (inStub || a.time == particular)
  | .foreignTax on => on && (inStub || a.time == particular)
  | .other => false

/-- (8)(b): when the surplus computations treat the amount as arising, and the year end it falls in. With 91(1.2)
applying at `particular`, an attributed amount at the particular time moves to the stub-period end time, and falls in
the year ending there; everything else keeps its time and the ordinary year end. -/
def Amount.placed (a : Amount) (applies : Bool) (start particular yearEnd : Nat) : Nat × Nat :=
  if applies && a.attributed start particular then
    (if a.time == particular then particular - 1 else a.time, particular - 1)
  else (a.time, yearEnd)

/-- Whether 91(1.2) applies, from `FapiTiming`. -/
def applies (wouldInclude : Bool) (e : FapiTiming.Event) : Bool := FapiTiming.stubPeriod wouldInclude e

/-- The attributed amounts of a list, for the stub period. -/
def attributedTotal (as : List Amount) (start particular : Nat) : Cents :=
  ((as.filter (·.attributed start particular)).map (·.amount)).sum

def explain (as : List Amount) (start particular : Nat) : Finding :=
  ⟨decide (attributedTotal as start particular > 0), [
    ⟨s!"Attributed amounts for the stub period: {formatCents (attributedTotal as start particular)}.",
      "ITR 5907(8)(b), (8.1)"⟩], []⟩

/-! ## Truths -/

/-- Without 91(1.2), nothing moves. -/
theorem no_move (a : Amount) (s p y : Nat) : a.placed false s p y = (a.time, y) := by simp [Amount.placed]

/-- Active business amounts are never attributed amounts. -/
theorem other_not (t m s p : Nat) : (Amount.attributed ⟨.other, t, m⟩ s p) = false := rfl

/-- Gains on excluded property are never attributed amounts. -/
theorem excluded_not (t m s p : Nat) : (Amount.attributed ⟨.capitalGain true, t, m⟩ s p) = false := rfl

/-- A placed attributed amount always falls in the year ending at the stub-period end time. -/
theorem in_stub_year (a : Amount) (s p y : Nat) (h : a.attributed s p = true) : (a.placed true s p y).2 = p - 1 := by
  simp [Amount.placed, h]

/-- The stub period never starts before the last year end. -/
theorem after_year_end (p e : Nat) (l : Option Nat) : e < (stubPeriod p e l).1 := by
  simp only [stubPeriod]; omega

/-- With no inclusion, 91(1.2) never applies. -/
theorem needs_inclusion (e : FapiTiming.Event) : applies false e = false := FapiTiming.needs_inclusion e

/-- `explain` concludes whether there are attributed amounts. -/
theorem explain_sound (as : List Amount) (s p : Nat) :
    (explain as s p).conclusion = decide (attributedTotal as s p > 0) := rfl

end Canteen.ITA.SurplusStubPeriods
