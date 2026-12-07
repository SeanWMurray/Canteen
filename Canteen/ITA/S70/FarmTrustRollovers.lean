import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Farm and fishing property passing from a spousal trust to the settlor's child, back to a parent, the value of a
# NISA account, and depreciable property disposed of on death in a designated order: 70(9.1), (9.11), (9.3), (9.31),
# (9.6), (12), (14)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-70-9.1-9.11-9.3-9.31-9.6-12-14.txt`):

**70(9.1), (9.11)** Land in Canada or depreciable property in Canada of a prescribed class, used principally in a
farming or fishing business, held by a 70(6) spousal or common-law partner trust (or a pre-1972 spousal trust) and
passing, on the spouse beneficiary's death, to the settlor's child resident in Canada, vesting within 36 months: the
trust disposes of it for its adjusted cost base (land) or the lesser of its capital cost and its share of the class's
undepreciated capital cost (depreciable property), 104(4), (5) and 69 do not apply, and the child acquires it for the
same amount; or, on the trust's election, for an amount it designates between that amount and fair market value.

**70(9.3), (9.31)** The same for a share of a family farm or fishing corporation and an interest in a family farm or
fishing partnership: a share at its adjusted cost base; a partnership interest (other than a 100(3) interest) is not
disposed of, the child taking the trust's cost and 53 adjustments; or, on election, a designated amount between
adjusted cost base and fair market value.

**70(9.6)** 70(9.01) and (9.21) apply with "parent" for "child" where property the deceased acquired under 70(9.01),
(9.11), (9.21), (9.31), 73(3.1) or (4.1) passes on their death to a parent and their legal representative elects.

**70(12)** For the family farm or fishing corporation definition in 70(10), a net income stabilization account's fair
market value is nil. **70(14)** Two or more depreciable properties of a class disposed of on death are treated as
disposed of separately, in the order the legal representative (or, for a 70(9.1) trust, the trust) designates, or else
the Minister.

Whether property qualifies (use, active engagement, vesting) is given; "all or substantially all" is given as a
threshold in basis points (90% by default).
-/

namespace Canteen.ITA.FarmTrustRollovers

open Canteen

/-! ## The property, 70(9.1), (9.3) -/

inductive Kind where
  | land (acb : Cents)
  /-- Capital cost of the property, and the class's undepreciated capital cost and capital cost of all its property. -/
  | depreciable (capitalCost classUcc classCapitalCost : Cents)
  | farmShare (acb : Cents)
  /-- A partnership interest; `residual` if it is a 100(3) interest. -/
  | farmPartnership (acb : Cents) (residual : Bool)
  deriving Repr, DecidableEq, Inhabited

/-- The property's share of its class's undepreciated capital cost, capped at its capital cost. -/
def depreciableAmount (cc ucc classCc : Cents) : Cents := min cc (if classCc = 0 then 0 else ucc * cc / classCc)

def Kind.floor : Kind → Cents
  | .land a | .farmShare a | .farmPartnership a _ => a
  | .depreciable cc u t => depreciableAmount cc u t

/-- `x`, but no more than the greater and no less than the lesser of `a` and `b`. -/
def clamp (x a b : Cents) : Cents := max (min a b) (min x (max a b))

/-- Who receives the property. -/
inductive Recipient where
  /-- The settlor's child ((9.1), (9.3)), or the deceased's child ((9.01), (9.21)). -/
  | child
  /-- (9.6): the deceased's parent, for property the deceased had received under a rollover, if the legal
  representative elects. -/
  | parent (acquiredUnderRollover elected : Bool)
  | other
  deriving Repr, DecidableEq, Inhabited

def Recipient.eligible : Recipient → Bool
  | .child => true
  | .parent a e => a && e
  | .other => false

structure Transfer where
  kind : Kind
  /-- Fair market value immediately before the spouse beneficiary's (or the deceased's) death. -/
  value : Cents
  recipient : Recipient := .child
  recipientResident : Bool := true
  vestedInTime : Bool := true
  /-- The use and active-engagement tests (or the family farm or fishing corporation or partnership test). -/
  qualifies : Bool := true
  /-- (9.1)(b), (9.3)(b): the amount the trust (or legal representative) elects. -/
  designated : Option Cents := none
  deriving Repr, DecidableEq, Inhabited

def Transfer.applies (t : Transfer) : Bool :=
  t.recipient.eligible && t.recipientResident && t.vestedInTime && t.qualifies

/-- The trust's (or deceased's) proceeds; `none` where a partnership interest is not disposed of ((9.3)(c)). Without
the rollover, fair market value (104(4)(a) or 70(5)). -/
def Transfer.proceeds (t : Transfer) : Option Cents :=
  if !t.applies then some t.value
  else match t.designated, t.kind with
    | none, .farmPartnership _ false => none
    | none, k => some k.floor
    | some d, k => some (clamp d t.value k.floor)

/-- The recipient's cost: the proceeds, or the trust's cost where the interest is not disposed of. -/
def Transfer.recipientCost (t : Transfer) : Cents := t.proceeds.getD t.kind.floor

theorem no_election_floor (t : Transfer) (h : t.applies = true) (hd : t.designated = none)
    (k : t.kind ≠ .farmPartnership (t.kind.floor) false) : t.proceeds = some t.kind.floor := by
  unfold Transfer.proceeds
  rw [h, hd]
  simp only [Bool.not_true]
  cases hk : t.kind with
  | farmPartnership a r =>
    cases r with
    | false => rw [hk] at k; exact absurd rfl k
    | true => rfl
  | _ => rfl

theorem clamp_le (x a b : Cents) : clamp x a b ≤ max a b := by
  unfold clamp
  exact Nat.max_le.mpr ⟨Nat.le_trans (Nat.min_le_left _ _) (Nat.le_max_left _ _), Nat.min_le_right _ _⟩

theorem clamp_ge (x a b : Cents) : min a b ≤ clamp x a b := Nat.le_max_left _ _

theorem other_no_rollover (t : Transfer) (h : t.recipient = .other) : t.proceeds = some t.value := by
  simp [Transfer.proceeds, Transfer.applies, h, Recipient.eligible]

/-! ## A net income stabilization account, 70(12) -/

/-- 70(10), (12): whether all or substantially all (at least `thresholdBp` basis points) of the corporation's property
is farm or fishing property, with its NISA account at nil. -/
def familyFarmCorporation (farmValue otherValue nisaValue : Cents) (thresholdBp : Nat := 9000) : Bool :=
  let _ := nisaValue
  decide (thresholdBp * (farmValue + otherValue) ≤ 10000 * farmValue)

/-- Without (12), the account would count among the other property. -/
def familyFarmCorporationWithoutNil (farmValue otherValue nisaValue : Cents) (thresholdBp : Nat := 9000) : Bool :=
  decide (thresholdBp * (farmValue + otherValue + nisaValue) ≤ 10000 * farmValue)

theorem nisa_ignored (f o n m : Cents) : familyFarmCorporation f o n = familyFarmCorporation f o m := rfl

/-! ## Separate dispositions in a designated order, 70(14) -/

/-- (14): the depreciable amounts of properties of one class, disposed of one after another in `order` (capital
costs), starting from the class's undepreciated capital cost and capital cost; each disposition reduces both. -/
def sequentialAmounts : List Cents → Cents → Cents → List Cents
  | [], _, _ => []
  | cc :: rest, ucc, classCc =>
    let amt := depreciableAmount cc ucc classCc
    amt :: sequentialAmounts rest (ucc - amt) (classCc - cc)

theorem sequential_length (l : List Cents) (u c : Cents) : (sequentialAmounts l u c).length = l.length := by
  induction l generalizing u c with
  | nil => rfl
  | cons _ _ ih => simp [sequentialAmounts, ih]

theorem depreciableAmount_le (cc u t : Cents) : depreciableAmount cc u t ≤ cc := Nat.min_le_left _ _

def explain (t : Transfer) : Finding :=
  ⟨t.applies,
    [⟨s!"Proceeds: {match t.proceeds with | some p => formatCents p | none => "no disposition"}; the recipient's cost: {formatCents t.recipientCost}.",
      "ITA 70(9.1), (9.11), (9.3), (9.31), (9.6)"⟩], []⟩

end Canteen.ITA.FarmTrustRollovers
