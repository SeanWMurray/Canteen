import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Deferred profit sharing plans: limits, deductions, receipts and transfers (147(5.1), (8), (10) to (10.2), (19) to (22))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-147-dpsp.txt`):

**147(5.1)** For each beneficiary and employer in a year, (a) DPSP pension credits from the employer may not exceed the
lesser of half the money purchase limit and 18% of compensation from the employer; (b) those from the employer and
non-arm's-length employers, half the money purchase limit; and (c) pension adjustments from them, the lesser of the
money purchase limit and 18% of compensation from them. **(8)** The employer deducts contributions paid in the year or
within 120 days after it under the plan's terms and not deducted before. **(10)** A beneficiary includes in income what
is received from the trustee, less the amounts under (10.1) to (12). **(10.1)** On a single payment on withdrawal,
retirement or death that includes shares of a contributing employer (or a non-arm's-length corporation), a resident
beneficiary may elect to exclude the shares' value over their cost amount to the plan; **(10.2)** the trustee is then
deemed to dispose of the shares at that cost amount, which becomes the beneficiary's cost, spread by value.
**(19)**, **(20)** A lump sum (not periodic) that would be income, transferred directly for an employee or former
employee, or a spouse entitled on death or breakdown, to an RPP, the individual's RRSP or RRIF, a DPSP expected to have at
least five beneficiaries, or for an advanced life deferred annuity, is not income and not deductible. **(21)** Other
transfers to an RPP, RRSP or DPSP make the plan revocable unless deductible under 60(j) or (j.2). **(22)** If the
beneficiary's credits break (5.1) in the year, the part of a transfer from that year's allocations and their earnings is
not a (19) transfer unless the Minister says otherwise.

Pension credits, pension adjustments, compensation and the money purchase limit are given; 147(11) and (12) amounts are
given as other offsets.
-/

namespace Canteen.ITA.DeferredProfitSharing

open Canteen

/-- 147(5.1): the beneficiary's figures for the year in respect of an employer. -/
structure Limits where
  credits : Cents
  /-- Credits from the employer and non-arm's-length employers. -/
  groupCredits : Cents
  /-- Pension adjustments from the group, and compensation from the employer and from the group. -/
  groupPa : Cents
  compensation : Cents
  groupCompensation : Cents
  moneyPurchaseLimit : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 147(5.1)(a) to (c). -/
def withinLimits (l : Limits) : Bool :=
  decide (l.credits ≤ min (l.moneyPurchaseLimit / 2) (l.compensation * 18 / 100)) &&
    decide (l.groupCredits ≤ l.moneyPurchaseLimit / 2) &&
    decide (l.groupPa ≤ min l.moneyPurchaseLimit (l.groupCompensation * 18 / 100))

/-- 147(8): the employer's deduction for a contribution. -/
def employerDeduction (paid : Cents) (inTermsWithin120Days deductedBefore : Bool) : Cents :=
  if inTermsWithin120Days && !deductedBefore then paid else 0

/-- A single payment including employer shares. -/
structure SharePayment where
  fmv : Cents
  /-- The shares' cost amount to the plan. -/
  costAmount : Cents
  /-- On withdrawal, retirement or death, to a resident beneficiary, with the prescribed election. -/
  elected : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- 147(10.1). -/
def excluded (s : SharePayment) : Cents := if s.elected then s.fmv - s.costAmount else 0

/-- 147(10): the beneficiary's inclusion. -/
def inclusion (received otherOffsets : Cents) (shares : Option SharePayment) : Cents :=
  received - ((shares.map excluded).getD 0 + otherOffsets)

/-- 147(10.2)(b), (c): one share's cost, A × B / C. -/
def shareCost (totalCost shareFmv allFmv : Cents) : Cents := if allFmv = 0 then 0 else totalCost * shareFmv / allFmv

inductive Dest where
  | rpp | rrsp | rrif | dpsp (fiveBeneficiaries : Bool) | alda | other
  deriving Repr, DecidableEq, Inhabited

/-- A transfer out of the plan. -/
structure Transfer where
  amount : Cents
  dest : Dest
  periodic : Bool := false
  /-- The employee, or a spouse entitled on death or breakdown. -/
  eligiblePerson : Bool := true
  direct : Bool := true
  /-- The part from this year's allocations (and their earnings) in a year (5.1) was broken. -/
  tainted : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Dest.allowed : Dest → Bool
  | .rpp | .rrsp | .rrif | .alda => true
  | .dpsp five => five
  | .other => false

/-- 147(19), (20), (22): the part transferred in accordance (not income). -/
def sheltered (t : Transfer) : Cents :=
  if !t.periodic && t.eligiblePerson && t.direct && t.dest.allowed then t.amount - t.tainted else 0

def explain (t : Transfer) : Finding :=
  let c := formatCents
  ⟨sheltered t = t.amount,
    [⟨s!"Transferred in accordance: {c (sheltered t)} of {c t.amount}.", "ITA 147(19), (20), (22)"⟩],
    ["the plan's allocations and limits", "the recipient plan", "the beneficiary's entitlement"]⟩

/-! ## Truths -/

/-- A beneficiary's credits within the limits are at most half the money purchase limit. -/
theorem credits_half (l : Limits) (h : withinLimits l = true) : l.credits ≤ l.moneyPurchaseLimit / 2 := by
  simp [withinLimits] at h; exact Nat.le_trans h.1.1 (Nat.min_le_left _ _)

/-- The election never excludes more than the shares' value. -/
theorem excluded_le (s : SharePayment) : excluded s ≤ s.fmv := by
  unfold excluded; split
  · exact Nat.sub_le _ _
  · exact Nat.zero_le _

/-- The inclusion never exceeds what was received. -/
theorem inclusion_le (r o : Cents) (s : Option SharePayment) : inclusion r o s ≤ r := Nat.sub_le _ _

/-- Periodic payments are never transferred in accordance. -/
theorem periodic_not (t : Transfer) (h : t.periodic = true) : sheltered t = 0 := by simp [sheltered, h]

/-- The tainted part is never sheltered. -/
theorem tainted_out (t : Transfer) : sheltered t ≤ t.amount - t.tainted := by
  unfold sheltered; split
  · exact Nat.le_refl _
  · exact Nat.zero_le _

/-- A small DPSP cannot receive a transfer. -/
theorem small_dpsp (t : Transfer) (h : t.dest = .dpsp false) : sheltered t = 0 := by
  simp [sheltered, h, Dest.allowed]

/-- `explain` concludes the whole transfer is sheltered exactly when it is. -/
theorem explain_sound (t : Transfer) : (explain t).conclusion = decide (sheltered t = t.amount) := rfl

end Canteen.ITA.DeferredProfitSharing
