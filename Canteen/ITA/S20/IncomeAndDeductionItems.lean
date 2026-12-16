import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S127.ScientificResearch

/-!
# Remaining business inclusions and deductions: 12(1)(d.2), (f), (r), (v), (x.1), (x.2); 20(1)(e.2), (g), (ii),
# (kk), (ll), (m.2), (m.3), (bb), (dd), (ee), (vv)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-12-1-20-1-remaining.txt`):

**12(1)** Business income includes (f) insurance or damage compensation for depreciable property, to the extent spent
in the year, within a reasonable time after the damage, on repairing it; (r) the depreciation, obsolescence or depletion
allowances included in the cost amount of inventory valued at cost at the end of the year (deducted the next year,
**20(1)(ii)**); (v) the excess of the 37(1)(d) to (h) reductions of the SR&ED pool over its (a) to (c.1) additions;
(x.1) fuel tax rebates under Excise Tax Act 68.4(3), and 10 × (A − B) − C: A the 68.4(2) and (3.1) rebates received, B
those repaid, C the rebates deducted under 111(10) for other years; (x.2) refunds and other amounts received in respect
of Crown charges on Canadian resource property or production, not otherwise included; and (d.2) last year's (m.3)
reserve.

**20(1)(m.3)** A reserve for the unamortized premium received on issuing a bond on the re-opening of an earlier issue
on identical terms (other than date and principal), where the original rate was reasonable, the premium is reasonable
and it has been included in income. **(e.2)** The least of (i) the premiums for the year on a life insurance policy
(not an annuity or LIA policy) assigned as required collateral to a restricted financial institution for a borrowing
whose interest is deductible, (ii) the policy's net cost of pure insurance (not for a 10/8 policy after 2013), and
(iii) the part of the lesser that relates to the amount owing during the year. **(g)** A corporation's transfer agent,
dividend agent and listing fees and the cost of printing and issuing its financial reports. **(kk)** Assistance on a tax
or royalty that thereby ceases to be deductible and is included in the cumulative exploration, development or oil and
gas property expense reductions. **(ll)** Repayments of interest on tax refunds that was included in income.
**(m.2)** Repayments of 12(1)(a) amounts included in business income. **(bb)** Fees (not commissions) to investment
counsel for advice on the taxpayer's securities or their administration. **(dd)** Site investigation for a building
for the business. **(ee)** Service connections paid to an arm's length utility, not for property or the supply itself.
**(vv)** Countervailing and anti-dumping duties on property other than depreciable property.

Amounts are given; the (m.3) premium is amortized straight-line over the days from issue to maturity, and the
(e.2)(iii) part is the lesser times the average amount owing over the face amount of the insurance assigned.
-/

namespace Canteen.ITA.IncomeAndDeductionItems

open Canteen
open Canteen.ITA.ScientificResearch (Pool)

/-! ## Inclusions -/

/-- 12(1)(f): the compensation spent on repairs in the year, within a reasonable time. -/
def insuranceSpent (payable spentInYear : Cents) (reasonableTime : Bool) : Cents :=
  if reasonableTime then min payable spentInYear else 0

/-- 12(1)(v): the reductions over the additions (the pool's (c.2) and (c.3) amounts are counted with (c)). -/
def negativePool (p : Pool) : Cents :=
  (p.assistance + p.superAllowance + p.creditsDeducted + p.priorDeductions + p.otherReductions) -
    (p.current + p.capital + p.additions)

structure FuelRebates where
  /-- (i): Excise Tax Act 68.4(3) rebates. -/
  section684_3 : Cents := 0
  /-- A, B, C. -/
  received : Cents := 0
  repaid : Cents := 0
  lossReduction : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 12(1)(x.1). -/
def FuelRebates.inclusion (r : FuelRebates) : Cents := r.section684_3 + (10 * (r.received - r.repaid) - r.lossReduction)

/-- 12(1)(x.2): Crown charge refunds not otherwise included. -/
def crownRebates (received alreadyIncluded : Cents) : Cents := received - alreadyIncluded

/-! ## Bond premiums, 20(1)(m.3), 12(1)(d.2) -/

structure Reopening where
  premium : Cents
  /-- (i) to (vi). -/
  identicalTerms : Bool := true
  reopeningOfIssue : Bool := true
  originalRateReasonable : Bool := true
  premiumReasonable : Bool := true
  premiumIncluded : Bool := true
  /-- Days from issue of the new bond to maturity, and days elapsed at the end of the year. -/
  termDays : Nat
  elapsedDays : Nat
  deriving Repr, DecidableEq, Inhabited

def Reopening.qualifies (r : Reopening) : Bool :=
  r.identicalTerms && r.reopeningOfIssue && r.originalRateReasonable && r.premiumReasonable && r.premiumIncluded

/-- 20(1)(m.3): the unamortized premium at the end of the year. -/
def Reopening.reserve (r : Reopening) : Cents :=
  if !r.qualifies || r.termDays = 0 then 0 else r.premium * (r.termDays - min r.termDays r.elapsedDays) / r.termDays

/-- The year's net: last year's reserve back in (12(1)(d.2)) less this year's reserve. -/
def reserveNet (lastYear thisYear : Cents) : Int := (lastYear : Int) - thisYear

/-! ## Collateral life insurance, 20(1)(e.2) -/

structure Collateral where
  premiums : Cents
  netCostOfPureInsurance : Cents
  annuityOrLia : Bool := false
  /-- (i)(A) to (C): assigned as required collateral to a restricted financial institution for a borrowing whose
  interest is deductible. -/
  requiredCollateral : Bool := true
  interestDeductible : Bool := true
  /-- A 10/8 policy after 2013: no net cost of pure insurance counts. -/
  tenEight : Bool := false
  averageOwing : Cents
  faceAssigned : Cents
  deriving Repr, DecidableEq, Inhabited

def Collateral.deduction (c : Collateral) : Cents :=
  if c.annuityOrLia || !c.requiredCollateral || !c.interestDeductible || c.faceAssigned = 0 then 0
  else
    let lesser := min c.premiums (if c.tenEight then 0 else c.netCostOfPureInsurance)
    min lesser (lesser * min c.averageOwing c.faceAssigned / c.faceAssigned)

/-! ## Other deductions -/

inductive Item where
  /-- (g): a corporation's transfer, dividend agent and listing fees and financial report costs. -/
  | corporateFees (corporation : Bool)
  /-- (ii): last year's 12(1)(r) inclusion. -/
  | inventoryAllowance
  /-- (kk): the assistance was in the resource pools' reductions and the tax or royalty ceased to be deductible. -/
  | resourceAssistance (inPoolReductions notDeductible : Bool)
  /-- (ll): interest on a refund repaid, included in income before. -/
  | interestRepaid (wasIncluded : Bool)
  /-- (m.2): a 12(1)(a) amount repaid. -/
  | advanceRepaid
  /-- (bb): not a commission; to an adviser or administrator of securities, for the taxpayer's securities. -/
  | investmentCounsel (commission : Bool)
  /-- (dd): site investigation for a building for the business. -/
  | siteInvestigation
  /-- (ee): a service connection paid to an arm's length supplier, not for property or the supply. -/
  | serviceConnection (armsLength forPropertyOrSupply : Bool)
  /-- (vv): duties on property other than depreciable property. -/
  | duty (depreciable : Bool)
  deriving Repr, DecidableEq, Inhabited

def Item.deductible : Item → Bool
  | .corporateFees c => c
  | .inventoryAllowance => true
  | .resourceAssistance a b => a && b
  | .interestRepaid w => w
  | .advanceRepaid => true
  | .investmentCounsel c => !c
  | .siteInvestigation => true
  | .serviceConnection a p => a && !p
  | .duty d => !d

def deductions (items : List (Item × Cents)) : Cents := ((items.filter (·.1.deductible)).map (·.2)).sum

/-! ## Truths -/

theorem negative_pool_zero (p : Pool) (h : 0 < p.balance) : negativePool p = 0 := by
  unfold negativePool; unfold Pool.balance at h
  exact Nat.sub_eq_zero_of_le (Nat.le_of_lt (Nat.lt_of_sub_pos h))

theorem collateral_le_premiums (c : Collateral) : c.deduction ≤ c.premiums := by
  unfold Collateral.deduction; split
  · exact Nat.zero_le _
  · exact Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_left _ _)

theorem reserve_le_premium (r : Reopening) : r.reserve ≤ r.premium := by
  unfold Reopening.reserve; split
  · exact Nat.zero_le _
  · rename_i h
    have ht : 0 < r.termDays := Nat.pos_of_ne_zero (fun e => h (by simp [e]))
    exact Nat.div_le_of_le_mul (by
      rw [Nat.mul_comm r.termDays r.premium]; exact Nat.mul_le_mul_left _ (Nat.sub_le _ _))

theorem duty_on_depreciable (x : Cents) : deductions [(.duty true, x)] = 0 := by
  simp [deductions, Item.deductible]

def explain (p : Pool) : Finding :=
  ⟨decide (0 < negativePool p),
    [⟨s!"The SR&ED pool's reductions exceed its additions by {formatCents (negativePool p)}, included in income.",
      "ITA 12(1)(v); 37(1)"⟩], []⟩

end Canteen.ITA.IncomeAndDeductionItems
