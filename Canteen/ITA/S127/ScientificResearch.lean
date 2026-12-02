import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Scientific research and experimental development: the section 37 pool, the 127 credit and the 127.1 refund

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-37-1-127-5-10.1-10.6-127.1.txt`):

**37(1)** A taxpayer carrying on business in Canada may deduct, in computing its income from the business, up to the
pool: (a) current SR&ED expenditures of the year and earlier years (carried on in Canada, directly or on its behalf,
or by payments to corporations, approved institutions and the like), (b) capital expenditures on SR&ED property, (c)
repayments of assistance, (c.1) to (c.3) recaptures added back; less (d) government and non-government assistance
received or expected by the filing-due date, (d.1) super-allowance benefit amounts, (e) investment tax credits deducted
under 127(5) for preceding years attributable to SR&ED (with refunds, 127.1(3)), (f) amounts deducted under 37(1) in
preceding years, (f.1), (g) and (h) other reductions. What is not deducted carries forward without limit.

**127(9) "investment tax credit"** (a.1) 15% of the SR&ED qualified expenditure pool less the super-allowance benefit
amounts, (e) plus the 127(10.1) additions, (c) with those of the 10 preceding and 3 following years, less (f) the
amounts deducted under 127(5) for them. **"SR&ED qualified expenditure pool"** A + B − C: the qualified expenditures of
the year, plus 127(13)(e) amounts transferred in, less 127(13)(d) amounts transferred out.

**127(10.1)** A corporation that is throughout the year a Canadian-controlled private corporation or an eligible
Canadian public corporation adds 20% of the least of (a) what it claims, (b) its pool less the super-allowance benefit
amounts, and (c) its expenditure limit. **(10.2)** A CCPC's expenditure limit is $6 million × ($60 million − A) ÷ $60
million, A nil where its taxable capital employed in Canada for the preceding year (with its associated corporations')
is $15 million or less, otherwise the lesser of $60 million and the excess over $15 million. **(10.21)** An associated
CCPC's limit is nil, unless **(10.3)** the associated CCPCs agree to allocate the group's limit, or **(10.22)** they are
associated only by 256(1.2)(a) with differing shareholders. **(10.32)** Associated CCPCs may elect to measure the group
by its average annual revenue over three years, as for **(10.6)** an eligible Canadian public corporation, whose limit
is the same formula on its (or its consolidated group's) average revenue.

**127(5)** The investment tax credit may be deducted from the tax otherwise payable (up to it; with Division E.1, up to
its excess over the minimum amount).

**127.1(1)** A taxpayer filing the prescribed form is deemed to have paid on its balance-due day the lesser of its
refundable investment tax credit and the amount it designates; **(3)** that amount is deemed deducted under 127(5).
**(2) "refundable investment tax credit"** for a qualifying corporation (or an individual, or a trust of them): 40% of
(d) the credits for property and qualified expenditures of the year, other than those in (f), less (e) what was
deducted under 127(5) or (6) for them; plus, for a qualifying corporation that is not an excluded corporation, (f) the
(10.1) addition for current qualified expenditures and the (a.1) amounts for the same expenditures, less (g) what was
deducted for them. **"qualifying corporation"** a CCPC whose taxable income for the preceding year (with associated
corporations') does not exceed its qualifying income limit, $500,000 × ($60 million − A) ÷ $60 million, A as in
(10.2). **"excluded corporation"** controlled by tax-exempt persons or governments, or related to them. **(2.01)** A
CCPC or eligible Canadian public corporation that is neither a qualifying nor an excluded corporation: 40% of (A − B),
the (10.1) addition for capital qualified expenditures and their (a.1) amounts less what was deducted, plus (C − D),
the same for current qualified expenditures. **(4)** A year shorter than 51 weeks grosses its taxable income up to 365
days.

Expenditures, assistance, taxable capital, revenue and taxable income are given. The (10.1) base is attributed to the
year's current qualified expenditures first, then to capital ones; what was deducted under 127(5) from each part is
given. The carryforward and carryback of the credit, and the other credits in 127(9), are the caller's. Each percentage
is rounded down to the cent.
-/

namespace Canteen.ITA.ScientificResearch

/-! ## The deduction, 37(1) -/

structure Pool where
  /-- (a): current SR&ED expenditures of the year and preceding years. -/
  current : Cents
  /-- (b): capital SR&ED expenditures (on property that would otherwise be depreciable, not land). -/
  capital : Cents := 0
  /-- (c), (c.1) to (c.3): repayments of assistance and amounts added back. -/
  additions : Cents := 0
  /-- (d): government and non-government assistance received, receivable or reasonably expected. -/
  assistance : Cents := 0
  /-- (d.1): super-allowance benefit amounts for the year and preceding years. -/
  superAllowance : Cents := 0
  /-- (e): investment tax credits deducted (or refunded, 127.1(3)) for preceding years, attributable to SR&ED. -/
  creditsDeducted : Cents := 0
  /-- (f): amounts deducted under 37(1) in preceding years. -/
  priorDeductions : Cents := 0
  /-- (f.1), (g), (h): the other reductions. -/
  otherReductions : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 37(1): the pool available this year. -/
def Pool.balance (p : Pool) : Cents :=
  (p.current + p.capital + p.additions) -
    (p.assistance + p.superAllowance + p.creditsDeducted + p.priorDeductions + p.otherReductions)

/-- 37(1): the deduction, as claimed, up to the pool. -/
def Pool.deduction (p : Pool) (claim : Cents) : Cents := min claim p.balance

/-- Next year's pool: this year's deduction joins (f), and the credits deducted or refunded for this year join (e). -/
def Pool.next (p : Pool) (claim credits : Cents) (newCurrent newCapital : Cents := 0) : Pool :=
  { p with current := p.current + newCurrent, capital := p.capital + newCapital, priorDeductions := p.priorDeductions + p.deduction claim, creditsDeducted := p.creditsDeducted + credits }

/-! ## The expenditure limit, 127(10.2) to (10.6) -/

/-- The phase-out: A is nil to $15 million, then the excess, up to $60 million. -/
def phaseOutA (measure : Cents) : Cents := if measure ≤ 1500000000 then 0 else min 6000000000 (measure - 1500000000)

/-- `cap` × ($60 million − A) ÷ $60 million. -/
def phased (cap measure : Cents) : Cents := cap * (6000000000 - phaseOutA measure) / 6000000000

inductive Kind where
  | ccpc
  /-- An eligible Canadian public corporation (127(9)). -/
  | ecpc
  | other
  deriving Repr, DecidableEq, Inhabited

structure Corporation where
  /-- Throughout the year (127(10.1)). -/
  kind : Kind
  /-- (10.2): taxable capital employed in Canada for the preceding year (with associated corporations', for their last
  years ending in the preceding calendar year). -/
  taxableCapital : Cents := 0
  /-- (10.6), (10.32): the average annual revenue over the three preceding fiscal years (the consolidated group's, or the
  associated group's). -/
  averageRevenue : Cents := 0
  /-- (10.32): associated CCPCs elect to measure by revenue. -/
  revenueElection : Bool := false
  /-- (10.21): associated with another CCPC in the year (and not deemed unassociated by (10.22)). -/
  associated : Bool := false
  /-- (10.3): the amount allocated to it by the associated group's agreement, and the total allocated. -/
  allocated : Option Cents := none
  groupAllocated : Cents := 0
  /-- 127.1(2) "qualifying corporation": the preceding year's taxable income (with associated corporations'), grossed
  up by 127.1(4) for a short year. -/
  priorTaxableIncome : Cents := 0
  /-- 127.1(2) "excluded corporation". -/
  excluded : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- The group's limit: (10.2) on taxable capital, or (10.6) on revenue (for an eligible Canadian public corporation, or
under a (10.32) election). -/
def Corporation.groupLimit (c : Corporation) : Cents :=
  match c.kind with
  | .ccpc => phased 600000000 (if c.revenueElection then c.averageRevenue else c.taxableCapital)
  | .ecpc => phased 600000000 c.averageRevenue
  | .other => 0

/-- The expenditure limit: (10.21) nil for an associated CCPC, unless (10.3) the group's allocation is within its limit. -/
def Corporation.expenditureLimit (c : Corporation) : Cents :=
  match c.kind with
  | .ccpc =>
    if c.associated then
      match c.allocated with
      | some a => if c.groupAllocated ≤ c.groupLimit then a else 0
      | none => 0
    else c.groupLimit
  | .ecpc => c.groupLimit
  | .other => 0

/-- 127.1(2) "qualifying income limit". -/
def Corporation.qualifyingIncomeLimit (c : Corporation) : Cents := phased 50000000 c.taxableCapital

/-- 127.1(2) "qualifying corporation". -/
def Corporation.qualifying (c : Corporation) : Bool :=
  c.kind == .ccpc && decide (c.priorTaxableIncome ≤ c.qualifyingIncomeLimit)

/-! ## The credit, 127(9), (10.1), and the refund, 127.1 -/

structure Year where
  /-- The SR&ED qualified expenditure pool's A (split current and capital), B and C. -/
  currentQualified : Cents
  capitalQualified : Cents := 0
  transferredIn : Cents := 0
  transferredOut : Cents := 0
  /-- The super-allowance benefit amounts for the year. -/
  superAllowance : Cents := 0
  /-- 127(10.1)(a): the amount claimed (`none`: as much as possible). -/
  claim : Option Cents := none
  /-- What was deducted under 127(5) (or 127(6)) from the credit for the year's expenditures: from the part in 127.1(2)
  (f) (or (2.01) C), and from the rest. -/
  deductedEnhancedCurrent : Cents := 0
  deductedOther : Cents := 0
  /-- 127.1(1)(d): the amount designated for the refund (`none`: all of it). -/
  designated : Option Cents := none
  deriving Repr, DecidableEq, Inhabited

/-- "SR&ED qualified expenditure pool": A + B − C. -/
def Year.pool (y : Year) : Cents := y.currentQualified + y.capitalQualified + y.transferredIn - y.transferredOut

/-- The pool less the super-allowance benefit amounts ((a.1), (10.1)(b)). -/
def Year.net (y : Year) : Cents := y.pool - y.superAllowance

/-- (a.1): 15%. -/
def Year.basic (y : Year) : Cents := 15 * y.net / 100

/-- (10.1): the base for the extra 20%: the least of the claim, the net pool and the expenditure limit. -/
def enhancedBase (c : Corporation) (y : Year) : Cents :=
  if c.kind == .other then 0 else min (y.claim.getD y.net) (min y.net c.expenditureLimit)

/-- (10.1): the extra 20%. -/
def enhanced (c : Corporation) (y : Year) : Cents := 20 * enhancedBase c y / 100

/-- The year's SR&ED investment tax credit: 15% of the pool, and 20% more within the limit. -/
def credit (c : Corporation) (y : Year) : Cents := y.basic + enhanced c y

/-- The enhanced base attributed to current expenditures first. -/
def enhancedCurrentBase (c : Corporation) (y : Year) : Cents := min (enhancedBase c y) y.currentQualified

/-- 127.1(2) (f), (2.01) C: the (10.1) addition and the (a.1) amount for the current expenditures within the base. -/
def enhancedCurrentCredit (c : Corporation) (y : Year) : Cents :=
  20 * enhancedCurrentBase c y / 100 + 15 * enhancedCurrentBase c y / 100

/-- (2.01) A: the same for capital expenditures within the base. -/
def enhancedCapitalCredit (c : Corporation) (y : Year) : Cents :=
  let b := enhancedBase c y - enhancedCurrentBase c y
  20 * b / 100 + 15 * b / 100

/-- 127.1(2) "refundable investment tax credit" and (2.01). -/
def refundable (c : Corporation) (y : Year) : Cents :=
  if c.excluded then
    -- (f) is only for a corporation that is not excluded, so all of the credit is in (d).
    (if c.qualifying then 40 * (credit c y - (y.deductedOther + y.deductedEnhancedCurrent)) / 100 else 0)
  else if c.qualifying then
    -- (d) − (e): the credits other than (f), at 40%; (f) − (g) in full.
    40 * (credit c y - enhancedCurrentCredit c y - y.deductedOther) / 100 + (enhancedCurrentCredit c y - y.deductedEnhancedCurrent)
  else if c.kind == .other then 0
  else
    -- (2.01): 40% × (A − B) + (C − D).
    40 * (enhancedCapitalCredit c y - y.deductedOther) / 100 + (enhancedCurrentCredit c y - y.deductedEnhancedCurrent)

/-- 127.1(1): the amount deemed paid: the lesser of the refundable credit and the designation. -/
def refund (c : Corporation) (y : Year) : Cents := min (refundable c y) (y.designated.getD (refundable c y))

/-- 127(5): the credit deducted from tax otherwise payable (up to it). -/
def deductible (available taxOtherwisePayable : Cents) : Cents := min available taxOtherwisePayable

def explain (c : Corporation) (y : Year) : Finding :=
  let f := formatCents
  ⟨refund c y > 0, [
    ⟨s!"An SR&ED qualified expenditure pool of {f y.pool}; 15% is {f y.basic}.", "ITA 127(9) \"investment tax credit\" (a.1)"⟩,
    ⟨s!"Expenditure limit {f c.expenditureLimit}: 20% more on {f (enhancedBase c y)}, {f (enhanced c y)}.", "ITA 127(10.1), (10.2)"⟩,
    ⟨s!"Refundable: {f (refundable c y)}; refunded: {f (refund c y)}.",
      if c.qualifying then "ITA 127.1(1), (2) \"refundable investment tax credit\"" else "ITA 127.1(1), (2.01)"⟩], []⟩

/-! ## Truths -/

/-- 37(1): never more than the pool, and never more than claimed. -/
theorem deduction_le (p : Pool) (c : Cents) : p.deduction c ≤ p.balance ∧ p.deduction c ≤ c :=
  ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩

/-- (10.2): taxable capital of $15 million or less gives the full $6 million. -/
theorem full_limit (m : Cents) (h : m ≤ 1500000000) : phased 600000000 m = 600000000 := by
  simp [phased, phaseOutA, h]

/-- (10.2): at $75 million of taxable capital the limit is gone. -/
private theorem past (m : Nat) (h : 7500000000 ≤ m) : ¬ m ≤ 1500000000 ∧ 6000000000 ≤ m - 1500000000 := by omega

theorem no_limit (m : Cents) (h : 7500000000 ≤ m) : phased 600000000 m = 0 := by
  have h1 := past m h
  simp [phased, phaseOutA, h1.1, Nat.min_eq_left h1.2]

/-- (10.21): an associated CCPC without an allocation has no limit. -/
theorem associated_nil (c : Corporation) (hk : c.kind = .ccpc) (ha : c.associated = true) (hn : c.allocated = none) :
    c.expenditureLimit = 0 := by
  simp [Corporation.expenditureLimit, hk, ha, hn]

/-- (10.1): the extra 20% never exceeds 20% of the expenditure limit. -/
theorem enhanced_le (c : Corporation) (y : Year) : enhanced c y ≤ 20 * c.expenditureLimit / 100 := by
  unfold enhanced enhancedBase
  split
  · simp
  · exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_right _ _)))

/-- A corporation that is neither a CCPC nor an eligible Canadian public corporation earns only the 15%. -/
theorem other_basic (c : Corporation) (y : Year) (h : c.kind = .other) : credit c y = y.basic := by
  simp [credit, enhanced, enhancedBase, h]

/-- 127.1(1): never more refunded than designated. -/
theorem refund_le (c : Corporation) (y : Year) (d : Cents) (h : y.designated = some d) : refund c y ≤ d := by
  simp only [refund, h, Option.getD_some]; exact Nat.min_le_right _ _

/-- 127(5): never more than the tax. -/
theorem deductible_le (a t : Cents) : deductible a t ≤ t := Nat.min_le_right _ _

end Canteen.ITA.ScientificResearch
