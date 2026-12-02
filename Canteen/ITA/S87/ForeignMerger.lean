import Canteen.Core.Answer
import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 87(8) to (8.2) and (10): foreign mergers, and new shares deemed listed

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-87-8-8.2-10.txt`):

**87(8.1)** A *foreign merger* combines two or more non-resident corporations into one non-resident corporation (not by
a winding-up) so that all or substantially all of (a) their property and (b) their liabilities become the new
corporation's, and (c) their shares (other than those held by predecessors) are exchanged for, or become, shares of the
new corporation or of a non-resident parent controlling it immediately after. **(8.2)** An absorptive merger, in which a
survivor continues and the others cease to exist, is treated as such a merger forming the survivor. **(8)** On a foreign
merger, a taxpayer whose predecessor shares (or options) are exchanged for or become shares (or options) of the new or
parent corporation is treated as under 87(4) (and (5)): it disposes of them at their adjusted cost base and acquires the
new ones at that cost, unless it elects out in its return (and subject to 95(2), for affiliates).

**87(10)** A share of a new public corporation issued for a listed share of a predecessor, and redeemed, acquired or
cancelled within 60 days, is deemed listed until then (for 116(6), the qualified investment definitions and "taxable
Canadian property").

The "all or substantially all" tests are facts or judgment calls; adjusted cost bases and values are given.
-/

namespace Canteen.ITA.ForeignMerger

structure Merger where
  /-- Two or more non-resident corporations combining into one non-resident corporation, not by a winding-up (or an
  absorptive merger, (8.2)). -/
  nonResidentCombination : Bool := true
  /-- (8.1)(a), (b), (c): all or substantially all the property, liabilities and shares. -/
  property : Answer := .fact true
  liabilities : Answer := .fact true
  shares : Answer := .fact true
  deriving Repr, Inhabited

/-- 87(8.1), (8.2): a foreign merger. -/
def Merger.foreign (m : Merger) : Bool :=
  m.nonResidentCombination && m.property.value && m.liabilities.value && m.shares.value

/-- A shareholder's exchange on the merger. -/
structure Holder where
  adjustedCostBase : Cents
  valueReceived : Cents
  /-- Only shares (or options) of the new or parent corporation received. -/
  onlyShares : Bool := true
  /-- 87(8): elects out in its return. -/
  electsOut : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 87(8), (4): the rollover applies. -/
def rolls (m : Merger) (h : Holder) : Bool := m.foreign && h.onlyShares && !h.electsOut

/-- The holder's proceeds: the adjusted cost base under the rollover, otherwise the value received. -/
def proceeds (m : Merger) (h : Holder) : Cents := if rolls m h then h.adjustedCostBase else h.valueReceived

/-- The holder's gain. -/
def gain (m : Merger) (h : Holder) : Cents := proceeds m h - h.adjustedCostBase

/-- The cost of the new shares. -/
def newCost (m : Merger) (h : Holder) : Cents := proceeds m h

/-- 87(10): the new share is deemed listed `days` after the amalgamation, if redeemed within 60 days of it and the old
share was listed. -/
def deemedListed (publicNew oldListed : Bool) (redeemedWithin : Nat) : Bool :=
  publicNew && oldListed && decide (redeemedWithin ≤ 60)

def judgments (m : Merger) : List String :=
  mergeIds m.property.judgments (mergeIds m.liabilities.judgments m.shares.judgments)

def explain (m : Merger) (h : Holder) : Finding :=
  let c := formatCents
  ⟨rolls m h, [⟨if rolls m h then s!"A foreign merger: the shares roll over at their adjusted cost base, {c h.adjustedCostBase}."
    else s!"No rollover: proceeds of {c (proceeds m h)}.", "ITA 87(8), (8.1), (4)"⟩], judgments m⟩

/-! ## Truths -/

/-- 87(8): the rollover leaves no gain and carries the cost. -/
theorem no_gain (m : Merger) (h : Holder) (hr : rolls m h = true) : gain m h = 0 ∧ newCost m h = h.adjustedCostBase := by
  simp [gain, newCost, proceeds, hr]

/-- 87(8): electing out, the holder is taxed on the value received. -/
theorem elect_out (m : Merger) (h : Holder) (he : h.electsOut = true) : proceeds m h = h.valueReceived := by
  simp [proceeds, rolls, he]

/-- 87(8.1)(a): without all or substantially all the property, no foreign merger. -/
theorem needs_property (m : Merger) (h : m.property.value = false) : m.foreign = false := by simp [Merger.foreign, h]

end Canteen.ITA.ForeignMerger
