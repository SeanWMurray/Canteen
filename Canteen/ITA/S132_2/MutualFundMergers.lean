import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Mutual fund mergers: qualifying exchanges: 132.2

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-132.2.txt`):

**132.2(1)** A *qualifying exchange* is a transfer of all or substantially all the property of a mutual fund
corporation (not a SIFT wind-up corporation) to mutual fund trusts, or of a mutual fund trust to another, where
substantially all the transferor's shares are redeemed within 60 days for units of the transferees only (dissenters
aside), each investment-fund class goes wholly to the transferee that took its assets, and the funds jointly elect.
**(2)** The transfer time, a first intervening time, the acquisition time, the start of the first post-exchange years,
the depreciables disposition time, a second intervening time and the depreciables acquisition time follow in order.
**(3)(a)** Each fund's other non-depreciable property is disposed of and reacquired at the lesser of its value and the
greater of its cost amount and a designated amount; **(b)** the funds' years end at the acquisition time; **(c)**
depreciable property likewise at the lesser of value and the greater of its capital cost or cost amount (the lesser)
and a designated amount; **(d)** UCC over the class's value is deducted. **(e)** The transferor's cost of units of a
transferee is nil (other consideration at value); **(f)** its proceeds for units given to investors are their cost
amount. **(g)** Investors exchanging shares for units within 60 days do so at their cost amount (excluded property for
116, no 218.3 assessable distribution, the same entity for 39.1, not held by the transferor for 210); an affiliated
investor's units are not identical to others and on their first disposition yield proceeds of at least their cost
amount (a surrender to the transferee for nothing at cost amount). **(h)** Registered plan holdings stay qualified for
60 days. **(i)** The transferee's refundable capital gains tax on hand is increased by (A − B) × C/D: the transferor's
RCGTOH less its capital gains refund, times the share of net property it received. **(j)** Losses of years before the
transfer expire. **(k)** A trust transferee continues the transferor for 132.1. **(l)** A corporate transferor keeps
its mutual fund status for 131(4) and may elect to treat a 60-day dividend as payable at the first intervening time.
**(m)** Capital gains redemptions are computed as if the year ended before the transfer, the transferor's property at
its transfer proceeds. **(n)** The transferor is no longer a mutual fund. **(o)** 132(5.31) is computed likewise.

**(4)** Non-depreciable property transferred is acquired at the acquisition time at the lesser of its value and the
greatest of its cost amount, the agreed amount and the non-unit consideration; **(5)** depreciable property at the
depreciables times, likewise using the lesser of capital cost and cost amount, keeping the transferor's capital cost
with the excess deemed claimed, properties of a class in the designated order. **(6)** The election is due six months
after the transfer day (or later, as accepted); **(7)** it may be amended or revoked by then.

Values, costs, designations, agreed amounts and the investors' facts are given.
-/

namespace Canteen.ITA.MutualFundMergers

open Canteen

/-! ## The qualifying exchange, 132.2(1), (6), (7) -/

inductive Transferor where
  | mutualFundCorporation (siftWindUp : Bool)
  | mutualFundTrust
  | other
  deriving Repr, DecidableEq, Inhabited

structure Exchange where
  transferor : Transferor
  /-- (a): all or substantially all the property to mutual fund trusts. -/
  substantiallyAllProperty : Bool := true
  transfereesAreTrusts : Bool := true
  /-- (b): substantially all shares redeemed within 60 days. -/
  substantiallyAllRedeemed60 : Bool := true
  /-- (c): only units of the transferees as consideration (dissenters aside). -/
  onlyUnits : Bool := true
  /-- (d): with several transferees, each class wholly redeemed and given units of the transferee that took its assets. -/
  transferees : Nat := 1
  classesMatched : Bool := true
  /-- (e), (6): elected jointly by the due date (or a later date accepted). -/
  electedInTime : Bool := true
  deriving Repr, DecidableEq, Inhabited

def Exchange.qualifying (e : Exchange) : Bool :=
  (match e.transferor with
    | .mutualFundCorporation sift => !sift
    | .mutualFundTrust => true
    | .other => false) &&
  e.substantiallyAllProperty && e.transfereesAreTrusts && e.substantiallyAllRedeemed60 && e.onlyUnits &&
  (decide (e.transferees ≤ 1) || e.classesMatched) && e.electedInTime

/-- (6): the election's due date, six months after the transfer (year, month), the day kept. -/
def dueMonth (year month : Nat) : Nat × Nat :=
  if month + 6 ≤ 12 then (year, month + 6) else (year + 1, month + 6 - 12)

/-! ## The funds' own property, 132.2(3)(a), (c), (d) -/

/-- (3)(a): the deemed disposition and reacquisition amount of a fund's non-depreciable property (not transferred). -/
def retainedAmount (value costAmount designated : Cents) : Cents := min value (max costAmount designated)

/-- (3)(c): for depreciable property. -/
def retainedDepreciable (value capitalCost costAmount designated : Cents) : Cents :=
  min value (max (min capitalCost costAmount) designated)

/-- (3)(d): the terminal deduction: UCC over the class's value. -/
def classDeduction (ucc classValue : Cents) : Cents := ucc - classValue

/-! ## Property transferred, 132.2(4), (5) -/

/-- (4)(b), (5)(c): the transferor's proceeds and the transferee's cost. For depreciable property, `costBasis` is the
lesser of the capital cost and the cost amount. -/
def transferAmount (value costBasis agreed nonUnitConsideration : Cents) : Cents :=
  min value (max (max costBasis agreed) nonUnitConsideration)

/-- (5)(d): the transferee's capital cost and CCA deemed claimed. -/
def transfereeCapital (capitalCost proceeds : Cents) : Cents × Cents :=
  if proceeds < capitalCost then (capitalCost, capitalCost - proceeds) else (proceeds, 0)

/-! ## Consideration and investors, 132.2(3)(e) to (g) -/

/-- (3)(e): the transferor's cost of consideration received: nil for units of the transferee, value otherwise. -/
def considerationCost (isUnit : Bool) (value : Cents) : Cents := if isUnit then 0 else value

/-- (3)(g)(i): an investor's proceeds for its shares and cost of the units: the shares' cost amount. -/
def investorRollover (sharesCostAmount : Cents) : Cents × Cents := (sharesCostAmount, sharesCostAmount)

/-- (3)(g)(vi)(C): an affiliated investor's proceeds on its first disposition of a unit. -/
def affiliatedProceeds (surrenderToTransfereeForNothing : Bool) (value costAmount : Cents) : Cents :=
  if surrenderToTransfereeForNothing then costAmount else max value costAmount

/-! ## Pools, 132.2(3)(i), (j) -/

/-- (3)(i): the addition to the transferee's refundable capital gains tax on hand: (A − B) × C/D. -/
def rcgtohAddition (rcgtoh refund netToThis netToAll : Cents) : Cents :=
  if netToAll = 0 then 0 else (rcgtoh - refund) * netToThis / netToAll

/-- (3)(j): losses of years beginning before the transfer deductible afterwards. -/
def lossesAfter (beganBeforeTransfer : Bool) (loss : Cents) : Cents := if beganBeforeTransfer then 0 else loss

private theorem nat_frac (a b c : Nat) (h : b ≤ c) : a * b / c ≤ a :=
  Nat.div_le_of_le_mul (by rw [Nat.mul_comm c a]; exact Nat.mul_le_mul_left a h)

theorem rcgtoh_le (r f t a : Cents) (h : t ≤ a) : rcgtohAddition r f t a ≤ r - f := by
  unfold rcgtohAddition; split
  · exact Nat.zero_le _
  · exact nat_frac _ _ _ h

theorem transfer_le_value (v c a n : Cents) : transferAmount v c a n ≤ v := Nat.min_le_left _ _

theorem affiliated_no_loss (s : Bool) (v c : Cents) : c ≤ affiliatedProceeds s v c := by
  unfold affiliatedProceeds; split
  · exact Nat.le_refl _
  · exact Nat.le_max_right _ _

def explain (e : Exchange) : Finding :=
  ⟨e.qualifying,
    [⟨if e.qualifying then "The merger is a qualifying exchange." else "The merger is not a qualifying exchange.",
      "ITA 132.2(1)"⟩], []⟩

end Canteen.ITA.MutualFundMergers
