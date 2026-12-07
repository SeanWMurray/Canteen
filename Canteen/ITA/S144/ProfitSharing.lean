import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Employees profit sharing plans: the plan, the employer's deduction, allocations, receipts, property distributions,
# dividends, foreign tax and ceasing to be a beneficiary: 144

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-144.txt`):

**144(1)** An *employees profit sharing plan* is an arrangement under which an employer must pay amounts computed by
reference to its profits (or those of a non-arm's length corporation) to a trustee for employees, and the trustee has
allocated each year all contributions, all income from the trust's property, all its capital gains and losses, and the
144(9) amounts of employees who left. **(10)** Payments "out of profits" count, if the employer elects. **(2)** The trust
pays no Part I tax. **(5)** The employer deducts what it paid in the year or within 120 days after, to the extent not
deducted before.

**(3)** The employee includes everything allocated in the year, other than for the employee's own payments, capital
gains and taxable Canadian dividends; **(4)** capital gains and losses allocated are the employee's; **(8)** the trust may
allocate its taxable Canadian dividends, each employee being deemed to receive a taxable dividend of the lesser of the
amount allocated to them and what (3) would include without paragraph (e). **(8.1)** Foreign non-business income
designated to an employee is theirs, with the proportionate foreign tax. **(4.2)** The trustee may elect to dispose of
capital property at its value, its cost, or anything between.

**(6), (7)** Amounts received are not income, except the part not shown to come from the employee's payments, amounts
already included, allocated capital gains and dividends (reduced by allocated capital losses). **(7.1)** Property
distributed is disposed of by the trust at its cost amount, and its cost to the beneficiary is its share (by cost amount)
of the part of the distribution so shown. **(9)** An employee who leaves deducts A − B − C/4 − D: contingent allocations
included and never received, less their 82(1)(b) gross-up, a quarter of the (8) dividends, and earlier deductions.
**(11)** On registration as a deferred profit sharing plan the trust's year ends.

Amounts are given; 144(4.1) (a 1971 election) and the exempt capital gains balance (pre-2005) are not encoded.
-/

namespace Canteen.ITA.ProfitSharing

open Canteen

/-! ## The plan, 144(1), (2), (10), (11) -/

structure Plan where
  /-- Payments required by reference to the employer's (or a non-arm's length corporation's) profits, or (10) "out of
  profits" with the employer's election. -/
  profitBased : Bool := true
  outOfProfitsElected : Bool := false
  /-- Every year, all contributions, property income, capital gains and losses, and 144(9) amounts allocated. -/
  allocatesAll : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- (1), (10): an employees profit sharing plan. -/
def Plan.qualifies (p : Plan) : Bool := (p.profitBased || p.outOfProfitsElected) && p.allocatesAll

/-- (2): the trust's Part I tax. -/
def trustTax (p : Plan) (otherwise : Cents) : Cents := if p.qualifies then 0 else otherwise

/-- (11): the trust's year ends on registration as a DPSP. -/
def yearEndsOnRegistration (registeredAsDpsp : Bool) : Bool := registeredAsDpsp

/-! ## The employer, 144(5) -/

structure Payment where
  amount : Cents
  /-- Days after the year's end it was paid (0 if paid in the year). -/
  daysAfter : Nat := 0
  deductedBefore : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (5): the employer's deduction for the year. -/
def employerDeduction (ps : List Payment) : Cents :=
  ((ps.filter fun p => decide (p.daysAfter ≤ 120) && !p.deductedBefore).map (·.amount)).sum

/-! ## Allocations, 144(3), (4), (8), (8.1), (4.2) -/

structure Allocation where
  /-- For the employee's own payments. -/
  ownPayments : Cents := 0
  capitalGains : Cents := 0
  capitalLosses : Cents := 0
  /-- Taxable dividends from taxable Canadian corporations. -/
  dividends : Cents := 0
  /-- (8): the part of the dividends allocated for 144(8). -/
  dividendsFor8 : Cents := 0
  /-- The employer's contributions, property income and everything else. -/
  other : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (3): included in the employee's income. -/
def Allocation.included (a : Allocation) : Cents := a.other

/-- (4): the capital gains and losses that are the employee's. -/
def Allocation.gainsAndLosses (a : Allocation) : Cents × Cents := (a.capitalGains, a.capitalLosses)

/-- (8): the taxable dividend the employee is deemed to receive. -/
def Allocation.deemedDividend (a : Allocation) : Cents := min (a.other + a.dividends) a.dividendsFor8

/-- (8): the trust cannot allocate more than its taxable dividends. -/
def validFor8 (trustDividends : Cents) (as : List Allocation) : Bool :=
  decide ((as.map (·.dividendsFor8)).sum ≤ trustDividends)

/-- (8.1)(b): the employee's share of the trust's foreign non-business-income tax. -/
def foreignTaxShare (trustTax designated trustForeignIncome : Cents) : Cents :=
  if trustForeignIncome = 0 then 0 else trustTax * designated / trustForeignIncome

/-- (4.2): the trustee's designated proceeds, if between the value and the cost. -/
def electedProceeds (value cost designated : Cents) : Option Cents :=
  if min value cost ≤ designated && designated ≤ max value cost then some designated else none

/-! ## Receipts and distributions, 144(6), (7), (7.1) -/

structure Shown where
  ownPayments : Cents := 0
  previouslyIncluded : Cents := 0
  allocatedGains : Cents := 0
  allocatedDividends : Cents := 0
  allocatedLosses : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (7): what can be shown to come from the listed amounts, reduced by allocated capital losses. -/
def Shown.total (s : Shown) : Cents :=
  s.ownPayments + s.previouslyIncluded + s.allocatedGains + s.allocatedDividends - s.allocatedLosses

/-- (6), (7): the part of a receipt included in the beneficiary's income. -/
def receiptIncluded (received : Cents) (s : Shown) : Cents := received - s.total

/-- (7.1)(b): each property's cost to the beneficiary: its share, by cost amount to the trust, of the part shown. -/
def distributedCosts (shownPart : Cents) (costAmounts : List Cents) : List Cents :=
  let total := costAmounts.sum
  costAmounts.map fun c => if total = 0 then 0 else shownPart * c / total

/-- (7.1)(a): the trust's proceeds: the cost amounts. -/
def trustProceeds (costAmounts : List Cents) : Cents := costAmounts.sum

/-! ## Ceasing to be a beneficiary, 144(9) -/

/-- (9): A − B − C/4 − D. -/
def ceasingDeduction (contingentIncluded grossUpPart deemedDividends earlier : Cents) : Cents :=
  contingentIncluded - grossUpPart - deemedDividends / 4 - earlier

theorem nonQualifying_taxed (o : Cents) : trustTax { allocatesAll := false } o = o := rfl

theorem deemed_le (a : Allocation) : a.deemedDividend ≤ a.dividendsFor8 := Nat.min_le_right _ _

theorem receipt_le (r : Cents) (s : Shown) : receiptIncluded r s ≤ r := Nat.sub_le _ _

theorem ceasing_le (a b c d : Cents) : ceasingDeduction a b c d ≤ a := by
  unfold ceasingDeduction
  exact Nat.le_trans (Nat.sub_le _ _) (Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _))

theorem distributed_length (s : Cents) (cs : List Cents) : (distributedCosts s cs).length = cs.length := by
  simp [distributedCosts]

theorem late_payment (a : Cents) : employerDeduction [{ amount := a, daysAfter := 121 }] = 0 := by
  simp [employerDeduction]

def explain (a : Allocation) : Finding :=
  ⟨decide (0 < a.included),
    [⟨s!"The employee includes {formatCents a.included} of the allocation, and is deemed to receive a taxable dividend of {formatCents a.deemedDividend}.",
      "ITA 144(3), (8)"⟩], []⟩

end Canteen.ITA.ProfitSharing
