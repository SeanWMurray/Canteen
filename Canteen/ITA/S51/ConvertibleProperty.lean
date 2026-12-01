import Canteen.ITA.S85.TransferToCorporation

/-!
# Section 51: convertible property

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-51-1-2-4.txt` and `statute/ITA-51-3.txt`):

**51(1)** Where a share of a corporation is acquired by a taxpayer from the corporation in exchange
for (a) another share of the corporation, or (b) a bond, debenture or note of the corporation whose
terms confer the right to make the exchange, each capital property of the taxpayer (a "convertible
property"), and no consideration other than the share is received, (c) the exchange is deemed not to
be a disposition of the convertible property, and (d) the shares of each class acquired cost
A × B / C: the convertible property's adjusted cost base, times their value over the value of all
the shares acquired; (d.1) A × B / C is deducted from each share's adjusted cost base, A the 53(2)(g.1) amounts deducted
from the convertible property, B the share's value and C all the shares' value, and (d.2) added back; (e) for 74.4 and
74.5, the exchange is a transfer of the convertible property to the corporation; and (f) if the convertible property
was taxable Canadian property, the share is taxable Canadian property for 60 months after the exchange.

**51(2)** Where the convertible property was worth more than the shares and part of the excess (the
gift portion) is a benefit the taxpayer desired to confer on a related person, (d) the taxpayer is
deemed to have disposed of it for the lesser of its adjusted cost base plus the gift portion and its
value, (e) any capital loss is nil, and (f) the shares cost the lesser of the adjusted cost base and
their value plus the loss denied, shared by value.

**51(3)** Where 51(1) applies to an exchange of shares, the paid-up capital of each class is reduced by (A − B) × C / A,
A the increase in paid-up capital of all classes, B the old shares' paid-up capital, C the class's increase; and the
lesser of the dividends deemed by 84(3), (4) and (4.1) on the class beyond those that would have been deemed without
the reduction, and the reductions, is added back.

**51(4)** Neither applies to an exchange to which 85(1), 85(2) or section 86 applies.

Whether the exchange meets 51(1) is a fact; whether part of an excess is a benefit to a related
person is a fact or a judgment call. Proportions are rounded down to the cent. (d.1) and (d.2) cancel in the adjusted
cost base; they are encoded to show it. For (f), the time since the exchange is in whole months; "within 60 months"
is read as fewer than 60 whole months.
-/

namespace Canteen.ITA.ConvertibleProperty

open TransferToCorporation (ShareClass)

structure Facts where
  /-- The convertible property, e.g. `"the class A shares of Opco"`. -/
  description : String
  /-- (a), (b): capital property that is a share of the corporation, or its convertible debt. -/
  convertible : Bool := true
  /-- Only shares of the corporation are received for it. -/
  onlyShares : Bool := true
  /-- 51(4): 85(1), 85(2) or section 86 applies. -/
  otherRollover : Bool := false
  adjustedCostBase : Cents
  fairMarketValue : Cents
  newShares : List ShareClass
  benefit : Answer := .fact false
  /-- 51(3): the convertible property is a share (51(1)(a)), not debt. -/
  isShare : Bool := true
  /-- 51(3) B: the old shares' paid-up capital immediately before the exchange. -/
  paidUpCapital : Cents := 0
  deriving Repr, Inhabited

def applies (f : Facts) : Bool := f.convertible && f.onlyShares && !f.otherRollover

def newTotal (f : Facts) : Cents := (f.newShares.map (·.fairMarketValue)).sum

/-- 51(2): the gift portion, where the benefit test is met. -/
def gift (f : Facts) : Cents := if applies f && f.benefit.value then f.fairMarketValue - newTotal f else 0

/-- 51(1)(c), 51(2)(d): the disposition, if any. None where 51(1) applies with no gift portion. -/
def disposition (f : Facts) : Option CapitalGains.Disposition :=
  if !applies f then
    some { description := f.description, proceeds := f.fairMarketValue, adjustedCostBase := f.adjustedCostBase }
  else if gift f > 0 then
    some { description := f.description, proceeds := min (f.adjustedCostBase + gift f) f.fairMarketValue,
           adjustedCostBase := f.adjustedCostBase, lossNil := true }
  else none

/-- 51(1)(d), 51(2)(f): the total cost of the shares acquired. -/
def costTotal (f : Facts) : Cents :=
  if !applies f then newTotal f
  else if gift f > 0 then min f.adjustedCostBase (newTotal f + (f.adjustedCostBase - min (f.adjustedCostBase + gift f) f.fairMarketValue))
  else f.adjustedCostBase

/-- The cost of the shares of one class, by value. -/
def cost (f : Facts) (c : ShareClass) : Cents := if newTotal f = 0 then 0 else costTotal f * c.fairMarketValue / newTotal f

/-- 51(1)(d.1): the deduction from a share of value `v`, A the 53(2)(g.1) amounts. -/
def g1Deduction (f : Facts) (g1 v : Cents) : Cents := if newTotal f = 0 then 0 else g1 * v / newTotal f

/-- 51(1)(d.1), (d.2): a share's adjusted cost base after the deduction and the addition. -/
def afterG1 (f : Facts) (acb g1 v : Cents) : Cents := acb - g1Deduction f g1 v + g1Deduction f g1 v

/-- 51(1)(e): for 74.4 and 74.5, the exchange is a transfer of the convertible property to the corporation. -/
def transferFor74_4 (f : Facts) : Bool := applies f

/-- 51(1)(f): the share is deemed taxable Canadian property, `months` whole months after the exchange. -/
def deemedTCP (f : Facts) (convertibleWasTCP : Bool) (months : Nat) : Bool :=
  applies f && convertibleWasTCP && decide (months < 60)

/-- 51(3)(a): A, and the reduction for a class. -/
def pucA (f : Facts) : Cents := (f.newShares.map (·.paidUpCapitalIncrease)).sum
def pucReduction (f : Facts) (s : ShareClass) : Cents :=
  if !(applies f && f.isShare) || pucA f = 0 then 0 else (pucA f - f.paidUpCapital) * s.paidUpCapitalIncrease / pucA f

/-- 51(3)(b): the lesser of the excess deemed dividends and the reduction. -/
def pucAddBack (f : Facts) (s : ShareClass) (deemed deemedWithoutReduction : Cents) : Cents :=
  min (deemed - deemedWithoutReduction) (pucReduction f s)

/-- 51(3): a class's paid-up capital. -/
def paidUpCapitalOf (f : Facts) (s : ShareClass) (deemed deemedWithoutReduction : Cents := 0) : Cents :=
  s.paidUpCapitalIncrease - pucReduction f s + pucAddBack f s deemed deemedWithoutReduction

/-! ## Truths about convertible property -/

/-- **No disposition.** A conversion with no gift portion is not a disposition, and the new shares
take over the cost. -/
theorem no_disposition (f : Facts) (ha : applies f = true) (h : f.benefit.value = false) :
    disposition f = none ∧ costTotal f = f.adjustedCostBase := by
  have hg : gift f = 0 := by simp [gift, h]
  simp [disposition, costTotal, ha, hg]

/-- 51(4): never with 85(1), 85(2) or 86. -/
theorem not_with_rollover (f : Facts) (h : f.otherRollover = true) : applies f = false := by
  simp [applies, h]

/-- 51(1)(d.1), (d.2): the deduction and the addition cancel. -/
theorem g1_cancel (f : Facts) (acb g1 v : Cents) (h : g1Deduction f g1 v ≤ acb) : afterG1 f acb g1 v = acb :=
  Nat.sub_add_cancel h

/-- 51(1)(f): never taxable Canadian property by deeming after 60 months. -/
theorem tcp_expires (f : Facts) (b : Bool) (m : Nat) (h : 60 ≤ m) : deemedTCP f b m = false := by
  simp [deemedTCP, Nat.not_lt.mpr h]

/-- 51(3)(a): the reduction is never more than the class's increase. -/
theorem pucReduction_le (f : Facts) (s : ShareClass) : pucReduction f s ≤ s.paidUpCapitalIncrease := by
  unfold pucReduction; split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (Nat.mul_le_mul_right _ (Nat.sub_le _ _))

private theorem sub_add_min (i r x : Nat) (h : r ≤ i) : i - r + min x r ≤ i := by omega

/-- 51(3): never more paid-up capital than the increase. -/
theorem paidUpCapitalOf_le (f : Facts) (s : ShareClass) (d w : Cents) : paidUpCapitalOf f s d w ≤ s.paidUpCapitalIncrease :=
  sub_add_min _ _ _ (pucReduction_le f s)

/-- 51(3) is for share conversions only: converting debt grinds nothing. -/
theorem debt_no_grind (f : Facts) (s : ShareClass) (h : f.isShare = false) : pucReduction f s = 0 := by
  simp [pucReduction, h]

end Canteen.ITA.ConvertibleProperty
