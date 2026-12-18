import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The RDSP: taxing disability assistance payments, the lifetime payment cap and the trust (146.4)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-146.4-4-g-l-5-7-9.txt`):

**146.4(4)(g)** The plan prohibits a contribution that would take total contributions to the beneficiary's RDSPs over
$200,000 (or made after the beneficiary turns 59, or while non-resident). **146.4(4)(l)** Lifetime disability
assistance payments in a calendar year (other than a specified year) may not exceed A / (B + 3 − C) + D: A the fair
market value of the plan's property at the start of the year, B the greater of 80 and the beneficiary's age at the start
of the year, C that age, and D the periodic annuity payments the trust receives in the year.

**146.4(5)** An RDSP trust pays no Part I tax, except (a) on all its taxable income if it borrowed money in the year or
has not repaid an earlier borrowing, and otherwise (b) on its income and gains (counted in full) from businesses it
carries on and property that is not a qualified investment.

**146.4(6)** The part of a disability assistance payment over its non-taxable portion is income of the beneficiary (or,
after death, the estate). **146.4(7)** The non-taxable portion is the lesser of the payment and A × B / C + D: A the
payment, B the contributions to the beneficiary's RDSPs before the payment less the non-taxable portions (without D) of
earlier payments, C the fair market value of the plan's property just before the payment less the assistance holdback
amount, and D the 207.05 tax paid by a holder and not yet used. **146.4(9)** A transfer to another RDSP of the
beneficiary is not income.

The contributions, values, holdback amounts, ages and 207.05 amounts are given; Canada Disability Savings Grants and
Bonds are not contributions, so they and the plan's growth are what is taxed. The registration and specified
disability savings plan rules (146.4(1.1) to (4.01), (10) to (14)) are not encoded.
-/

namespace Canteen.ITA.DisabilitySavings

open Canteen

/-- 146.4(4)(g)(iii): the lifetime contribution limit. -/
def lifetimeContributions : Cents := 20000000

/-- 146.4(4)(g)(iii): a contribution the plan may accept, given all earlier contributions. -/
def contributionAllowed (earlier contribution : Cents) : Bool := earlier + contribution ≤ lifetimeContributions

/-- 146.4(4)(l): the most that may be paid as lifetime disability assistance payments in a year. -/
def ldapCap (fmvAtStart : Cents) (age : Nat) (annuityPayments : Cents := 0) : Cents :=
  fmvAtStart / (max 80 age + 3 - age) + annuityPayments

/-- A disability assistance payment. -/
structure Payment where
  amount : Cents
  /-- Contributions to all the beneficiary's RDSPs before the payment (grants and bonds are not contributions). -/
  contributionsBefore : Cents
  /-- Fair market value of the plan's property just before the payment. -/
  fmvBefore : Cents
  /-- The assistance holdback amount under the *Canada Disability Savings Act*. -/
  holdback : Cents := 0
  /-- D: 207.05 tax paid by a holder and not yet used. -/
  taxed207 : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- A × B / C, the non-taxable portion without D; `earlier` is the total of these for earlier payments. -/
def withoutD (p : Payment) (earlier : Cents) : Cents :=
  p.amount * (p.contributionsBefore - earlier) / (p.fmvBefore - p.holdback)

/-- 146.4(7): the non-taxable portion. -/
def nonTaxable (p : Payment) (earlier : Cents) : Cents := min p.amount (withoutD p earlier + p.taxed207)

/-- 146.4(6): the part of the payment that is income. -/
def taxable (p : Payment) (earlier : Cents) : Cents := p.amount - nonTaxable p earlier

/-- The income from each of a series of payments, in order. -/
def run : Cents → List Payment → List Cents
  | _, [] => []
  | e, p :: ps => taxable p e :: run (e + min p.amount (withoutD p e)) ps

/-- An RDSP trust's year. -/
structure TrustYear where
  /-- It borrowed in the year, or has not repaid an earlier borrowing. -/
  borrowed : Bool := false
  /-- Its taxable income from all sources. -/
  taxableIncome : Int := 0
  /-- Income and gains (counted in full) from businesses and non-qualified investments. -/
  businessAndNonQualified : Int := 0
  deriving Repr, DecidableEq, Inhabited

/-- 146.4(5): the amount on which the trust is taxed. -/
def TrustYear.taxable (t : TrustYear) : Int := if t.borrowed then t.taxableIncome else t.businessAndNonQualified

def explain (p : Payment) (earlier : Cents) : Finding :=
  let c := formatCents
  ⟨taxable p earlier = 0,
    [⟨s!"Non-taxable portion {c (nonTaxable p earlier)} of a {c p.amount} payment; {c (taxable p earlier)} is income.",
      "ITA 146.4(6), (7)"⟩],
    ["the contributions", "the plan's value", "the assistance holdback amount", "the 207.05 tax"]⟩

/-! ## Truths -/

/-- The non-taxable portion never exceeds the payment. -/
theorem nonTaxable_le (p : Payment) (e : Cents) : nonTaxable p e ≤ p.amount := Nat.min_le_left _ _

/-- The payment splits into its non-taxable portion and its income. -/
theorem split (p : Payment) (e : Cents) : nonTaxable p e + taxable p e = p.amount := by
  unfold taxable; exact Nat.add_sub_cancel' (nonTaxable_le p e)

/-- A plan funded only by grants, bonds and growth: with no contributions and no 207.05 tax, the whole payment is
income. -/
theorem no_contributions (p : Payment) (h : p.contributionsBefore = 0) (h' : p.taxed207 = 0) :
    taxable p 0 = p.amount := by
  simp [taxable, nonTaxable, withoutD, h, h']

/-- If unrecovered contributions are at least the plan's value net of the holdback, nothing is income. -/
theorem all_contributions (p : Payment) (e : Cents) (hc : 0 < p.fmvBefore - p.holdback)
    (h : p.fmvBefore - p.holdback ≤ p.contributionsBefore - e) : taxable p e = 0 := by
  have : p.amount ≤ withoutD p e := by
    unfold withoutD
    exact (Nat.le_div_iff_mul_le hc).2 (Nat.mul_le_mul_left _ h)
  simp only [taxable, nonTaxable]
  rw [Nat.min_eq_left (Nat.le_trans this (Nat.le_add_right _ _)), Nat.sub_self]

/-- From age 80, at most a third of the plan's value (plus annuity payments) may be paid out in a year. -/
theorem cap_from_80 (fmv : Cents) (age : Nat) (h : 80 ≤ age) : ldapCap fmv age = fmv / 3 := by
  unfold ldapCap
  rw [Nat.max_eq_right h]
  simp [Nat.add_sub_cancel_left]

/-- A contribution that would take the total over $200,000 is not allowed. -/
theorem over_cap (e c : Cents) (h : lifetimeContributions < e + c) : contributionAllowed e c = false := by
  simp [contributionAllowed]; exact h

/-- A trust that has not borrowed and has no business or non-qualified investment has nothing taxable. -/
theorem trust_exempt (i : Int) : ({ taxableIncome := i } : TrustYear).taxable = 0 := rfl

/-- A trust that borrowed is taxed on all its taxable income. -/
theorem trust_borrowed (t : TrustYear) (h : t.borrowed = true) : t.taxable = t.taxableIncome := by
  simp [TrustYear.taxable, h]

/-- `explain` concludes the payment is tax-free exactly when no part of it is income. -/
theorem explain_sound (p : Payment) (e : Cents) : (explain p e).conclusion = decide (taxable p e = 0) := rfl

end Canteen.ITA.DisabilitySavings
