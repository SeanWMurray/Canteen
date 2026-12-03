import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 143.2: tax shelter investments: limited-recourse amounts and at-risk adjustments

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-143.2.txt`):

**143.2(6)** The expenditure on a tax shelter investment (a 237.1(1) tax shelter, or a partnership interest linked to
one) is reduced by (i) the limited-recourse amounts of the taxpayer and non-arm's length persons that relate to it,
(ii) its at-risk adjustment, and (iii) those of arm's length holders of interests in the taxpayer.

**(1) "limited-recourse amount"** The unpaid principal of debt for which recourse is limited. **(7)** Any debt is
deemed one unless (a) bona fide written arrangements made when it arose provide for repayment of it and its interest
within a reasonable period of at most ten years (**(12)** a series of loans and repayments longer than ten years does not
count), and (b) interest at least at the lesser of the prescribed rates then and from time to time is payable at least
annually and paid within 60 days after each year end. **(8)** A partnership's debt is one if recourse against any member
is limited. **(11)** A debt that is one only because of (7) or (8) is not if repaid within 60 days after it arose (not
with limited-recourse money, nor as part of a longer series). **(13)** Nor may information about it be kept abroad where
the Minister cannot obtain it.

**(2) "at-risk adjustment"** Any amount or benefit the taxpayer or a non-arm's length person is entitled to, in any
form, to reduce the impact of a loss on the expenditure or on holding or disposing of the property. **(3)** Not resource
assistance already reducing the pools, arm's length liability insurance, death benefits, amounts outside the
expenditure, or excluded flow-through share obligations. **(4)** A right to acquire property is worth at least its fair
market value; **(5)** a guarantee of a loan, at least what is outstanding on the loan.

**(9), (10)** Repaying principal of such a loan or limited-recourse debt makes the expenditure, to that extent, at that
time.
-/

namespace Canteen.ITA.TaxShelterInvestments

/-! ## Limited-recourse amounts: (1), (7), (8), (11) to (13) -/

structure Debt where
  unpaid : Cents
  /-- Recourse is in fact limited (the definition). -/
  recourseLimited : Bool := false
  /-- (7)(a): the years of the bona fide written repayment arrangement made when the debt arose (none if there was
  none), and (12) whether it is part of a longer series. -/
  repaymentYears : Option Nat
  longSeries : Bool := false
  /-- (7)(b): interest at least at the prescribed rate, payable annually, and paid within 60 days of each year end. -/
  interestTerms : Bool
  /-- (8): the debtor is a partnership and recourse against a member is limited. -/
  memberLimited : Bool := false
  /-- (11): repaid within 60 days of arising, not with limited-recourse money, and not part of a longer series. -/
  promptlyRepaid : Bool := false
  /-- (13): information about it is abroad, not provided, and not obtainable under a treaty. -/
  hiddenAbroad : Bool := false
  deriving Repr

/-- (7): the debt is deemed limited-recourse. -/
def Debt.deemed (d : Debt) : Bool :=
  let arranged := match d.repaymentYears with
    | some n => decide (n ≤ 10) && !d.longSeries
    | none => false
  !(arranged && d.interestTerms)

def Debt.limitedRecourse (d : Debt) : Bool :=
  d.recourseLimited || ((d.deemed || d.memberLimited) && !d.promptlyRepaid) || d.hiddenAbroad

def Debt.amount (d : Debt) : Cents := if d.limitedRecourse then d.unpaid else 0

/-! ## At-risk adjustments: (2) to (5) -/

inductive Protection where
  /-- A reimbursement, compensation, revenue guarantee, loan or other benefit. -/
  | benefit (amount : Cents)
  /-- (4): a right to acquire property. -/
  | rightToAcquire (stated fairMarketValue : Cents)
  /-- (5): a guarantee or indemnity of a loan: its unpaid amount and other amounts outstanding. -/
  | guarantee (stated unpaid outstanding : Cents)
  /-- (3): resource assistance in the pools, arm's length liability insurance, death, amounts outside the
  expenditure, excluded obligations. -/
  | excepted
  deriving Repr

def Protection.amount : Protection → Cents
  | .benefit a => a
  | .rightToAcquire s v => max s v
  | .guarantee s u o => max s (u + o)
  | .excepted => 0

/-! ## The reduction: (6), (9), (10) -/

structure Expenditure where
  amount : Cents
  /-- (6)(b)(i): debts of the taxpayer and non-arm's length persons relating to it. -/
  debts : List Debt
  protections : List Protection
  /-- (6)(b)(iii): amounts determined for arm's length holders of interests in the taxpayer. -/
  upperTier : Cents := 0
  deriving Repr

def Expenditure.limitedRecourse (e : Expenditure) : Cents := (e.debts.map (·.amount)).sum

def Expenditure.atRisk (e : Expenditure) : Cents := (e.protections.map (·.amount)).sum

/-- (6): the expenditure as reduced. -/
def Expenditure.reduced (e : Expenditure) : Cents :=
  e.amount - (e.limitedRecourse + e.atRisk + e.upperTier)

/-- (10): repaying principal of a debt. -/
def Debt.repay (d : Debt) (paid : Cents) : Debt := { d with unpaid := d.unpaid - paid }

/-- (6.1): the limited-recourse debt in respect of a gift or contribution, with guaranteed debts. -/
def giftDebt (debts : List Debt) (guaranteed : Cents) : Cents := (debts.map (·.amount)).sum + guaranteed

def Expenditure.explain (e : Expenditure) : Finding :=
  ⟨e.reduced < e.amount, [⟨s!"Expenditure of {formatCents e.amount} reduced to {formatCents e.reduced} by limited-recourse amounts and at-risk adjustments.",
    "ITA 143.2(6)"⟩], []⟩

/-! ## Results -/

theorem reduced_le (e : Expenditure) : e.reduced ≤ e.amount := Nat.sub_le _ _

/-- Full recourse, a written repayment plan of ten years or less and proper interest: not limited-recourse. -/
theorem commercial (d : Debt) (n : Nat) (h1 : d.recourseLimited = false) (h2 : d.repaymentYears = some n)
    (h3 : n ≤ 10) (h4 : d.longSeries = false) (h5 : d.interestTerms = true) (h6 : d.memberLimited = false)
    (h7 : d.hiddenAbroad = false) : d.amount = 0 := by
  simp [Debt.amount, Debt.limitedRecourse, Debt.deemed, h1, h2, h3, h4, h5, h6, h7]

/-- (11): prompt repayment rescues a debt caught only by (7) or (8). -/
theorem prompt (d : Debt) (h1 : d.recourseLimited = false) (h2 : d.promptlyRepaid = true)
    (h3 : d.hiddenAbroad = false) : d.amount = 0 := by
  simp [Debt.amount, Debt.limitedRecourse, h1, h2, h3]

/-- But not a debt whose recourse is actually limited. -/
theorem actual (d : Debt) (h : d.recourseLimited = true) : d.amount = d.unpaid := by
  simp [Debt.amount, Debt.limitedRecourse, h]

/-- (13): hidden abroad, always. -/
theorem hidden (d : Debt) (h : d.hiddenAbroad = true) : d.amount = d.unpaid := by
  simp [Debt.amount, Debt.limitedRecourse, h]

/-- (5): a guarantee counts for at least the debt outstanding. -/
theorem guarantee_ge (s u o : Cents) : u + o ≤ (Protection.guarantee s u o).amount := Nat.le_max_right _ _

/-- (4): a right to acquire property counts for at least the property's value. -/
theorem right_ge (s v : Cents) : v ≤ (Protection.rightToAcquire s v).amount := Nat.le_max_right _ _

private theorem sub_mono (a x y : Nat) (h : y ≤ x) : a - x ≤ a - y := by omega

private theorem repay_le (d : Debt) (p : Cents) : (d.repay p).amount ≤ d.amount := by
  unfold Debt.amount
  rw [show (d.repay p).limitedRecourse = d.limitedRecourse from rfl]
  split
  · exact Nat.sub_le _ _
  · exact Nat.le_refl _

/-- (10): repaying a debt never reduces the recognized expenditure. -/
theorem repay_mono (e : Expenditure) (d : Debt) (ds : List Debt) (p : Cents) :
    ({ e with debts := d :: ds } : Expenditure).reduced ≤ ({ e with debts := d.repay p :: ds } : Expenditure).reduced := by
  unfold Expenditure.reduced Expenditure.limitedRecourse
  simp only [List.map_cons, List.sum_cons]
  apply sub_mono
  exact Nat.add_le_add_right (Nat.add_le_add_right (Nat.add_le_add_right (repay_le d p) _) _) _

end Canteen.ITA.TaxShelterInvestments
