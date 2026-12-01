import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsection 13(21.2): a terminal loss on depreciable property transferred to an affiliate

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-13-21.2.txt`):

**13(21.2)** Where (a) a person or partnership (the transferor) disposes of depreciable property of a prescribed class
(otherwise than in a disposition described in paragraphs (c) to (g) of the "superficial loss" definition), (b) the
lesser of (i) its capital cost and (ii) its share of the class's undepreciated capital cost (by fair market value)
exceeds the proceeds otherwise, and (c) on the 30th day after, the transferor or an affiliated person (the subsequent
owner) owns or has a right to acquire it: (d) sections 85 and 97 do not apply; (e) for the transferor, (i) the proceeds
are the lesser of (b)(i) and (ii), and (iii) it is treated as owning a property of the class, acquired before the year,
with a capital cost equal to the (b) excess, until just before the first of (A) a 30-day period in which neither it nor
an affiliated person owns the property, (B) the property's use other than to earn income, (C) a deemed disposition
under 128.1 or 149(10), (D) a loss restriction event of the transferor, and (E) the winding-up of a corporate transferor
(other than under 88(1)); (iv) it is available for use when the subsequent owner's property is; (f) a partnership
transferor continues to exist for this; and (g) for the subsequent owner, the capital cost is the transferor's, the
excess over fair market value being treated as capital cost allowance already taken.

So the loss is not recognized on the transfer, but kept by the transferor as a deemed property it continues to
depreciate, until the property leaves the affiliated group (or another event), when the remaining amount gives a
terminal loss. The values, the affiliation on the 30th day and the release events are given.
-/

namespace Canteen.ITA.DepreciableLossTransfer

structure Facts where
  /-- (b)(i): the transferred property's capital cost to the transferor. -/
  capitalCost : Cents
  /-- (b)(ii): the class's UCC immediately before, the property's value, and the class's value. -/
  classUcc : Cents
  propertyValue : Cents
  classValue : Cents
  /-- The proceeds otherwise. -/
  proceeds : Cents
  /-- (a): a disposition described in superficial loss (c) to (g) (an emigration, death, deemed disposition and so on). -/
  excludedDisposition : Bool := false
  /-- (c): on the 30th day after, the transferor or an affiliated person owns it (or has a right to acquire it). -/
  affiliatedOwns : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- (b)(ii): the property's share of the class's UCC, by value. -/
def Facts.uccShare (f : Facts) : Cents := if f.classValue = 0 then 0 else f.classUcc * f.propertyValue / f.classValue

/-- (b): the lesser of the capital cost and the UCC share. -/
def Facts.b (f : Facts) : Cents := min f.capitalCost f.uccShare

/-- 13(21.2) applies. -/
def applies (f : Facts) : Bool := !f.excludedDisposition && decide (f.proceeds < f.b) && f.affiliatedOwns

/-- (e)(i): the transferor's proceeds. -/
def transferorProceeds (f : Facts) : Cents := if applies f then f.b else f.proceeds

/-- (e)(iii): the deemed property's capital cost (the suspended loss). -/
def suspended (f : Facts) : Cents := if applies f then f.b - f.proceeds else 0

/-- (g): the subsequent owner's capital cost and its deemed capital cost allowance. -/
def ownerCapitalCost (f : Facts) : Cents := if applies f then f.capitalCost else f.proceeds
def ownerDeemedAllowance (f : Facts) : Cents := if applies f then f.capitalCost - f.propertyValue else 0

/-- (e)(iii)(A) to (E): the events that end the deemed property. -/
structure Release where
  /-- (A) 30 days with no affiliated owner; (B) used other than to earn income; (C) emigration or 149(10); (D) a loss
  restriction event; (E) winding-up (not under 88(1)). -/
  leftGroup : Bool := false
  changedUse : Bool := false
  emigration : Bool := false
  lossRestriction : Bool := false
  windingUp : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Release.happened (r : Release) : Bool := r.leftGroup || r.changedUse || r.emigration || r.lossRestriction || r.windingUp

/-- What remains of the suspended amount (its UCC after the allowance claimed) and is released by the event. -/
def released (remaining : Cents) (r : Release) : Cents := if r.happened then remaining else 0

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨applies f, [if applies f then
      ⟨s!"Transferred to an affiliate for {c f.proceeds}: the transferor's proceeds are {c (transferorProceeds f)}, and the " ++
        s!"{c (suspended f)} loss is kept as a property of the class until the property leaves the group.", "ITA 13(21.2)"⟩
    else ⟨s!"No suspended loss: proceeds of {c f.proceeds}.", "ITA 13(21.2)"⟩], []⟩

/-! ## Truths -/

/-- The transferor's proceeds and the suspended amount add up to the (b) amount. -/
theorem nothing_lost (f : Facts) (h : applies f = true) : f.proceeds + suspended f = transferorProceeds f := by
  have hb : f.proceeds < f.b := by
    simp only [applies, Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true, decide_eq_true_eq] at h
    exact h.1.2
  simp only [suspended, transferorProceeds, h, ite_true]
  exact Nat.add_sub_cancel' (Nat.le_of_lt hb)

/-- No suspension on a transfer outside the group. -/
theorem stranger (f : Facts) (h : f.affiliatedOwns = false) : suspended f = 0 ∧ transferorProceeds f = f.proceeds := by
  simp [suspended, transferorProceeds, applies, h]

/-- (g): the subsequent owner's undepreciated amount is the property's value. -/
theorem owner_value (f : Facts) (h : applies f = true) (hv : f.propertyValue ≤ f.capitalCost) :
    ownerCapitalCost f - ownerDeemedAllowance f = f.propertyValue := by
  simp only [ownerCapitalCost, ownerDeemedAllowance, h, ite_true]
  exact Nat.sub_sub_self hv

end Canteen.ITA.DepreciableLossTransfer
