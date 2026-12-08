import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Farm property passing within the family: depreciable cost, NISA funds on transfer and death, property used by a
# family farm corporation or partnership, and a minor child's farm gains: 73(2), (5), 70(5.4), (9.8), 75.1

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-73-2-5-70-5.4-9.8-75.1.txt`):

**73(2)** If 73(1) deems a transferee to acquire depreciable property for its 73(1)(b) amount (the undepreciated capital
cost share) and the transferor's capital cost exceeds that amount, then for sections 13 and 20 and the capital cost
allowance regulations the transferee's capital cost is the transferor's, the excess deemed allowed to it before.

**73(5)** A taxpayer disposing of an interest in its NISA Fund No. 2 is deemed paid the fund's balance, except (a) to a
spouse, common-law partner or former one on a breakdown, under a court order or written separation agreement, with the
taxpayer's election, nothing is deemed paid; and (b) to a taxable Canadian corporation under an 85 election, the
proceeds are deemed paid. **70(5.4)** On death, everything in the taxpayer's NISA Fund No. 2 is deemed paid out to it
immediately before.

**70(9.8)** For 70(9), 73(3) and 110.6(1) "qualified farm or fishing property" (d), an individual's property is used by
it in a Canadian farming or fishing business while used principally in one by a corporation whose shares are shares of a
family farm or fishing corporation (or by a partnership whose interests are interests in a family farm or fishing
partnership) of the individual, its spouse or common-law partner, child or parent.

**75.1(1)** Where 73(3) or (4) applied to a transfer of farm or fishing property to a child for less than fair market
value, and the child disposes of it in a year before the end of which it has not turned 18, then while the transferor
lives and is resident: (d) the child's taxable capital gains from transferred property in excess of its allowable
capital losses from it are the transferor's taxable capital gain; (e) a net loss is the transferor's allowable capital
loss; and (f) those gains and losses are not the child's. **(2)** A child includes a grandchild and great-grandchild.

Values, balances, the child's age and the elections are given.
-/

namespace Canteen.ITA.FamilyFarmRules

open Canteen

/-! ## Depreciable property, 73(2) -/

/-- (2)(a): the transferee's capital cost. -/
def capitalCost (transferorCost rolloverAmount : Cents) : Cents :=
  if rolloverAmount < transferorCost then transferorCost else rolloverAmount

/-- (2)(b): the excess, deemed allowed already. -/
def deemedAllowed (transferorCost rolloverAmount : Cents) : Cents := transferorCost - rolloverAmount

/-! ## NISA Fund No. 2, 73(5) -/

inductive Disposition where
  | ordinary
  | breakdown (underOrderOrAgreement elected : Bool)
  | to85Corporation (proceeds : Cents)
  /-- 70(5.4): the taxpayer dies. -/
  | death
  deriving Repr, DecidableEq, Inhabited

/-- 73(5): the amount deemed paid out of the fund to the taxpayer. -/
def deemedPaid (balance : Cents) : Disposition → Cents
  | .ordinary => balance
  | .breakdown order elected => if order && elected then 0 else balance
  | .to85Corporation p => p
  | .death => balance

/-! ## Property used by a family farm corporation or partnership, 70(9.8) -/

inductive FamilyMember where
  | self
  | spouse
  | child
  | parent
  | other
  deriving Repr, DecidableEq, Inhabited

inductive User where
  | individual
  /-- A corporation whose shares are family farm or fishing corporation shares of the family member. -/
  | familyFarmCorporation (of : FamilyMember)
  /-- A partnership whose interests are family farm or fishing partnership interests of the family member. -/
  | familyFarmPartnership (of : FamilyMember)
  | other
  deriving Repr, DecidableEq, Inhabited

def FamilyMember.counts : FamilyMember → Bool
  | .other => false
  | _ => true

/-- 70(9.8): the property is deemed used by the individual in a farming or fishing business in Canada. -/
def usedByIndividual (user : User) (principallyInCanadianFarmingOrFishing : Bool) : Bool :=
  principallyInCanadianFarmingOrFishing &&
    match user with
    | .individual => true
    | .familyFarmCorporation m => m.counts
    | .familyFarmPartnership m => m.counts
    | .other => false

/-! ## A minor child's farm gains, 75.1 -/

structure ChildYear where
  /-- 75.1(1)(a), (b): a 73(3) or (4) transfer at less than fair market value. -/
  transferBelowValue : Bool
  /-- (1)(c): the child had not turned 18 by the end of the year. -/
  under18AtYearEnd : Bool
  /-- The transferor is alive and resident in Canada. -/
  transferorAliveResident : Bool := true
  taxableGains : Cents
  allowableLosses : Cents
  deriving Repr, DecidableEq, Inhabited

def ChildYear.applies (y : ChildYear) : Bool := y.transferBelowValue && y.under18AtYearEnd && y.transferorAliveResident

/-- (1)(d): the transferor's taxable capital gain. -/
def ChildYear.transferorGain (y : ChildYear) : Cents := if y.applies then y.taxableGains - y.allowableLosses else 0

/-- (1)(e): the transferor's allowable capital loss. -/
def ChildYear.transferorLoss (y : ChildYear) : Cents := if y.applies then y.allowableLosses - y.taxableGains else 0

/-- (1)(f): the child's remaining taxable capital gains from the transferred property. -/
def ChildYear.childGains (y : ChildYear) : Cents := if y.applies then 0 else y.taxableGains

theorem cost_kept (c r : Cents) (h : r < c) : capitalCost c r - deemedAllowed c r = r := by
  simp [capitalCost, deemedAllowed, h]
  exact Nat.sub_sub_self (Nat.le_of_lt h)

theorem leased_to_child_corp : usedByIndividual (.familyFarmCorporation .child) true = true := rfl

theorem breakdown_elected (b : Cents) : deemedPaid b (.breakdown true true) = 0 := rfl

theorem one_side (y : ChildYear) : y.transferorGain = 0 ∨ y.transferorLoss = 0 := by
  unfold ChildYear.transferorGain ChildYear.transferorLoss
  cases y.applies
  · simp
  · by_cases h : y.taxableGains ≤ y.allowableLosses
    · left; simp [Nat.sub_eq_zero_of_le h]
    · right; simp [Nat.sub_eq_zero_of_le (Nat.le_of_lt (Nat.not_le.mp h))]

def explain (y : ChildYear) : Finding :=
  let c := formatCents
  ⟨y.applies,
    [⟨if y.applies then s!"Attributed to the transferor: gain {c y.transferorGain}, loss {c y.transferorLoss}."
      else "No attribution under 75.1.", "ITA 75.1(1)"⟩], []⟩

end Canteen.ITA.FamilyFarmRules
