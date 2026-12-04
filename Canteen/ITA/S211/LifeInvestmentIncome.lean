import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Part XII.3: the tax on life insurers' investment income

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-211-211.5.txt`):

**211(1) "net interest rate"** (A − B) × C, if positive: A, the average over the 60 preceding months of the yield on
long-term Government of Canada bonds; B, for a benefit guaranteed under a policy's terms as at March 2, 1988 (unchanged
since), the greater of the rate the insurer used for it and 4%, otherwise nil; C, 65% for such a benefit, otherwise 55%.
**"taxable life insurance policy"** A life insurance policy in Canada, other than an existing guaranteed policy, an
annuity contract, an RRSP-registered policy, a registered pension plan or a retirement compensation arrangement.

**211.1(1)** A life insurer pays 15% of its taxable Canadian life investment income. **(2)** That income is its Canadian
life investment income less its Canadian life investment losses of the 20 preceding years not already deducted.
**(3)** The income or loss is A + B − C: A, for each liability, benefit, risk or guarantee under a taxable life insurance
policy, its net interest rate times half the total of its Reg. 1401(1)(a), (c) and (d) reserves for this year and the
last; B, for each policy, D − E: D, the bond yield (A of "net interest rate") times half its Reg. 1401(1)(c.1) amounts
for the two years; E, a transitional adjustment for 1989 amounts; C, the policyholders' accrued income under 12.2 and
56(1)(j) reported on information returns, at 100% (phased in, 5% a year, from 0% to 50%, for guaranteed benefits before
1988 by calendar year and for existing guaranteed policies by years since they became taxable). **(4)** For a year under
51 weeks, A and D are prorated by days over 365.

**211.3** Monthly instalments of 1/12 of the lesser of the estimated and the preceding year's annualized tax ((365/A) × B,
A the days in a year under 357 days, otherwise 365). **211.4** The rest by the balance-due day.

Rates are in basis points.
-/

namespace Canteen.ITA.LifeInvestmentIncome

/-- "net interest rate", in basis points. `guaranteed` is the rate used for a benefit guaranteed as at March 2, 1988. -/
def netInterestRate (bondYield : Nat) (guaranteed : Option Nat) : Nat :=
  match guaranteed with
  | some r => (bondYield - max r 400) * 6500 / 10000
  | none => bondYield * 5500 / 10000

structure Liability where
  /-- The Reg. 1401(1)(a), (c) and (d) reserve for the year and the preceding year. -/
  reserve : Cents
  priorReserve : Cents
  guaranteed : Option Nat := none
  deriving Repr

structure Policy where
  /-- The Reg. 1401(1)(c.1) amounts for the year and the preceding year. -/
  c1 : Cents := 0
  priorC1 : Cents := 0
  /-- E: the 1989 transitional amount. -/
  e : Cents := 0
  /-- C: the policyholder's accrued income reported for the calendar year. -/
  accrued : Cents := 0
  /-- C's percentage, in basis points (10000 unless phased in). -/
  accruedPct : Nat := 10000
  deriving Repr

/-- C (a) and (b): the phase-in, 5% a year to 50%. -/
def phaseIn (steps : Nat) : Nat := min 5000 (500 * steps)

structure Year where
  bondYield : Nat
  liabilities : List Liability
  policies : List Policy
  /-- (4): days in the year (other than February 29); 365 for a year of 51 weeks or more. -/
  days : Nat := 365
  deriving Repr

def Year.prorate (y : Year) (x : Cents) : Cents := if y.days ≥ 357 then x else x * y.days / 365

/-- (3) A. -/
def Year.a (y : Year) : Cents :=
  y.prorate (y.liabilities.map (fun l => netInterestRate y.bondYield l.guaranteed * (l.reserve + l.priorReserve) / 20000)).sum

/-- (3) D, summed. -/
def Year.d (y : Year) : Cents := y.prorate (y.policies.map (fun p => y.bondYield * (p.c1 + p.priorC1) / 20000)).sum

def Year.e (y : Year) : Cents := (y.policies.map (·.e)).sum

/-- (3) C. -/
def Year.c (y : Year) : Cents := (y.policies.map (fun p => p.accrued * p.accruedPct / 10000)).sum

/-- (3): the Canadian life investment income (positive) or loss (negative). -/
def Year.income (y : Year) : Int := (y.a : Int) + ((y.d : Int) - y.e) - y.c

/-- (2), (1): the tax year by year, losses carried forward 20 years (oldest first). -/
def run (losses : List (Nat × Cents)) : List Int → List Cents
  | [] => []
  | i :: is =>
    let live := (losses.map fun (age, l) => (age + 1, l)).filter (·.1 ≤ 20)
    if i ≤ 0 then 0 :: run (live ++ [(0, i.natAbs)]) is
    else
      let avail := (live.map (·.2)).sum
      let used := min i.toNat avail
      (i.toNat - used) * 1500 / 10000 :: run (consume live used) is
where
  consume : List (Nat × Cents) → Cents → List (Nat × Cents)
    | [], _ => []
    | (a, l) :: ls, u => if u ≥ l then consume ls (u - l) else (a, l - u) :: ls

/-- 211.3(2): the annualized tax. -/
def annualized (days : Nat) (tax : Cents) : Cents := if days < 357 then 365 * tax / days else tax

/-- 211.3(1): each monthly instalment. -/
def instalment (estimate prior : Cents) : Cents := min estimate prior / 12

/-! ## Results -/

/-- A benefit guaranteed at or below 4%: at most 65% of the bond yield above 4%. -/
theorem guaranteed_le (y r : Nat) : netInterestRate y (some r) ≤ (y - 400) * 6500 / 10000 :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.sub_le_sub_left (Nat.le_max_right _ _) _))

/-- An ordinary policy: 55% of the bond yield. -/
theorem ordinary (y : Nat) : netInterestRate y none = y * 5500 / 10000 := rfl

theorem phaseIn_le (n : Nat) : phaseIn n ≤ 5000 := Nat.min_le_left _ _

/-- A full year is not prorated. -/
theorem full_year (y : Year) (h : y.days ≥ 357) (x : Cents) : y.prorate x = x := by simp [Year.prorate, h]

/-- A loss year: no tax. -/
theorem loss_year (ls : List (Nat × Cents)) (i : Int) (is : List Int) (h : i ≤ 0) : (run ls (i :: is)).head? = some 0 := by
  simp [run, h]

theorem instalment_le (e p : Cents) : instalment e p ≤ p / 12 := Nat.div_le_div_right (Nat.min_le_right _ _)

def explain (y : Year) : Finding :=
  ⟨y.income > 0, [⟨s!"Canadian life investment income: {formatCents y.income.toNat}.", "ITA 211.1(3)"⟩], []⟩

end Canteen.ITA.LifeInvestmentIncome
