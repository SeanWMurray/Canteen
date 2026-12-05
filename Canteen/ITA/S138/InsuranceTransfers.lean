import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Answer
import Canteen.Core.Date
import Canteen.ITA.S85.TransferToCorporation

/-!
# Insurers' property and business transfers: 138(11.1), (11.3) to (11.94)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-138-11.1-11.94.txt`):

**138(11.1)** For section 47, a life insurance corporation's properties are identical only if both are designated
insurance property of a life business in Canada, or both of another insurance business in Canada. **(11.3)** A
multinational life insurer's or non-resident insurer's property that becomes (or stops being) designated insurance
property is disposed of and reacquired at value at the start of the year, the gain or loss being outside (or inside)
designated insurance property; **(11.31)** not after a 142.5(2) disposition the year before, nor for 20(1)(l), 13(21)
"undepreciated capital cost" A and F(b) and 138(12) "designated insurance property". **(11.4)** A loss from that deemed
disposition (other than of a specified debt obligation) waits until the property is actually disposed of.

**(11.5)** A non-resident insurer that ceases to carry on substantially all of a Canadian insurance business and, within
60 days, transfers substantially all its designated insurance property to a qualified related corporation that takes up
the business, for consideration including shares, the corporation assuming or reinsuring substantially all the
obligations, jointly electing: (e) if the non-share consideration does not exceed the property's cost amounts, the
transfer is at cost amount; otherwise 85(1) applies; (f) non-share consideration costs its value; (g) preferred shares
cost the lesser of value and their share of the proceeds over that consideration, common shares their share of what
remains; (h) both have a year-end just before; (i) the transfer is on the last day for 138(9); (j), (j.1) reserves
deducted and amounts included pass to the transferee; (k) to (k.2) the transferee continues the transferor (specified
debt obligations, 112(5), mark-to-market); (l) the obligations assumed are worth the reserves claimed for them; (m)
reinsurance premiums and commissions only as reasonably needed. **(11.6)** The election is due by the earliest filing
date of the electors. **(11.7)** Without 85(1), the transferee's paid-up capital is ground by (A − B) × C / A, A the
increase, B the cost over non-share consideration, C the class's increase, (b) added back as 84(3), (4), (4.1)
dividends exceed what they would have been. **(11.8)** Depreciable property transferred at less than capital cost keeps
its capital cost, the difference being deemed allowance. **(11.9)** For 84(1)(c.1) and 219(5.2), (5.3), contributed
surplus is reduced by the excess of non-share consideration, paid-up capital increase and contributed surplus increase
over the paid-up capital grind and the property's cost. **(11.94)** A Canadian insurer doing the same (a multinational
life insurer with its designated insurance property, others with the business's property) gets (11.5)(e) to (m) and
(11.7) to (11.9).

**(11.91)** A non-resident insurer beginning (or ceasing to be exempt on) a Canadian insurance business: a year ends
just before, in which it carried on the business and claimed the maximum reserves (so they come back into income), and
its designated insurance property is disposed of and reacquired at value. **(11.92)** On a sale of substantially all of
an insurance business (or a line of it) with the policy obligations assumed: a year-end just before for 138(9) and
designated insurance property, amounts paid or received for the obligations are business amounts, and a vendor of the
whole business ceases to carry it on for section 219. **(11.93)** Property acquired on a debtor's default: not 79.1; the
insurer acquires it at value, disposes of the defaulted claim for that value and reacquires it at nil; no 20(1)(l)
reserve for the claim.

Values, cost amounts, reserves and dates are given.
-/

namespace Canteen.ITA.InsuranceTransfers

open Canteen

/-! ## Identical property, (11.1) -/

inductive Designation where
  | lifeCanada | otherCanada | none
  deriving Repr, DecidableEq, Inhabited

/-- (11.1): two otherwise identical properties are identical for section 47. -/
def identical (a b : Designation) : Bool := a == b && a != .none

/-! ## Change of designation, (11.3), (11.31), (11.4) -/

structure Change where
  designatedNow : Bool
  designatedBefore : Bool
  /-- (11.31)(a): 142.5(2) deemed it disposed of the year before. -/
  markedLastYear : Bool := false
  specifiedDebt : Bool := false
  costAmount : Cents
  value : Cents
  deriving Repr, DecidableEq, Inhabited

structure ChangeResult where
  gain : Cents
  loss : Cents
  /-- (d), (e): whether the gain or loss is from designated insurance property. -/
  designatedGain : Bool
  /-- (11.4): the loss deductible now, and the loss waiting for an actual disposition. -/
  lossNow : Cents
  lossDeferred : Cents
  newCost : Cents
  deriving Repr, DecidableEq

/-- (11.3)(c) to (e), (11.31)(a), (11.4). -/
def change (c : Change) : Option ChangeResult :=
  if c.designatedNow == c.designatedBefore || c.markedLastYear then none
  else
    let loss := c.costAmount - c.value
    some ⟨c.value - c.costAmount, loss, c.designatedBefore, if c.specifiedDebt then loss else 0,
      if c.specifiedDebt then 0 else loss, c.value⟩

/-! ## Transfers to a qualified related corporation, (11.5), (11.6), (11.94) -/

structure ShareClass where
  name : String
  value : Cents
  pucIncrease : Cents := 0
  deriving Repr, DecidableEq, Inhabited

structure Transfer where
  /-- (11.5): a non-resident insurer; (11.94): a Canadian one. -/
  nonResident : Bool := true
  /-- (a): ceased to carry on all or substantially all of the business. -/
  ceased : Answer := .fact true
  /-- (b): transferred all or substantially all the property within 60 days, to a qualified related corporation that
  began the business at once, for consideration including shares. -/
  transferredWithin60 : Answer := .fact true
  qualifiedRelated : Bool := true
  /-- (c): obligations assumed or reinsured within 60 days. -/
  obligationsAssumed : Answer := .fact true
  /-- (d), (11.6): elected, the day filed, and the electors' filing-due dates. -/
  electedOn : Date
  filingDates : List Date
  /-- Total cost amounts and values of the transferred property. -/
  costAmounts : Cents
  value : Cents
  /-- (l): non-share consideration, with the reserves claimed for the assumed obligations. -/
  otherConsideration : Cents := 0
  assumedReserves : Cents := 0
  preferred : List ShareClass := []
  common : List ShareClass := []
  /-- If 85(1) applies: the amount agreed. -/
  agreed : Cents := 0
  contributedSurplusIncrease : Cents := 0
  deriving Repr, Inhabited

def Transfer.earliestFiling (t : Transfer) : Option Date :=
  t.filingDates.foldl (fun acc d => match acc with
    | some a => if a.toDays ≤ d.toDays then some a else some d
    | none => some d) none

/-- (11.6): filed in time. -/
def Transfer.timely (t : Transfer) : Bool :=
  match t.earliestFiling with
  | some d => decide (t.electedOn.toDays ≤ d.toDays)
  | none => false

/-- (11.5)(a) to (d), (11.94)(a) to (d). -/
def Transfer.applies (t : Transfer) : Bool :=
  t.ceased.value && t.transferredWithin60.value && t.qualifiedRelated && !(t.preferred.isEmpty && t.common.isEmpty)
    && t.obligationsAssumed.value && t.timely

/-- (l): the non-share consideration, the assumed obligations counted at their reserves. -/
def Transfer.boot (t : Transfer) : Cents := t.otherConsideration + t.assumedReserves

/-- (e): whether 85(1) is required instead. -/
def Transfer.uses85 (t : Transfer) : Bool := decide (t.costAmounts < t.boot)

/-- The 85(1) facts, where (e) requires it. -/
def Transfer.facts85 (t : Transfer) : TransferToCorporation.Facts :=
  { description := "Transferred insurance property", fairMarketValue := t.value, costAmount := t.costAmounts,
    agreed := t.agreed, boot := [⟨"Non-share consideration", t.boot⟩],
    preferred := t.preferred.map fun c => ⟨c.name, c.value, c.pucIncrease⟩,
    common := t.common.map fun c => ⟨c.name, c.value, c.pucIncrease⟩ }

/-- (e): the transferor's proceeds and the transferee's cost. -/
def Transfer.proceeds (t : Transfer) : Cents :=
  if t.uses85 then TransferToCorporation.electedAmount t.facts85 else t.costAmounts

def preferredTotal (t : Transfer) : Cents := (t.preferred.map (·.value)).sum
def commonTotal (t : Transfer) : Cents := (t.common.map (·.value)).sum

/-- (g)(i): a preferred class's cost. -/
def preferredCost (t : Transfer) (c : ShareClass) : Cents :=
  if preferredTotal t = 0 then 0 else min c.value ((t.proceeds - t.boot) * c.value / preferredTotal t)

/-- (g)(ii): a common class's cost. -/
def commonCost (t : Transfer) (c : ShareClass) : Cents :=
  let a := t.proceeds - (t.boot + (t.preferred.map (preferredCost t)).sum)
  if commonTotal t = 0 then 0 else a * c.value / commonTotal t

/-- (11.7)(a): the grind of a class's paid-up capital (a non-resident transferor, 85(1) not required). -/
def pucGrind (t : Transfer) (c : ShareClass) : Cents :=
  let a := ((t.preferred ++ t.common).map (·.pucIncrease)).sum
  let b := t.proceeds - t.boot
  if t.nonResident && !t.uses85 && a ≠ 0 then (a - b) * c.pucIncrease / a else 0

def totalGrind (t : Transfer) : Cents := ((t.preferred ++ t.common).map (pucGrind t)).sum

/-- (11.7)(b): the later add-back: the lesser of the extra 84(3), (4), (4.1) dividends and the grind. -/
def pucAddBack (extraDividends grind : Cents) : Cents := min extraDividends grind

/-- (11.8): depreciable property transferred below capital cost (85(1) not required): the transferee's capital cost,
and the deemed allowance. -/
def depreciable (nonResident uses85 : Bool) (capitalCost proceeds : Cents) : Option (Cents × Cents) :=
  if nonResident && !uses85 && proceeds < capitalCost then some (capitalCost, capitalCost - proceeds) else none

/-- (11.9): the contributed surplus that counts for 84(1)(c.1) and 219(5.2), (5.3). -/
def contributedSurplus (t : Transfer) : Cents :=
  let a := t.boot + ((t.preferred ++ t.common).map (·.pucIncrease)).sum + t.contributedSurplusIncrease
  let b := totalGrind t + t.proceeds
  t.contributedSurplusIncrease - (a - b)

/-- (e): within the rollover, the transfer is at cost: no gain. -/
theorem atCost (t : Transfer) (h : t.uses85 = false) : t.proceeds = t.costAmounts := by
  simp [Transfer.proceeds, h]

/-- (g)(i): a preferred class never costs more than it is worth. -/
theorem preferredCost_le (t : Transfer) (c : ShareClass) : preferredCost t c ≤ c.value := by
  unfold preferredCost; split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

/-! ## Reserves on the transfer, (11.5)(j), (j.1) -/

/-- (j), (j.1): the reserves deducted and policy amounts included for the year-end that pass to the transferee: its
inclusions next year. -/
def transfereeInclusion (applies : Bool) (reserves : Cents) : Cents := if applies then reserves else 0

/-! ## Starting a Canadian business, (11.91) -/

structure Start where
  /-- (d): the maximum reserves it could have claimed for the deemed year. -/
  maxReserves : Cents
  /-- (d.1): the prescribed 138(4)(b), 12(1)(e.1) amounts deemed included. -/
  prescribedIncluded : Cents := 0
  /-- (e): its designated insurance property, at cost and value. -/
  propertyCost : Cents := 0
  propertyValue : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (11.91): the inclusions in the first year (12(1)(d), (e) on the deemed reserves) and the property's new cost; the
deemed disposition is outside the Canadian computation. -/
def start (s : Start) : Cents × Cents := (s.maxReserves, s.propertyValue)

/-! ## Selling an insurance business, (11.92) -/

/-- (11.92)(d): an amount paid for the obligations (or a commission on it) is a business amount; (e) a vendor of the
whole business has ceased it for section 219. -/
def sale (wholeBusiness : Bool) (paidForObligations : Cents) : Cents × Bool := (paidForObligations, wholeBusiness)

/-! ## Foreclosure, (11.93) -/

structure Foreclosure where
  /-- The defaulted part of the indebtedness: its cost amount. -/
  claimCost : Cents
  /-- The value of the property acquired, immediately before. -/
  propertyValue : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (11.93)(b), (c): the property's cost, the gain and loss on the claim, and the claim's new cost (nil); (e) no
20(1)(l) reserve for it. -/
def foreclose (f : Foreclosure) : Cents × Cents × Cents × Cents :=
  (f.propertyValue, f.propertyValue - f.claimCost, f.claimCost - f.propertyValue, 0)

def reserveAllowed (_foreclosed : Bool) : Bool := !_foreclosed

def explain (t : Transfer) : Finding :=
  ⟨t.applies,
    [⟨if t.applies then s!"Rollover of the insurance business: proceeds and cost {formatCents t.proceeds}."
      else "The conditions of 138(11.5) or (11.94) are not met.", "ITA 138(11.5)(e)"⟩],
    mergeIds t.ceased.judgments (mergeIds t.transferredWithin60.judgments t.obligationsAssumed.judgments)⟩

end Canteen.ITA.InsuranceTransfers
