import Canteen.Core.Date
import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Resource property bought shortly before a loss restriction event: 66(11.4), (11.5)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-66-11.4-11.5.txt`):

**66(11.4)** If (a) a taxpayer is subject to a loss restriction event, (b) in the 12 months ending immediately before
it, the taxpayer (or a partnership of which it was a majority-interest partner, or a trust of which it was a
majority-interest beneficiary) acquired a Canadian or foreign resource property that it, or a person that would be
affiliated with the taxpayer (251.1 read without its "controlled" definition), had not held throughout the period from
just before those 12 months to the acquisition, and (c) just before those 12 months the acquirer was not (or would not
be, if a corporation) a principal-business corporation, then for 66(4), 66.2, 66.21 and 66.4 (other than as they apply
for 66.7) the property is deemed not acquired before the event; but if it was disposed of before the event and not
reacquired, it is deemed acquired immediately before that disposition. **(11.5)** A taxpayer formed in those 12 months
is deemed to have existed, and been affiliated with every person it was affiliated with (other than through a 251(5)(b)
right) from its formation to the event, since just before the period began.

The dates, the holding history (with (11.5)'s deemed existence and affiliation applied) and the principal-business
status are given. The 12 months are counted back to the same day of the previous year. The pools and their
successor rules are `ExplorationRules` and `SuccessorPools`; the loss restriction event is `LossRestrictionEvent`.
-/

namespace Canteen.ITA.ResourceControlTiming

open Canteen

structure Property where
  description : String
  cost : Cents
  acquired : Date
  /-- Held by the acquirer or an affiliated person (as (11.5) deems) throughout the period from just before the 12
  months to the acquisition. -/
  heldByAffiliate : Bool := false
  /-- Disposed of before the event and not reacquired, and when. -/
  disposed : Option Date := none
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  /-- (a): the loss restriction event. -/
  event : Date
  properties : List Property
  /-- (c): the acquirer was a principal-business corporation (or would have been) just before the 12 months. -/
  principalBusinessBefore : Bool := false
  deriving Repr, Inhabited

/-- The start of the 12 months. -/
def periodStart (f : Facts) : Date := { f.event with year := f.event.year - 1 }

/-- (b): acquired in the 12 months before the event. -/
def inPeriod (f : Facts) (p : Property) : Bool :=
  !(p.acquired.before (periodStart f)) && p.acquired.before f.event

/-- (11.4) applies to the property. -/
def caught (f : Facts) (p : Property) : Bool := inPeriod f p && !p.heldByAffiliate && !f.principalBusinessBefore

inductive Timing where
  /-- Acquired when it was, before the event. -/
  | asAcquired (d : Date)
  /-- Deemed not acquired before the event: it enters the pools at the event. -/
  | atEvent
  /-- Disposed of before the event: deemed acquired immediately before the disposition. -/
  | beforeDisposition (d : Date)
  deriving Repr, DecidableEq, Inhabited

/-- When the property is acquired for 66(4), 66.2, 66.21 and 66.4. -/
def timing (f : Facts) (p : Property) : Timing :=
  if caught f p then
    match p.disposed with
    | some d => .beforeDisposition d
    | none => .atEvent
  else .asAcquired p.acquired

/-- The cost added to the resource pools only at the event. -/
def deferredCost (f : Facts) : Cents := ((f.properties.filter fun p => timing f p == .atEvent).map (·.cost)).sum

/-- The cost in the pools before the event. -/
def preEventCost (f : Facts) : Cents := ((f.properties.filter fun p => timing f p != .atEvent).map (·.cost)).sum

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨deferredCost f > 0, [
    ⟨s!"Of the resource properties, {c (deferredCost f)} of cost bought in the 12 months before the loss " ++
      s!"restriction event of {f.event.toIso} is deemed acquired only at the event; {c (preEventCost f)} counts " ++
      "before it.",
      "ITA 66(11.4), (11.5)"⟩], []⟩

/-! ## Truths -/

/-- A principal-business corporation's acquisitions keep their dates. -/
theorem principal_business_exempt (f : Facts) (p : Property) (h : f.principalBusinessBefore = true) :
    timing f p = .asAcquired p.acquired := by
  simp [timing, caught, h]

/-- Property an affiliate held throughout keeps its date. -/
theorem affiliate_exempt (f : Facts) (p : Property) (h : p.heldByAffiliate = true) :
    timing f p = .asAcquired p.acquired := by
  simp [timing, caught, h]

end Canteen.ITA.ResourceControlTiming
