import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 18.2: the excessive interest and financing expenses limitation (EIFEL)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-18.2-core.txt`):

**18.2(2)** A taxpayer that is not an excluded entity deducts no part of its interest and financing expenses (in
income, taxable income, or as a capital loss) to the extent of the proportion (A − (B + C + D + E)) / F: A its interest
and financing expenses (IFE); B its ratio of permissible expenses times its adjusted taxable income (or the 18.21 group
ratio amount); C its interest and financing revenues (IFR); D its received capacity (18.2(4)) less its 111(1)(a.1)
deduction; E its absorbed capacity; F the IFE (with controlled foreign affiliates' amounts on another reading).

**18.2(1)** **"interest and financing expenses"** A − B: interest deductible in the year, financing expenses
(20(1)(e) to (f)), the financing part of capital cost allowance and resource deductions, hedging and guarantee costs of
funding, lease financing amounts, and partnership and affiliate shares; less amounts received that reduce the cost of
funding. **"interest and financing revenues"** A − B: interest income, 12(9) and 17.1 amounts, guarantee fees, returns
on financing, lease financing amounts, and partnership and affiliate shares; less amounts paid that reduce that return.
**"adjusted taxable income"** A + B − C: A taxable income less non-capital loss (without 18.2(2), 12(1)(l.2) and
111(1)(a.1)) and 111(1)(a) claims that did not reduce it; B the IFE, capital cost allowance, terminal losses, resource
deductions and the like added back; C the IFR, recapture and the like taken off. **"ratio of permissible expenses"**
40% for a year beginning in the last quarter of 2023, otherwise 30%. **"excess capacity"** ratio × ATI + F − IFE − the
111(1)(a.1) deduction: F the IFR less the ratio times the lesser of the IFR's excess over the IFE and the absolute value
of a negative ATI. **"cumulative unused excess capacity"** the excess capacity of the year and the three before it, as
reduced by capacity transferred and absorbed. **"absorbed capacity"** the lesser of the cumulative unused excess
capacity (absorbed capacity nil) and IFE − (ratio × ATI + IFR). **"excluded entity"** (a) a CCPC whose (and whose
associated corporations') taxable capital employed in Canada (125(5.1)(a) C) is under $50 million; (b) a resident
taxpayer whose group's net IFE (IFE less IFR, financial institutions' IFR left out) is $1 million or less; (c) a
domestic group with under $5 million of foreign affiliate holdings and no significant non-resident owner or
foreign-affiliate interest payee.

**111(8) "restricted interest and financing expense"** what 18.2(2) denies (and 12(1)(l.2) amounts). **111(1)(a.1)**
Restricted amounts of earlier years are deducted up to the excess capacity (computed with no 111(1)(a.1) deduction) and
the received capacity of the year. **257** A formula that would be negative is nil.

The IFE and IFR (each as its A − B), the parts of adjusted taxable income (`AdjustedTaxableIncome` computes them),
the earlier years' remaining excess capacity
and the received capacity are given; the 18.21 group ratio, controlled foreign affiliates and partnerships' shares are
not computed here (the group ratio is in `GroupRatio`: where 18.21(2) applies, its allocated amount is 18.2(2)'s B and absorbed
capacity's, and the excess capacity, and so 111(1)(a.1)'s A, is nil). Products and proportions are rounded down to the cent.
Excluded interest and lease financing amounts are in `ExcludedInterest`.
-/

namespace Canteen.ITA.InterestLimitation

structure Facts where
  /-- "excluded entity" (a): a CCPC throughout, the group's taxable capital employed in Canada under $50 million. -/
  smallCcpc : Bool := false
  /-- (b): the group's IFE less IFR (resident eligible group entities; financial institutions' IFR out). -/
  groupNetIfe : Option Cents := none
  /-- (c): all or substantially all in Canada, foreign affiliates under $5 million, no significant non-resident
  shareholder or beneficiary, no foreign-affiliate interest payee. -/
  domesticGroup : Bool := false
  /-- The ratio of permissible expenses, in basis points (3,000 = 30%; 4,000 for a year beginning in the last quarter of
  2023). -/
  ratioBp : Nat := 3000
  /-- IFE and IFR for the year. -/
  ife : Cents
  ifr : Cents := 0
  /-- ATI A: taxable income less non-capital loss (and 111(1)(a) claims not reducing it), without 18.2(2), 12(1)(l.2),
  111(1)(a.1); positive or negative. -/
  taxableIncome : Int
  /-- ATI B: besides the IFE, capital cost allowance, terminal losses, resource deductions and other add-backs. -/
  addBacks : Cents := 0
  /-- ATI C: besides the IFR, recapture and other deductions. -/
  takeOffs : Cents := 0
  /-- The excess capacity left from each of the three preceding years (after transfers and absorption). -/
  priorCapacity : List Cents := []
  /-- D: received capacity (18.2(4)). -/
  received : Cents := 0
  /-- Restricted interest and financing expenses carried forward from earlier years (111(8)). -/
  restrictedCarried : Cents := 0
  /-- 18.21(2): the amount allocated to the taxpayer under a group ratio election (`GroupRatio`), if one applies. -/
  groupRatioAmount : Option Cents := none
  deriving Repr, DecidableEq, Inhabited

/-- "excluded entity". -/
def excluded (f : Facts) : Bool :=
  f.smallCcpc || (f.groupNetIfe.map fun n => decide (n ≤ 100000000)).getD false || f.domesticGroup

/-- "adjusted taxable income", before section 257: A + B − C, B with the IFE and C with the IFR. -/
def atiRaw (f : Facts) : Int := f.taxableIncome + (f.ife + f.addBacks : Nat) - (f.ifr + f.takeOffs : Nat)

/-- "adjusted taxable income" (257: nil if negative). -/
def ati (f : Facts) : Cents := (atiRaw f).toNat

/-- B: the ratio times adjusted taxable income, or (a) the 18.21(2) amount where the group ratio applies. -/
def permitted (f : Facts) : Cents := match f.groupRatioAmount with
  | some a => a
  | none => f.ratioBp * ati f / 10000

/-- "absorbed capacity": the lesser of the cumulative unused excess capacity of earlier years and IFE − (B + IFR). -/
def absorbed (f : Facts) : Cents := min f.priorCapacity.sum (f.ife - (permitted f + f.ifr))

/-- "excess capacity" F (ii)(A): the absolute value of a negative ATI (otherwise nil). -/
def negativeAti (f : Facts) : Cents := if atiRaw f < 0 then (atiRaw f).natAbs else 0

/-- "excess capacity" F: the IFR less the ratio times the lesser of the IFR's excess over the IFE and a negative ATI. -/
def fTerm (f : Facts) : Cents := f.ifr - f.ratioBp * min (f.ifr - f.ife) (negativeAti f) / 10000

/-- 111(1)(a.1): the restricted amounts of earlier years deducted this year: up to the excess capacity (with no
111(1)(a.1) deduction) and the received capacity. -/
def carriedDeduction (f : Facts) : Cents :=
  min f.restrictedCarried ((if f.groupRatioAmount.isSome then 0 else permitted f + fTerm f - f.ife) + f.received)

/-- 18.2(2): the IFE denied (with F = A, the proportion applies to the whole IFE). -/
def denied (f : Facts) : Cents :=
  if excluded f then 0 else f.ife - (permitted f + f.ifr + (f.received - carriedDeduction f) + absorbed f)

/-- "excess capacity": (a) nil where 18.21(2) applies; (b) ratio × ATI + F − IFE − the 111(1)(a.1) deduction. -/
def excessCapacity (f : Facts) : Cents :=
  if f.groupRatioAmount.isSome then 0 else permitted f + fTerm f - (f.ife + carriedDeduction f)

/-- "cumulative unused excess capacity". -/
def cumulativeCapacity (f : Facts) : Cents := excessCapacity f + f.priorCapacity.sum

/-- The IFE allowed this year. -/
def allowed (f : Facts) : Cents := f.ife - denied f

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨denied f > 0,
    if excluded f then [⟨"An excluded entity: the limitation does not apply.", "ITA 18.2(1) \"excluded entity\", 18.2(2)"⟩]
    else [
      ⟨s!"Adjusted taxable income {c (ati f)}; {f.ratioBp / 100}% of it is {c (permitted f)}; with interest and financing revenues " ++
        s!"of {c f.ifr} and {c (absorbed f)} of earlier years' excess capacity absorbed.", "ITA 18.2(1)"⟩,
      ⟨s!"Of {c f.ife} of interest and financing expenses, {c (denied f)} is denied and carried forward.", "ITA 18.2(2); 111(8)"⟩,
      ⟨s!"Restricted amounts of earlier years deducted: {c (carriedDeduction f)}.", "ITA 111(1)(a.1)"⟩], []⟩

/-! ## Truths -/

/-- Never more denied than the IFE; what is allowed and denied add up to it. -/
theorem denied_le (f : Facts) : denied f ≤ f.ife := by
  unfold denied; split
  · exact Nat.zero_le _
  · exact Nat.sub_le _ _

theorem allowed_add (f : Facts) : allowed f + denied f = f.ife := Nat.sub_add_cancel (denied_le f)

/-- An excluded entity is not limited. -/
theorem excluded_nil (f : Facts) (h : excluded f = true) : denied f = 0 := by simp [denied, h]

/-- IFE within the ratio of adjusted taxable income plus IFR: nothing denied. -/
theorem within_capacity (f : Facts) (h : f.ife ≤ permitted f + f.ifr) : denied f = 0 := by
  unfold denied; split
  · rfl
  · exact Nat.sub_eq_zero_of_le (Nat.le_trans h (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _)))

/-- 18.2(1) "excess capacity" (a): none under a group ratio election. -/
theorem group_no_capacity (f : Facts) (h : f.groupRatioAmount.isSome = true) : excessCapacity f = 0 := by
  simp [excessCapacity, h]

/-- A small CCPC is an excluded entity. -/
theorem small_ccpc (f : Facts) (h : f.smallCcpc = true) : excluded f = true := by simp [excluded, h]

end Canteen.ITA.InterestLimitation
