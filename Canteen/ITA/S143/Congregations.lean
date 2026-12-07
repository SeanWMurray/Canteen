import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Communal organizations: the congregation's deemed trust, the allocation election and gifts: 143

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-143.txt`):

**143(4)** A *congregation* is a community whose members live and work together, follow a religious organization's
principles, own no property of their own and devote their working lives to its activities; a *business agency* is a
corporation, trust or other person it wholly owns throughout the year; a *participating member* is an adult member at
the year's end; a *family* is an adult, any spouse or common-law partner, and their minor unmarried children.

**143(1)** If the congregation (or its business agencies) carries on businesses partly to support members, a trust is
deemed to exist (since 1976 or the congregation's creation) owning the congregation's and its agencies' property, with
the congregation (or its leaders) as trustee, acting as its agent, and the members as beneficiaries; the trust pays
Part I tax; (k) it deducts nothing for members' salaries or benefits, nor under 104(6) beyond the (2) allocation; (l) for
20.01, members are its household, without (2)(b), (c) or (3).

**(2)** If the trust so elects, specifying all participating members, each is allocated 0.8(A × B/C) + D + (0.2A −
E)/F: A the trust's taxable income (before 104(6)); B 1 for the family's designated member and 0.5 for others; C the
designated members plus half the others; D the member's additional allocation; E all additional allocations; F the
participating members; the designated member supports the family, 110(2) is ignored, and the part relating to business
income is business income of the member. **(5)** Each family must have exactly one designated adult, and a couple may not
switch it from the year before. **(3)** The election binds the Minister only if earlier years' resulting taxes are paid by
the year's end. **(3.1)** The trust may elect to have its gifts made by the participating members in proportion to their
allocations.

Incomes, counts and the facts are given; additional allocations (E) are taken not to exceed 0.2A.
-/

namespace Canteen.ITA.Congregations

open Canteen

/-! ## Definitions, 143(4), and the trust, 143(1) -/

/-- "congregation". -/
def congregation (liveAndWorkTogether followPrinciples noPrivateProperty devoteWorkingLives : Bool) : Bool :=
  liveAndWorkTogether && followPrinciples && noPrivateProperty && devoteWorkingLives

/-- "business agency": wholly owned by the congregation throughout the year. -/
def businessAgency (whollyOwnedThroughout : Bool) : Bool := whollyOwnedThroughout

/-- (1): the trust is deemed to exist if the congregation or an agency carries on business partly to support members. -/
def trustDeemed (isCongregation carriesOnBusiness supportsMembers : Bool) : Bool :=
  isCongregation && carriesOnBusiness && supportsMembers

/-- (1)(k): the trust's deductions: none for members' salaries or benefits, and 104(6) only as allocated under (2). -/
def trustDeductions (otherExpenses memberSalaries allocated : Cents) (elected : Bool) : Cents :=
  let _ := memberSalaries
  otherExpenses + if elected then allocated else 0

/-! ## The allocation election, 143(2), (3), (5) -/

structure Member where
  name : String
  /-- B: identified as the family's designated member. -/
  designated : Bool
  /-- D: an additional allocation. -/
  additional : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (2)(a): the amount payable to the member: 0.8(A × B/C) + D + (0.2A − E)/F. -/
def allocation (a : Cents) (ms : List Member) (m : Member) : Cents :=
  let designated := (ms.filter (·.designated)).length
  let twiceC := 2 * designated + (ms.length - designated)
  let twiceB := if m.designated then 2 else 1
  let e := (ms.map (·.additional)).sum
  let f := ms.length
  if twiceC = 0 || f = 0 then 0
  else (8 * a * twiceB / (10 * twiceC) + m.additional + (2 * a - 10 * e) / (10 * f) : Nat)

def allocations (a : Cents) (ms : List Member) : List (String × Cents) := ms.map fun m => (m.name, allocation a ms m)

structure Family where
  adults : Nat
  designatedAdults : Nat
  /-- (5)(b): a couple at the end of both years, switching the designation from the spouse designated last year. -/
  switchedSpouse : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (5): the family's members are specified in accordance with (5). -/
def Family.valid (f : Family) : Bool := decide (0 < f.adults) && f.designatedAdults == 1 && !f.switchedSpouse

/-- (2), (3): the election applies and binds the Minister. -/
def electionBinds (filedOnTime : Bool) (fs : List Family) (priorTaxesPaid : Bool) : Bool :=
  filedOnTime && fs.all (·.valid) && priorTaxesPaid

/-- (2)(d): the part of a member's allocation that is business income. -/
def businessPart (allocated businessIncome income : Cents) : Cents :=
  if income = 0 then 0 else allocated * businessIncome / income

/-! ## Gifts, 143(3.1) -/

/-- (3.1)(b): the member's gift: A × B/C. -/
def memberGift (gift allocated totalAllocated : Cents) : Cents :=
  if totalAllocated = 0 then 0 else gift * allocated / totalAllocated

theorem no_congregation (b s : Bool) : trustDeemed false b s = false := rfl

theorem salaries_ignored (o s1 s2 a : Cents) (e : Bool) : trustDeductions o s1 a e = trustDeductions o s2 a e := rfl

theorem two_designated (n : Nat) : ({ adults := n, designatedAdults := 2 } : Family).valid = false := by
  simp [Family.valid]

theorem gift_le (g a t : Cents) (h : a ≤ t) : memberGift g a t ≤ g := by
  unfold memberGift; split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm t g]; exact Nat.mul_le_mul_left g h)

def explain (a : Cents) (ms : List Member) : Finding :=
  ⟨!ms.isEmpty,
    [⟨s!"The trust's taxable income of {formatCents a} is allocated to {ms.length} participating members.",
      "ITA 143(2)"⟩], []⟩

end Canteen.ITA.Congregations
