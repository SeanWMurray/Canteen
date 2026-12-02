import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 219: the branch tax (Part XIV)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-219-1-3.txt`):

**219(1)** A corporation non-resident in a year pays 25% of the excess of (a) its taxable income earned in Canada (its
base amount), (b) its 112 and 115(1)(e) deductions, (d) its taxable capital gains less allowable capital losses (and
111(1)(b) deductions) from taxable Canadian property (by **(1.1)**, only Canadian real property and resource property
and options on them), (e) reimbursed grants, (f) the excess of value over proceeds on dispositions of qualified property
under (l), and (g) last year's (j) allowance; over (h) the Part I, I.3 and VI taxes and provincial income taxes
(proportioned to the base amount without (1.1)), (i) interest and penalties paid on them not deductible, (j) the
allowance for its investment in property in Canada it claims, up to the prescribed amount (Reg. 808), and (l) the excess
of the value of business property transferred to a qualified related Canadian corporation over the paid-up capital and
boot it took back. **(2)** None for a corporation whose principal business throughout the year was transportation,
communications or iron ore mining in Canada, or one exempt under 149.

Treaties commonly reduce the rate (to 5%, 10% or 15%) and exempt a first amount (such as $500,000 under the
Canada–United States convention); both are given. The amounts are given. The tax is rounded down to the cent.
-/

namespace Canteen.ITA.BranchTax

/-- (l): a transfer of business property to a qualified related corporation. -/
structure Transfer where
  fairMarketValue : Cents
  pucIncrease : Cents
  boot : Cents := 0
  /-- (f): the proceeds of disposition. -/
  proceeds : Cents
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  /-- (a), (b). -/
  taxableIncomeEarnedInCanada : Cents
  intercorporateDeductions : Cents := 0
  /-- (d), (1.1): taxable capital gains, allowable capital losses and 111(1)(b) deductions on Canadian real and resource
  property. -/
  taxableGains : Cents := 0
  allowableLosses : Cents := 0
  /-- (e). -/
  reimbursedGrants : Cents := 0
  transfers : List Transfer := []
  /-- (g): the (j) allowance claimed last year. -/
  priorAllowance : Cents := 0
  /-- (h): the Part I, I.3, VI and provincial taxes (without (1.1)), and the base amount without (1.1) (for the
  proportion). -/
  taxes : Cents
  baseWithout : Cents := 0
  /-- (i). -/
  interestAndPenalties : Cents := 0
  /-- (j): carrying on business in Canada at year end; the allowance claimed and the prescribed maximum (Reg. 808). -/
  allowanceClaimed : Cents := 0
  allowanceMaximum : Cents := 0
  carryingOnAtYearEnd : Bool := true
  /-- (2): an exempt corporation. -/
  exempt : Bool := false
  /-- The rate (2,500, or a treaty rate) and a treaty exemption amount. -/
  rateBp : Nat := 2500
  treatyExemption : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (j): the investment allowance. -/
def allowance (f : Facts) : Cents := if f.carryingOnAtYearEnd then min f.allowanceClaimed f.allowanceMaximum else 0

/-- (h): the taxes, proportioned. -/
def taxesDeducted (f : Facts) : Cents :=
  if f.baseWithout = 0 then f.taxes else f.taxes * min f.taxableIncomeEarnedInCanada f.baseWithout / f.baseWithout

/-- (l): the deduction for transfers; (f): the add-back. -/
def transferDeduction (f : Facts) : Cents := (f.transfers.map fun t => t.fairMarketValue - (t.pucIncrease + t.boot)).sum
def transferAddBack (f : Facts) : Cents := (f.transfers.map fun t => t.fairMarketValue - t.proceeds).sum

/-- The additions, (a) to (g). -/
def additions (f : Facts) : Cents :=
  f.taxableIncomeEarnedInCanada + f.intercorporateDeductions + (f.taxableGains - f.allowableLosses) + f.reimbursedGrants +
    transferAddBack f + f.priorAllowance

/-- The deductions, (h) to (l). -/
def deductions (f : Facts) : Cents := taxesDeducted f + f.interestAndPenalties + allowance f + transferDeduction f

/-- The amount subject to the tax (after any treaty exemption). -/
def base (f : Facts) : Cents := (additions f - deductions f) - f.treatyExemption

/-- 219(1), (2): the branch tax. -/
def tax (f : Facts) : Cents := if f.exempt then 0 else base f * f.rateBp / 10000

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨tax f > 0, [
    if f.exempt then ⟨"An exempt corporation.", "ITA 219(2)"⟩
    else ⟨s!"{c (additions f)} less {c (deductions f)} (taxes {c (taxesDeducted f)}, investment allowance {c (allowance f)}), " ++
      s!"less a treaty exemption of {c f.treatyExemption}: {c (base f)} at {f.rateBp / 100}%, {c (tax f)}.", "ITA 219(1)"⟩], []⟩

/-! ## Truths -/

/-- 219(2): an exempt corporation pays none. -/
theorem exempt_none (f : Facts) (h : f.exempt = true) : tax f = 0 := by simp [tax, h]

/-- (j): the allowance is within the prescribed amount. -/
theorem allowance_le (f : Facts) : allowance f ≤ f.allowanceMaximum := by
  unfold allowance; split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

/-- (j), (g): what is allowed this year is added back next year: the allowance only defers. -/
theorem allowance_returns (f : Facts) (g : Facts) (h : g.priorAllowance = allowance f) :
    allowance f ≤ additions g := by
  unfold additions; rw [h]; exact Nat.le_add_left _ _

/-- At 25%, never more than a quarter of the additions. -/
theorem tax_le (f : Facts) (h : f.rateBp = 2500) : tax f ≤ additions f * 2500 / 10000 := by
  unfold tax; split
  · exact Nat.zero_le _
  · rw [h]; exact Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)))

end Canteen.ITA.BranchTax
