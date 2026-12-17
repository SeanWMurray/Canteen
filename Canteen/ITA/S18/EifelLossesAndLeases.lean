import Canteen.ITA.S88.WindUpInterestCapacity

/-!
# Subsection 18.2(1): specified pre-regime losses and the adjusted taxable income add-backs for loss carryforwards,
# excluded leases and special purpose loss corporations

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-18.2-1-preregime-lease-splc.txt`; the
"adjusted taxable income" definition is in `statute/ITA-18.2-core.txt`):

**"adjusted taxable income" B (h)** For a 111(1)(a) deduction of a non-capital loss of another year (other than a
specified pre-regime loss), I × J ÷ K is added back: I the deduction, J the lesser of the loss and W − X − Y (the
interest and financing expenses, capital cost allowance and like amounts in the loss year, less its interest and
financing revenues and like amounts), K the loss. **(i)** For a specified pre-regime loss, 25% of the deduction is added
back instead.

**"specified pre-regime loss"** a non-capital loss of a year ending before February 4, 2022, for which the taxpayer
elects, by its filing-due date for the year, in prescribed manner, specifying the loss, its 111(1)(a) deductions of it for
the year and each earlier year, and its adjusted taxable income for the year.

**"excluded lease"** a lease (a) to which 16.1(1) applies, (b) not for a term of more than one year, or (c) of property
worth $25,000 or less when the lease was entered into, or exempt property throughout the year (Regulation 1100(1.11),
(1.13)). Its lease financing amounts are left out of interest and financing expenses and revenues.

**"special purpose loss corporation"** a corporation that (a) is an eligible group entity of a financial holding
corporation to which it pays interest in the year, (b) exists solely to generate a loss from that interest, and (c) would
have a loss from it used only by financial institution group entities of its group. It is named in "excluded interest"
and in the 18.2(4) transfers of capacity, beside financial institution group entities.

Dates are yyyymmdd; W, X, Y, the losses, the deductions and the lease facts are given; products are rounded down.
-/

namespace Canteen.ITA.EifelLossesAndLeases

open Canteen

/-! ## Loss carryforwards in adjusted taxable income, (h) and (i) -/

structure LossClaim where
  /-- I: the 111(1)(a) deduction of the loss in the year. -/
  deducted : Cents
  /-- K: the non-capital loss of the loss year. -/
  loss : Cents
  /-- W, X, Y of (h), for the loss year. -/
  w : Cents := 0
  x : Cents := 0
  y : Cents := 0
  /-- The last day of the loss year (yyyymmdd). -/
  lossYearEnd : Nat
  /-- The election, filed by the filing-due date for the year, specifying the loss, the deductions and adjusted
  taxable income. -/
  elected : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- "specified pre-regime loss". -/
def LossClaim.preRegime (c : LossClaim) : Bool := decide (c.lossYearEnd < 20220204) && c.elected

/-- (h) or (i): what the claim adds to adjusted taxable income. -/
def LossClaim.addition (c : LossClaim) : Cents :=
  if c.preRegime then c.deducted * 25 / 100 else WindUpInterestCapacity.additionH c.deducted c.loss c.w c.x c.y

def totalAddition (cs : List LossClaim) : Cents := (cs.map (·.addition)).sum

/-! ## Excluded leases -/

structure Lease where
  /-- (a): 16.1(1) applies (the lessee's election to treat the lease as a purchase financed by a loan). -/
  s16_1 : Bool := false
  /-- (b): not for a term of more than one year. -/
  shortTerm : Bool := false
  /-- (c)(i): the property's value when the lease was entered into. -/
  valueAtStart : Cents
  /-- (c)(ii): exempt property throughout the year. -/
  exemptProperty : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Lease.excluded (l : Lease) : Bool := l.s16_1 || l.shortTerm || decide (l.valueAtStart ≤ 2500000) || l.exemptProperty

/-- The lease financing amount counted in interest and financing expenses (or revenues). -/
def Lease.counted (l : Lease) (leaseFinancingAmount : Cents) : Cents := if l.excluded then 0 else leaseFinancingAmount

/-! ## Special purpose loss corporations -/

def specialPurposeLossCorporation (groupEntityPayingFinancialHolding solelyForLoss usedOnlyByFinancialGroup : Bool) : Bool :=
  groupEntityPayingFinancialHolding && solelyForLoss && usedOnlyByFinancialGroup

def explain (c : LossClaim) : Finding :=
  let m := formatCents
  ⟨c.preRegime, [
    if c.preRegime then
      ⟨s!"The loss is a specified pre-regime loss (a year ending before February 4, 2022, elected on): 25% of the {m c.deducted} deducted, {m c.addition}, is added back.", "ITA 18.2(1) \"adjusted taxable income\" (i), \"specified pre-regime loss\""⟩
    else
      ⟨s!"I × J ÷ K = {m c.deducted} × min({m c.loss}, W − X − Y) ÷ {m c.loss} = {m c.addition} is added back.", "ITA 18.2(1) \"adjusted taxable income\" (h)"⟩], []⟩

/-! ## Truths -/

/-- A loss of a year ending on or after February 4, 2022 is never a specified pre-regime loss. -/
theorem late_not_preregime (c : LossClaim) (h : 20220204 ≤ c.lossYearEnd) : c.preRegime = false := by
  simp [LossClaim.preRegime]; omega

/-- (h) never adds back more than was deducted. -/
theorem h_le (c : LossClaim) (h : c.preRegime = false) : c.addition ≤ c.deducted := by
  simp only [LossClaim.addition, h, Bool.false_eq_true, ite_false, WindUpInterestCapacity.additionH]
  split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm]; exact Nat.mul_le_mul_right _ (Nat.min_le_left _ _))

/-- (i): a pre-regime loss adds back exactly a quarter, whatever its loss year's interest. -/
theorem preregime_quarter (c : LossClaim) (h : c.preRegime = true) : c.addition = c.deducted * 25 / 100 := by
  simp [LossClaim.addition, h]

/-- An excluded lease's lease financing amount never counts. -/
theorem excluded_nothing (l : Lease) (a : Cents) (h : l.excluded = true) : l.counted a = 0 := by
  simp [Lease.counted, h]

/-- `explain` concludes whether the loss is a specified pre-regime loss. -/
theorem explain_sound (c : LossClaim) : (explain c).conclusion = c.preRegime := rfl

end Canteen.ITA.EifelLossesAndLeases
