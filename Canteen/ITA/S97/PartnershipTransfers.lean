import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Partnerships: transfers without an election, the 88(1)(d) bump denial, depreciable property's capital cost, diluted
# interests and Canadian partnerships: 97(1), (3) to (5), 100(1.3) to (1.5), 102

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-97-1-3-5-100-1.3-1.5-102.txt`):

**97(1)** Property a partnership acquires from a person who is a member immediately after is acquired, and disposed
of, at its fair market value. **(3)** The 97(2) election is unavailable for a disposition, after the acquisition of
control of a subsidiary in a series including its 88(1) wind-up or 87(11) amalgamation and the parent's 88(1)(d)
designation of a partnership interest, of property ineligible for the bump (88(1)(d)(ii.1) B (A) to (C)) or an interest
in a partnership holding it, by the subsidiary or a person it has an interest in. **(4)** Where 97(2) applied to
depreciable property whose capital cost to the transferor exceeds the proceeds, the partnership's capital cost is the
transferor's, the excess being deemed capital cost allowance already claimed; **(5)** likewise for an employee's tools
(8(1)(r), (s)) at the cost ignoring 8(7).

**100(1.3)** 100(1) does not apply to a sale to a non-resident if at least 90% of the partnership's property by value is
used in a business carried on through Canadian permanent establishments immediately before and after. **(1.4), (1.5)**
Where an interest is diluted, reduced or altered, one purpose being to avoid 100(1), in a series in which an exempt or
non-resident person acquires or increases an interest, the taxpayer is deemed to have disposed of an interest at a
capital gain of the fall in its value, and that person to have acquired one in the series.

**102(1)** A *Canadian partnership* is one all of whose members are resident in Canada; **(2)** a partnership that is a
member is a member (so must itself be a Canadian partnership).

Values, costs, residence and the series facts are given.
-/

namespace Canteen.ITA.PartnershipTransfers

open Canteen

/-! ## Transfers to a partnership, 97(1), (3) -/

/-- 97(1): without a 97(2) election, (partnership's cost, transferor's proceeds). -/
def withoutElection (member : Bool) (value otherwise : Cents) : Cents × Cents :=
  if member then (value, value) else (otherwise, otherwise)

structure BumpSeries where
  /-- (a)(i) to (iii): control of a subsidiary acquired by a parent, the wind-up or amalgamation, and the parent's
  88(1)(d) designation of a partnership interest, in one series. -/
  controlAcquired : Bool
  woundUpOrAmalgamated : Bool
  designatedPartnershipInterest : Bool
  /-- (b): the disposition after the acquisition of control. -/
  afterControl : Bool
  /-- (c): ineligible property, or a partnership interest holding it directly or through partnerships. -/
  ineligibleProperty : Bool
  /-- (d): the subsidiary is the transferor or has an interest in it. -/
  subsidiaryRelated : Bool
  deriving Repr, DecidableEq, Inhabited

/-- 97(3): the 97(2) election is denied. -/
def BumpSeries.blocks (b : BumpSeries) : Bool :=
  b.controlAcquired && b.woundUpOrAmalgamated && b.designatedPartnershipInterest && b.afterControl &&
    b.ineligibleProperty && b.subsidiaryRelated

/-! ## Depreciable property, 97(4), (5) -/

/-- The partnership's position for depreciable property: capital cost, CCA deemed claimed, and undepreciated capital
cost. -/
structure Depreciable where
  capitalCost : Cents
  deemedAllowance : Cents
  deriving Repr, DecidableEq, Inhabited

def Depreciable.ucc (d : Depreciable) : Cents := d.capitalCost - d.deemedAllowance

/-- 97(4): the transferor's capital cost (or (5), an employee's original cost ignoring 8(7)) above the proceeds. -/
def preserved (applied97_2 : Bool) (originalCost proceeds : Cents) : Depreciable :=
  if applied97_2 && proceeds < originalCost then ⟨originalCost, originalCost - proceeds⟩ else ⟨proceeds, 0⟩

/-! ## Dispositions of partnership interests to non-residents and exempt persons, 100(1.3) to (1.5) -/

/-- 100(1.3): the 100(1) rule does not apply to a sale to a non-resident where at least 90% of the property by value is
used in a Canadian permanent-establishment business before and after. -/
def peException (toNonResident : Bool) (peValueBefore totalBefore peValueAfter totalAfter : Cents) : Bool :=
  toNonResident && decide (9 * totalBefore ≤ 10 * peValueBefore) && decide (9 * totalAfter ≤ 10 * peValueAfter)

/-- 100(1.4), (1.5): the deemed capital gain on a dilution to avoid 100(1). -/
def dilutionGain (avoidancePurpose exemptOrNonResidentAcquires : Bool) (valueBefore valueAfter : Cents) : Cents :=
  if avoidancePurpose && exemptOrNonResidentAcquires then valueBefore - valueAfter else 0

/-! ## Canadian partnerships, 102 -/

inductive Member where
  | person (resident : Bool)
  /-- (2): a member partnership, and whether it is itself a Canadian partnership. -/
  | partnership (canadian : Bool)
  deriving Repr, DecidableEq, Inhabited

def Member.resident : Member → Bool
  | .person r => r
  | .partnership c => c

/-- 102(1) "Canadian partnership". -/
def canadianPartnership (members : List Member) : Bool := members.all (·.resident)

private theorem nat_back (c p : Nat) (h : p < c) : c - (c - p) = p := by omega

theorem preserved_ucc (a : Bool) (c p : Cents) : (preserved a c p).ucc = p := by
  unfold preserved Depreciable.ucc
  split
  · rename_i h
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    exact nat_back c p h.2
  · simp

theorem no_dilution_gain (b v w : Cents) (a : Bool) : dilutionGain false a b w = 0 ∧ dilutionGain a false v w = 0 := by
  cases a <;> simp [dilutionGain]

def explain (applied97_2 : Bool) (originalCost proceeds : Cents) : Finding :=
  ⟨decide (0 < (preserved applied97_2 originalCost proceeds).deemedAllowance),
    [⟨s!"The partnership's capital cost is {formatCents (preserved applied97_2 originalCost proceeds).capitalCost}.",
      "ITA 97(4)"⟩], []⟩

end Canteen.ITA.PartnershipTransfers
