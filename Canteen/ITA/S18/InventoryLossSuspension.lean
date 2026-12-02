import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 18(13) to (16): suspended losses on money lenders' and adventurers' property

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-18-13-16.txt`):

**18(13)** Subsection (15) applies where a taxpayer (not an insurer) whose ordinary business includes lending money
disposes of a share or debt used or held in that business, not capital property (and not a disposition in 54
"superficial loss" (c) to (g)), and within 30 days before or after it, it or an affiliated person acquires the same or
an identical property, still owned at the end of that period. **(14)** Likewise for inventory of an adventure or concern
in the nature of trade (other than the listed deemed dispositions). **(15)** The loss is nil, and is instead a loss at the
first of: (i) the start of a 30-day period throughout which neither it nor an affiliated person owns the substituted (or
an identical, recently acquired) property, (ii) an emigration or 149(10) deemed disposition, (iii) just before a loss
restriction event, or (iv) the start of a winding-up (other than under 88(1)). **(16)** A right to acquire property
(other than as security) is identical to it.

Which conditions hold, and the release event, are facts; the loss is given.
-/

namespace Canteen.ITA.InventoryLossSuspension

inductive Kind where
  /-- (13): a share or debt in a money-lending business, not capital property, the transferor not an insurer, and the
  disposition not one of 54 "superficial loss" (c) to (g). -/
  | moneyLender
  /-- (14): inventory of an adventure in the nature of trade, not one of the listed deemed dispositions. -/
  | adventure
  | other
  deriving Repr, DecidableEq, Inhabited

inductive Release where
  /-- (15)(b)(i): 30 days without the substituted property in the group. -/
  | thirtyDaysClear
  /-- (ii): an emigration (128.1) or 149(10) deemed disposition. -/
  | deemedDisposition
  /-- (iii): just before a loss restriction event. -/
  | lossRestriction
  /-- (iv): the start of a winding-up (not under 88(1)). -/
  | windingUp
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  kind : Kind
  loss : Cents
  /-- (13)(g), (h), (14)(d), (e), (16): the same or an identical property (or a right to it) acquired within the 61 days by
  the transferor or an affiliated person, and owned at the end. -/
  substituted : Bool
  /-- The first release event so far, if any. -/
  released : Option Release := none
  deriving Repr, DecidableEq, Inhabited

/-- 18(13), (14): subsection (15) applies. -/
def applies (f : Facts) : Bool := f.kind != .other && f.substituted

/-- 18(15)(a): the loss allowed on the disposition. -/
def lossNow (f : Facts) : Cents := if applies f then 0 else f.loss

/-- 18(15)(b): the suspended loss, recognized at the release event. -/
def suspended (f : Facts) : Cents := if applies f && f.released.isNone then f.loss else 0

/-- The loss recognized at the release event. -/
def lossReleased (f : Facts) : Cents := if applies f && f.released.isSome then f.loss else 0

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨applies f, [⟨if applies f then s!"The {c f.loss} loss is suspended" ++
      (match f.released with | some _ => " and now released." | none => " until a release event.")
    else s!"The {c f.loss} loss is allowed.", "ITA 18(13)-(15)"⟩], []⟩

/-! ## Truths -/

/-- The loss is never lost: allowed now, suspended, or released. -/
theorem conserved (f : Facts) : lossNow f + suspended f + lossReleased f = f.loss := by
  unfold lossNow suspended lossReleased
  cases h : applies f <;> cases f.released <;> simp

/-- Without a substituted property, the loss is allowed at once. -/
theorem no_substitute (f : Facts) (h : f.substituted = false) : lossNow f = f.loss := by
  simp [lossNow, applies, h]

/-- Capital property and other dispositions are outside (54 "superficial loss" covers them). -/
theorem other_outside (f : Facts) (h : f.kind = .other) : lossNow f = f.loss := by simp [lossNow, applies, h]

end Canteen.ITA.InventoryLossSuspension
