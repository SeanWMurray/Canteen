import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Penalties: repeated failure to report, false statements and gross negligence, flow-through renunciations, foreign
# reporting and trust returns: 163

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-163.txt`):

**163(1), (1.1)** A person failing to report $500 or more of income in a year, having failed so in one of the three
previous years (and not liable under (2) for it), pays the lesser of 10% of the unreported amount and 50% of the (2)
penalty base for it less the tax withheld on it. **(2)** A person knowingly or with gross negligence making a false
statement or omission in a return pays the greater of $100 and 50% of the tax (net of withholding) attributable to the
understatement and to the deductions falsely claimed, plus the excess of refundable credits and benefits claimed (CCB,
GST credit, the workers' benefit, SR&ED, film, journalism and others) over those allowed. **(2.1), (4)** The
*understatement of income* is unreported income net of deductions wholly applicable to it, deductions claimed beyond
those allowed, and taxable-income deductions (other than losses) claimed beyond those allowed; carrybacks are not
deductible for it; reported taxable income is at least nil. **(2.2) to (2.3)** 25% of the excess of flow-through
renunciations, look-back amounts and assistance known over those reported. **(2.4)** False statements in foreign
reporting: $24,000 for a 233.1 return (reportable transactions with non-residents); the greater of $24,000 and 5% of
contributions (233.2 trusts), of the greatest cost of specified foreign property (233.3), or of the greatest cost of
the foreign affiliate's shares and debt (233.4, including 20% of what controlled foreign affiliates hold, **(2.5)**,
and trusts treated as corporations, **(2.91)**); and the greater of $2,500 and 5% of distributions and loans (233.6).
**(2.6) to (2.9)** Partnerships are persons for this. **(3)** The Minister bears the burden of proof. **(5), (6)**
False statements in, or failure to file, a trust return: the greater of $2,500 and 5% of the trust's greatest property
value in the year. 163(2.901), (2.902) (the 2020 subsidies) are not encoded.

Amounts and the facts are given.
-/

namespace Canteen.ITA.FalseStatements

open Canteen

/-! ## The understatement, 163(2.1), (4) -/

structure Understatement where
  /-- (a): unreported income, and the deductions wholly applicable to it not claimed. -/
  unreported : Cents := 0
  applicableDeductions : Cents := 0
  /-- (b): deductions claimed, and those allowed. -/
  deductionsClaimed : Cents := 0
  deductionsAllowed : Cents := 0
  /-- (c): taxable-income deductions (other than losses) claimed, and those allowed (carrybacks not allowed, (4)). -/
  tiDeductionsClaimed : Cents := 0
  tiDeductionsAllowed : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Understatement.total (u : Understatement) : Cents :=
  (u.unreported - u.applicableDeductions) + (u.deductionsClaimed - u.deductionsAllowed) +
    (u.tiDeductionsClaimed - u.tiDeductionsAllowed)

/-! ## Gross negligence, 163(2) -/

/-- (2)(a): the tax attributable: the net tax with the understatement (and false credits removed) over the net tax as
filed. Given as the two net amounts. -/
def taxAttributable (netTaxCorrected netTaxAsFiled : Cents) : Cents := netTaxCorrected - netTaxAsFiled

/-- (2)(c) to (i): refundable credits and benefits claimed over those allowed. -/
def creditsOverclaimed (credits : List (Cents × Cents)) : Cents := (credits.map fun (c, a) => c - a).sum

/-- (2): the penalty. -/
def grossNegligencePenalty (taxAttrib overclaimed : Cents) : Cents := max 100_00 ((taxAttrib + overclaimed) / 2)

/-! ## Repeated failure to report, 163(1), (1.1) -/

/-- (1): liable: $500 or more unreported now and in one of the three previous years, and not liable under (2). -/
def repeatedLiable (unreported : Cents) (priorUnreported : List Cents) (grossNegligence : Bool) : Bool :=
  decide (500_00 ≤ unreported) && (priorUnreported.take 3).any (fun p => decide (500_00 ≤ p)) && !grossNegligence

/-- (1.1): the lesser of 10% of the amount and 50% of the (2) base for it less tax withheld on it. -/
def repeatedPenalty (unreported base withheld : Cents) : Cents := min (unreported / 10) ((base - withheld) / 2)

/-! ## Flow-through shares, 163(2.2), (2.22), (2.3) -/

/-- 25% of what was (or ought to have been) known over what was reported. -/
def flowThroughPenalty (known reported : Cents) : Cents := (known - reported) / 4

/-! ## Foreign reporting, 163(2.4), (2.5), (2.91) -/

inductive Return where
  /-- 233.1: reportable transactions with related non-residents. -/
  | t106
  /-- 233.2: contributions to a non-resident trust. -/
  | t1141 (contributions : Cents)
  /-- 233.3: specified foreign property, its greatest total cost in the year. -/
  | t1135 (greatestCost : Cents)
  /-- 233.4: a foreign affiliate, the greatest cost of its shares and debt held directly and the cost held through
  controlled foreign affiliates. -/
  | t1134 (directCost cfaCost : Cents)
  /-- 233.6: distributions from and debts to a non-resident trust. -/
  | t1142 (distributions debts : Cents)
  deriving Repr, DecidableEq, Inhabited

/-- (2.4): the penalty for a false statement or omission, knowingly or with gross negligence. -/
def foreignPenalty : Return → Cents
  | .t106 => 24000_00
  | .t1141 c => max 24000_00 (c / 20)
  | .t1135 g => max 24000_00 (g / 20)
  | .t1134 d cfa => max 24000_00 ((d + cfa / 5) / 20)
  | .t1142 dist debt => max 2500_00 ((dist + debt) / 20)

/-- (2.91): a beneficiary's deemed shares of a non-resident trust (out of 100), and their cost each. -/
def trustShares (interestValue totalValue : Cents) : Nat × Cents :=
  if totalValue = 0 then (0, 0)
  else
    let n := 100 * interestValue / totalValue
    (n, if n = 0 then 0 else interestValue / n)

/-! ## Trust returns, 163(5), (6) -/

/-- (6): the greater of $2,500 and 5% of the trust's greatest property value in the year. -/
def trustReturnPenalty (greatestValue : Cents) : Cents := max 2500_00 (greatestValue / 20)

theorem gn_floor (t o : Cents) : 100_00 ≤ grossNegligencePenalty t o := Nat.le_max_left _ _

theorem repeated_le_tenth (u b w : Cents) : repeatedPenalty u b w ≤ u / 10 := Nat.min_le_left _ _

private theorem nat_floor (x : Nat) : 250000 ≤ max 2400000 x := Nat.le_trans (by decide) (Nat.le_max_left _ _)

theorem foreign_floor (r : Return) : 2500_00 ≤ foreignPenalty r := by
  cases r with
  | t106 => decide
  | t1141 c => exact nat_floor _
  | t1135 g => exact nat_floor _
  | t1134 d c => exact nat_floor _
  | t1142 a b => exact Nat.le_max_left _ _

def explain (taxAttrib overclaimed : Cents) : Finding :=
  ⟨true, [⟨s!"Gross negligence penalty: {formatCents (grossNegligencePenalty taxAttrib overclaimed)}.", "ITA 163(2)"⟩], []⟩

end Canteen.ITA.FalseStatements
