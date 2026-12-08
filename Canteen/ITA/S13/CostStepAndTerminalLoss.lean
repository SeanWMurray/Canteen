import Canteen.ITA.S13.ChangeOfUse
import Canteen.ITA.S111.LossRestriction

/-!
# Depreciable property: the transferor's cost kept on a related purchase below it, the capital cost after an
# acquisition of control, and terminal losses denied: 13(7)(e)(iii), 13(7)(f), 20(16.1)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-13-7-e-f-20-16-16.1.txt`):

**13(7)(e)(iii)** Where depreciable property (held as capital property) is acquired from a person not at arm's length
for less than that person's cost or capital cost, the acquirer's capital cost is deemed to be the transferor's, and the
difference is deemed to have been allowed to it as capital cost allowance in earlier years: the recapture the
transferor would have faced follows the property. **13(7)(f)** Depreciable property deemed disposed of and reacquired
under 111(4)(e) on an acquisition of control is reacquired at its capital cost plus 1/2 of the deemed proceeds over that
cost.

**20(16)** A class with a positive balance and no property left gives a terminal loss, and no allowance. **20(16.1)**
But not (a) for a passenger vehicle over the 7307(1) amount; (b) for a year in respect of a former franchise,
concession or licence the taxpayer is deemed by 13(4.3)(a) or (b) to own, if within 24 months after it last owned it
the taxpayer or a person not at arm's length acquires a similar property for the same fixed place and one of them owns
such a property at the end of the year; or (c) for Class 14.1 property, unless the taxpayer has ceased to carry on the
business to which the class relates.

The costs, proceeds and the 13(7)(e)(i) or (ii) facts are given as in `ChangeOfUse`; the 111(4)(e) designation is
`LossRestriction`'s. The fixed-place franchise election itself (13(4.2), (4.3)) is in `CcaAcquisitions`, and the
vehicles of 20(16.1)(a) in `VehicleDisposition`.
-/

namespace Canteen.ITA.CostStepAndTerminalLoss

open Canteen Canteen.ITA

/-! ## Related purchases below the transferor's cost, 13(7)(e)(iii) -/

/-- 13(7)(e): the acquirer's capital cost, (iii) where the price is below the transferor's cost. -/
def capitalCost (t : ChangeOfUse.Transfer) : Cents :=
  if t.cost < t.transferorCost then t.transferorCost else t.capitalCost

/-- 13(7)(e)(iii): the capital cost allowance deemed allowed in earlier years. -/
def deemedAllowed (t : ChangeOfUse.Transfer) : Cents := t.transferorCost - t.cost

/-- The amount the acquirer adds to its undepreciated capital cost: the capital cost less the deemed allowance. -/
def uccAddition (t : ChangeOfUse.Transfer) : Cents := capitalCost t - deemedAllowed t

/-- Recapture on a later sale for given proceeds, the property alone in its class with no allowance claimed since:
the lesser of the proceeds and the capital cost, over the UCC. -/
def laterRecapture (t : ChangeOfUse.Transfer) (proceeds : Cents) : Cents :=
  min proceeds (capitalCost t) - uccAddition t

/-! ## The acquisition of control bump, 13(7)(f) -/

/-- 13(7)(f): the capital cost on the reacquisition, for a depreciable property designated under 111(4)(e). -/
def bumpedCapitalCost (p : LossRestriction.CapitalProperty) : Option Cents :=
  if p.depreciable then p.deemedProceeds.map (fun x => p.acb + (x - p.acb) / 2) else none

/-! ## Terminal losses, 20(16), (16.1) -/

structure ClassEnd where
  /-- 20(16)(a): the excess of the additions over the deductions, at the end of the year. -/
  excess : Cents
  /-- 20(16)(b): no property of the class is left. -/
  empty : Bool := true
  /-- (16.1)(a): a passenger vehicle over the 7307(1) amount. -/
  vehicleOverLimit : Bool := false
  /-- (16.1)(b): a former property deemed owned under 13(4.3)(a) or (b); a similar property acquired for the same
  place within 24 months by the taxpayer or a non-arm's length person; and one of them owning such a property at the
  end of the year. -/
  deemedFranchise : Bool := false
  similarWithin24Months : Bool := false
  similarOwnedAtYearEnd : Bool := false
  /-- (16.1)(c): Class 14.1, and whether the business has ceased. -/
  class14_1 : Bool := false
  ceasedBusiness : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 20(16.1): the exceptions. -/
def ClassEnd.denied (c : ClassEnd) : Bool :=
  c.vehicleOverLimit || (c.deemedFranchise && c.similarWithin24Months && c.similarOwnedAtYearEnd) ||
  (c.class14_1 && !c.ceasedBusiness)

/-- 20(16)(c): the terminal loss. -/
def ClassEnd.terminalLoss (c : ClassEnd) : Cents := if c.empty && !c.denied then c.excess else 0

def explain (t : ChangeOfUse.Transfer) (c : ClassEnd) : Finding :=
  let fc := formatCents
  ⟨deemedAllowed t > 0 || c.terminalLoss > 0, [
    ⟨s!"Capital cost {fc (capitalCost t)}, {fc (deemedAllowed t)} of it deemed already allowed: " ++
      s!"{fc (uccAddition t)} enters the class.", "ITA 13(7)(e)"⟩,
    ⟨s!"Terminal loss {fc c.terminalLoss}" ++ (if c.denied then " (denied by 20(16.1))." else "."),
      "ITA 20(16), (16.1)"⟩], []⟩

/-! ## Truths -/

/-- Below the transferor's cost, the class gains only the price paid. -/
theorem step_down_ucc (t : ChangeOfUse.Transfer) (h : t.cost < t.transferorCost) : uccAddition t = t.cost := by
  unfold uccAddition capitalCost deemedAllowed
  split
  · exact Nat.sub_sub_self (Nat.le_of_lt h)
  · rename_i hn; exact absurd h hn

/-- A Class 14.1 terminal loss waits for the business to end. -/
theorem goodwill_waits (c : ClassEnd) (h1 : c.class14_1 = true) (h2 : c.ceasedBusiness = false) :
    c.terminalLoss = 0 := by
  simp [ClassEnd.terminalLoss, ClassEnd.denied, h1, h2]

/-- The bump never takes the capital cost below what it was. -/
theorem bumped_ge (p : LossRestriction.CapitalProperty) (x : Cents) (h : bumpedCapitalCost p = some x) :
    p.acb ≤ x := by
  unfold bumpedCapitalCost at h
  split at h
  · cases hd : p.deemedProceeds with
    | none => rw [hd] at h; cases h
    | some y =>
      rw [hd] at h; simp only [Option.map_some, Option.some.injEq] at h
      rw [← h]; exact Nat.le_add_right _ _
  · cases h

end Canteen.ITA.CostStepAndTerminalLoss
