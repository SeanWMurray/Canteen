import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsection 13(7)(a) to (e): change of use, mixed use, and non-arm's length transfers of depreciable property

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-13-7.txt`):

**13(7)** For capital cost allowance and recapture (subject to 70(13)): (a) property acquired to earn income and later
used for another purpose is disposed of at its fair market value then, and reacquired at that value; (b) property
acquired for another purpose and later used to earn income is acquired then at the lesser of (i) its value and (ii)
its cost plus 1/2 of the excess of its value over the total of that cost and twice any capital gains deduction
claimed on that excess; (c) property regularly used partly to earn income is acquired for income in that proportion,
at that proportion of its capital cost, and on a disposition, for that proportion of the proceeds; (d) on a change in
that proportion, (i) an increase is an acquisition at the increase's proportion of the lesser of value and cost, plus
1/2 of the excess of the 45(1)(c)(ii) proceeds over that proportion of the cost and twice any capital gains deduction
claimed, and (ii) a decrease is a disposition for the decrease's proportion of the value; (e) depreciable property
acquired (other than on death) from a non-arm's length person who held it as capital property, at more than the
transferor's cost or capital cost, is acquired at (i), for a resident individual (or partnership with one) as
transferor, the transferor's cost plus 1/2 of its proceeds over the total of its cost, twice any capital gains
deduction claimed, and any 110.6(21) reduction, or (ii), otherwise, its cost plus 1/2 of its proceeds over its cost.

Use proportions are fractions. The 45(1)(c)(ii) proceeds, the capital gains deductions claimed and the 110.6(21) amount
are given. The 1/2 is applied in cents, rounded down. 13(7)(e)(iii) and (f) are in `CostStepAndTerminalLoss`, (g) and
(i)(i) in `PassengerVehicles`, and (h) and (i)(ii) in `VehicleDisposition`.
-/

namespace Canteen.ITA.ChangeOfUse

/-- (a): from income-earning to another use: proceeds and new cost, both the value. -/
def toPersonal (value : Cents) : Cents × Cents := (value, value)

/-- (b): from another use to income-earning: the capital cost. -/
def toIncome (value cost cgDeduction : Cents) : Cents :=
  min value (cost + (value - (cost + 2 * cgDeduction)) / 2)

/-- A use proportion, as a fraction. -/
structure Share where
  num : Nat
  den : Nat
  deriving Repr, DecidableEq, Inhabited

def Share.of (s : Share) (x : Cents) : Cents := if s.den = 0 then 0 else x * s.num / s.den

/-- (c): the income-earning part's capital cost, and its proceeds on a disposition. -/
def mixedUse (s : Share) (capitalCost proceeds : Cents) : Cents × Cents := (s.of capitalCost, s.of proceeds)

/-- (d)(i): an increase in income use: the capital cost of the further part acquired. -/
def increase (s : Share) (value cost proceeds45 cgDeduction : Cents) : Cents :=
  s.of (min value cost) + (proceeds45 - (s.of cost + 2 * cgDeduction)) / 2

/-- (d)(ii): a decrease in income use: the proceeds of the part disposed of. -/
def decrease (s : Share) (value : Cents) : Cents := s.of value

/-- (e): a transfer from a non-arm's length person who held the property as capital property. -/
structure Transfer where
  /-- The taxpayer's cost, without (e). -/
  cost : Cents
  /-- The transferor's cost (or capital cost) and proceeds. -/
  transferorCost : Cents
  transferorProceeds : Cents
  /-- (i): the transferor is an individual resident in Canada (or a partnership with such a member). -/
  residentIndividual : Bool := true
  /-- (i)(B)(III), (IV): the capital gains deductions claimed on the gain, and any 110.6(21) reduction. -/
  cgDeduction : Cents := 0
  reduction110_6_21 : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (e)(i), (ii): the taxpayer's capital cost. -/
def Transfer.capitalCost (t : Transfer) : Cents :=
  if t.cost ≤ t.transferorCost then t.cost
  else if t.residentIndividual then
    t.transferorCost + (t.transferorProceeds - (t.transferorCost + 2 * t.cgDeduction + t.reduction110_6_21)) / 2
  else t.transferorCost + (t.transferorProceeds - t.transferorCost) / 2

def explain (t : Transfer) : Finding :=
  let c := formatCents
  ⟨t.capitalCost < t.cost, [
    ⟨s!"Bought for {c t.cost} from a non-arm's length person whose cost was {c t.transferorCost}: the capital cost is " ++
      s!"{c t.capitalCost}, the transferor's cost plus the taxed half of its gain.", "ITA 13(7)(e)"⟩], []⟩

/-! ## Truths -/

/-- (b): never more than the value. -/
theorem toIncome_le (value cost cg : Cents) : toIncome value cost cg ≤ value := Nat.min_le_left _ _

/-- (b): on a change to income use at a value at or below cost, the capital cost is the value. -/
theorem toIncome_loss (value cost cg : Cents) (h : value ≤ cost) : toIncome value cost cg = value :=
  Nat.min_eq_left (Nat.le_trans h (Nat.le_add_right _ _))

/-- (c): the income-earning part never exceeds the whole. -/
theorem mixed_le (s : Share) (h : s.num ≤ s.den) (x : Cents) : s.of x ≤ x := by
  unfold Share.of; split
  · exact Nat.zero_le _
  · rename_i hd
    calc x * s.num / s.den ≤ x * s.den / s.den := Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
      _ = x := Nat.mul_div_cancel _ (Nat.pos_of_ne_zero hd)

/-- (e): a purchase at no more than the transferor's cost is unchanged. -/
theorem transfer_at_cost (t : Transfer) (h : t.cost ≤ t.transferorCost) : t.capitalCost = t.cost := by
  simp [Transfer.capitalCost, h]

/-- (e)(ii): only half the transferor's gain is added. -/
theorem transfer_half (t : Transfer) (h : t.transferorCost < t.cost) (hr : t.residentIndividual = false) :
    t.capitalCost = t.transferorCost + (t.transferorProceeds - t.transferorCost) / 2 := by
  simp [Transfer.capitalCost, Nat.not_le.mpr h, hr]

end Canteen.ITA.ChangeOfUse
