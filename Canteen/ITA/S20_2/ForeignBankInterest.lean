import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Authorized foreign banks: interest on the Canadian branch's liabilities and branch advances: 20.2

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-20.2.txt`):

**20.2(1)** A *branch advance* is an amount the bank allocates to its Canadian banking business, documented beforehand
as it would document an arm's length loan. *Branch financial statements* are those filed with (and accepted by) the
Superintendent, as corrected to modified GAAP. *Calculation periods* are regular periods of at most 31 days covering the
year, designated by the bank (or the Minister) consistently with the year before. **(2)** For each period: A (assets),
BA (branch advances), L (liabilities to others), at its end; IL (interest on those liabilities) and IBA (notional interest
on the advances, (5): what an arm's length borrower with the bank's credit would pay on the advance's terms, adjusted to
arm's length terms). **(3)** The bank deducts for each period: (a) if L + BA ≥ 95% of A, up to (i) IL + IBA × (0.95A −
L)/BA if L < 95% of A, or (ii) IL × 0.95A/L otherwise; (b) otherwise, IL + IBA plus the amount it claims, up to 0.95A −
(L + BA), times the average Bank of Canada rate for the period. **(4)** Only amounts of the Canadian banking business
recorded consistently with the branch financial statements count.

Amounts are given; the Bank of Canada rate is given in basis points as applying for the period.
-/

namespace Canteen.ITA.ForeignBankInterest

open Canteen

/-! ## Definitions, 20.2(1) -/

/-- "branch advance": documented beforehand as an arm's length loan would be. -/
def branchAdvance (documentedBeforehand armsLengthForm : Bool) : Bool := documentedBeforehand && armsLengthForm

/-- "calculation period": the periods' lengths each at most 31 days, covering the year exactly. -/
def validPeriods (yearDays : Nat) (lengths : List Nat) : Bool :=
  !lengths.isEmpty && lengths.all (fun d => decide (0 < d ∧ d ≤ 31)) && decide (lengths.sum = yearDays)

/-! ## The formulas, 20.2(2), (3) -/

structure Period where
  assets : Cents
  branchAdvances : Cents
  liabilities : Cents
  /-- IL and IBA. -/
  interestOnLiabilities : Cents
  notionalInterest : Cents
  /-- (3)(b): the amount claimed, and the average bank rate (basis points) applied for the period. -/
  claimed : Cents := 0
  bankRateBp : Nat := 0
  deriving Repr, DecidableEq, Inhabited

/-- L + BA ≥ 95% of A. -/
def Period.fullyFunded (p : Period) : Bool := decide (95 * p.assets ≤ 100 * (p.liabilities + p.branchAdvances))

/-- L ≥ 95% of A. -/
def Period.liabilitiesSuffice (p : Period) : Bool := decide (95 * p.assets ≤ 100 * p.liabilities)

/-- (3)(a)(i): IL + IBA × (0.95A − L)/BA. -/
def Period.caseAi (p : Period) : Cents :=
  p.interestOnLiabilities +
    if p.branchAdvances = 0 then 0 else p.notionalInterest * (95 * p.assets - 100 * p.liabilities) / (100 * p.branchAdvances)

/-- (3)(a)(ii): IL × 0.95A/L. -/
def Period.caseAii (p : Period) : Cents :=
  if p.liabilities = 0 then 0 else p.interestOnLiabilities * (95 * p.assets) / (100 * p.liabilities)

/-- (3)(b): IL + IBA + the claim (up to 0.95A − (L + BA)) times the bank rate. -/
def Period.caseB (p : Period) : Cents :=
  let room := (95 * p.assets - 100 * (p.liabilities + p.branchAdvances)) / 100
  p.interestOnLiabilities + p.notionalInterest + min p.claimed room * p.bankRateBp / 10000

/-- (3): the maximum deduction for the period. -/
def Period.deduction (p : Period) : Cents :=
  if p.fullyFunded then (if p.liabilitiesSuffice then p.caseAii else p.caseAi) else p.caseB

/-- (3): the year's deduction, over the calculation periods. -/
def yearDeduction (ps : List Period) : Cents := (ps.map (·.deduction)).sum

/-- (4): an amount counts only if of the Canadian banking business and recorded consistently with the branch statements. -/
def counts (canadianBankingBusiness recordedConsistently : Bool) : Bool := canadianBankingBusiness && recordedConsistently

private theorem nat_frac (a b c : Nat) (h : b ≤ c) : a * b / c ≤ a :=
  Nat.div_le_of_le_mul (by rw [Nat.mul_comm c a]; exact Nat.mul_le_mul_left a h)

theorem caseAii_le (p : Period) (h : p.liabilitiesSuffice = true) : p.caseAii ≤ p.interestOnLiabilities := by
  unfold Period.caseAii; split
  · exact Nat.zero_le _
  · exact nat_frac _ _ _ (of_decide_eq_true h)

theorem caseAi_le (p : Period) (h : p.fullyFunded = true) :
    p.caseAi ≤ p.interestOnLiabilities + p.notionalInterest := by
  unfold Period.caseAi
  apply Nat.add_le_add_left
  split
  · exact Nat.zero_le _
  · apply nat_frac
    have := of_decide_eq_true h
    rw [Nat.mul_add] at this
    exact Nat.sub_le_of_le_add (by rw [Nat.add_comm]; exact this)

theorem caseB_ge (p : Period) : p.interestOnLiabilities + p.notionalInterest ≤ p.caseB := Nat.le_add_right _ _

def explain (ps : List Period) : Finding :=
  ⟨decide (0 < yearDeduction ps),
    [⟨s!"The bank may deduct {formatCents (yearDeduction ps)} on account of interest for the year.", "ITA 20.2(3)"⟩], []⟩

end Canteen.ITA.ForeignBankInterest
