import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 157(1) to (1.4), (2.1) and 161(4.1): corporate instalments

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim, with 157(1.5), in `statute/ITA-157-1-2.1-161-4.1.txt`):

**157(1)** A corporation pays instalments by the end of each month of the year of (i) 1/12 of its estimated tax (Parts I,
VI, VI.1 and XIII.1), (ii) 1/12 of its *first instalment base* (the preceding year's tax), or (iii) 1/12 of its *second
instalment base* (the year before that) for the first two months and the rest of the first instalment base over the
remaining ten; and (b) the remainder by its balance-due day. **(1.1)** A *small-CCPC* may pay quarterly, the same three
ways by quarters. **(1.2)** It must be a CCPC with associated taxable income of no more than $500,000 and associated
taxable capital employed in Canada of no more than $10 million (for the year or the one before), claiming the small
business deduction for either, and with a year of on-time remittances and filings. **(2.1)** None if the tax or the
first instalment base is no more than $3,000.

**161(4.1)** For interest, the instalments required are those of whichever allowed method gives the least total, using
the actual tax for the year: so a corporation that paid by the prior years' bases owes no interest even if this year's
tax was higher.

The bases (`InstalmentBases` computes them under Regulation 5301) and the tax are given. Each instalment is rounded
down to the cent.
-/

namespace Canteen.ITA.CorporateInstalments

inductive Method where
  /-- (i): the estimated (for 161(4.1), the actual) tax. -/
  | current
  /-- (ii): the first instalment base. -/
  | firstBase
  /-- (iii): the second instalment base, then the first. -/
  | twoBases
  deriving Repr, DecidableEq, Inhabited

structure Bases where
  tax : Cents
  first : Cents
  second : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 157(1)(a): the twelve monthly instalments. -/
def monthly (b : Bases) : Method → List Cents
  | .current => List.replicate 12 (b.tax / 12)
  | .firstBase => List.replicate 12 (b.first / 12)
  | .twoBases => List.replicate 2 (b.second / 12) ++ List.replicate 10 ((b.first - 2 * (b.second / 12)) / 10)

/-- 157(1.1)(a): the four quarterly instalments of a small-CCPC. -/
def quarterly (b : Bases) : Method → List Cents
  | .current => List.replicate 4 (b.tax / 4)
  | .firstBase => List.replicate 4 (b.first / 4)
  | .twoBases => [b.second / 4] ++ List.replicate 3 ((b.first - b.second / 4) / 3)

/-- 157(1.2): a small-CCPC. -/
structure SmallCcpc where
  ccpc : Bool
  /-- (1.3): the associated group's taxable income, for the year and the one before. -/
  taxableIncome : Cents
  priorTaxableIncome : Cents
  /-- (1.4): the associated group's taxable capital employed in Canada, for the year and the one before. -/
  taxableCapital : Cents
  priorTaxableCapital : Cents
  /-- (c): the small business deduction claimed for the year or the one before. -/
  smallBusinessDeduction : Bool
  /-- (d): remittances and returns on time throughout the twelve months. -/
  compliant : Bool
  deriving Repr, DecidableEq, Inhabited

def SmallCcpc.qualifies (s : SmallCcpc) : Bool :=
  s.ccpc && (decide (s.taxableIncome ≤ 50000000) || decide (s.priorTaxableIncome ≤ 50000000)) &&
    (decide (s.taxableCapital ≤ 1000000000) || decide (s.priorTaxableCapital ≤ 1000000000)) && s.smallBusinessDeduction && s.compliant

/-- 157(2.1): no instalments needed. -/
def exempt (b : Bases) : Bool := decide (b.tax ≤ 300000) || decide (b.first ≤ 300000)

/-- The instalments under a method, monthly or quarterly. -/
def schedule (b : Bases) (quarterlyPayer : Bool) (m : Method) : List Cents :=
  if exempt b then [] else if quarterlyPayer then quarterly b m else monthly b m

/-- The method with the least total. -/
def choose (t : Method → Nat) : Method :=
  if t .current ≤ t .firstBase && t .current ≤ t .twoBases then .current
  else if t .firstBase ≤ t .twoBases then .firstBase else .twoBases

/-- 161(4.1): the method giving the least total, using the actual tax. -/
def leastMethod (b : Bases) (quarterlyPayer : Bool) : Method := choose fun m => (schedule b quarterlyPayer m).sum

/-- 161(4.1): the instalments required for interest. -/
def required (b : Bases) (quarterlyPayer : Bool) : List Cents := schedule b quarterlyPayer (leastMethod b quarterlyPayer)

/-- The running shortfall after each instalment date: required to date less paid to date (interest runs on these). -/
def shortfalls : List Cents → List Cents → Int → List Int
  | [], _, _ => []
  | r :: rs, ps, acc =>
    let p := ps.headD 0
    let acc' := acc + r - p
    acc' :: shortfalls rs ps.tail acc'

/-- 248(1) "balance-due day" for a corporation: months after the year end (three for a CCPC that claimed the small
business deduction with associated taxable income no more than its business limit for the previous year; two otherwise). -/
def balanceDueMonths (ccpcWithSbd : Bool) (priorTaxableIncome businessLimit : Cents) : Nat :=
  if ccpcWithSbd && decide (priorTaxableIncome ≤ businessLimit) then 3 else 2

def explain (b : Bases) (q : Bool) : Finding :=
  let c := formatCents
  ⟨!exempt b, [⟨if exempt b then "No instalments: $3,000 or less." else
      s!"Required instalments (the least method): {(required b q).length} of about {c ((required b q).headD 0)}, total " ++
      s!"{c (required b q).sum}.", "ITA 157(1), (1.1), (2.1); 161(4.1)"⟩], []⟩

/-! ## Truths -/

private theorem rep_sum (n a : Nat) : (List.replicate n a).sum = n * a := by
  induction n with
  | zero => simp
  | succ n ih => simp [List.replicate_succ, ih, Nat.succ_mul, Nat.add_comm]

/-- Monthly instalments by the current method never total more than the tax. -/
theorem monthly_current_le (b : Bases) : (monthly b .current).sum ≤ b.tax := by
  simp only [monthly, rep_sum]; exact Nat.mul_div_le _ _

private theorem rest (f s : Nat) (h : s ≤ f) : s + 10 * ((f - s) / 10) ≤ f := by
  have := Nat.mul_div_le (f - s) 10
  omega

/-- The two-base method never totals more than the first base (when the second base's first two months fit in it). -/
theorem two_bases_le (b : Bases) (h : 2 * (b.second / 12) ≤ b.first) : (monthly b .twoBases).sum ≤ b.first := by
  simp only [monthly, List.sum_append, rep_sum]
  exact rest _ _ h

/-- 157(2.1): $3,000 or less: no instalments. -/
theorem small_exempt (b : Bases) (q : Bool) (m : Method) (h : b.tax ≤ 300000) : schedule b q m = [] := by
  simp [schedule, exempt, h]

/-- 161(4.1): the required total is never more than any allowed method's. -/
theorem choose_le (t : Method → Nat) (m : Method) : t (choose t) ≤ t m := by
  unfold choose
  by_cases h1 : t .current ≤ t .firstBase <;> by_cases h2 : t .current ≤ t .twoBases <;>
    by_cases h3 : t .firstBase ≤ t .twoBases <;> cases m <;> simp [h1, h2, h3] <;> omega

theorem least (b : Bases) (q : Bool) (m : Method) : (required b q).sum ≤ (schedule b q m).sum :=
  choose_le (fun m => (schedule b q m).sum) m

end Canteen.ITA.CorporateInstalments
