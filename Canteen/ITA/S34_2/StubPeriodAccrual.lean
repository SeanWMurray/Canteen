import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 34.2: a corporation's stub period accrual of partnership income

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-34.2-1-10.txt`):

**34.2(1) "significant interest"** a corporation's membership interest in a partnership where it, with related or
affiliated persons, is entitled to more than 10% of the partnership's income or loss, or of its net assets on its
ceasing to exist. **"adjusted stub period accrual"** (a) [(A − B) × C/D] − (E + F): A the corporation's share of the
partnership's income and taxable capital gains for its fiscal periods ending in the corporation's year (other than
dividends deductible under 112 or 113); B its share of their losses and allowable capital losses (the allowable capital
losses only up to the taxable capital gains in A); C the days in both the year and the fiscal period that begins in it
and ends after it; D the days in the fiscal periods ending in the year; E qualified resource expenses designated under
(6); F any other amount designated. ((b) covers the first year of a multi-tier alignment, not encoded.)

**34.2(2)** A corporation (not a professional corporation) includes its adjusted stub period accrual where it has a
significant interest at the end of the last fiscal period ending in the year, another fiscal period begins in the year
and ends after it, and at the end of the year it is entitled to a share of that period's income or loss. **(3)** A
corporation that becomes a member during a fiscal period that begins in its year and ends after it, but by its
filing-due date, with a significant interest at the period's end, may include the lesser of an amount designated and
A × B/C: its income from the partnership for the period, by the days in the year over the period's days. **(4)** The
next year the amount is deducted (the capital gains part as an allowable capital loss). **(5)** The amounts have the
character and proportions of the partnership's allocations; the capital dividend account ignores them. **(7)** Not for a
corporation that becomes bankrupt in the year. **(9)** Not before a multi-tier alignment's first aligned period.
**(10)** Designations cannot be amended or revoked.

The shares, days and designations are given; the (6) limit on E is a fact. 34.2(11) to (18) (the transitional reserve
for 2011) are not encoded. Each formula is rounded down to the cent.
-/

namespace Canteen.ITA.StubPeriodAccrual

/-- "significant interest": more than 10% (in basis points) of the income or loss, or of the net assets. -/
def significant (incomeBp assetsBp : Nat) : Bool := decide (1000 < incomeBp) || decide (1000 < assetsBp)

structure Facts where
  /-- (2): not a professional corporation; (7) not bankrupt in the year; (9) not before a multi-tier alignment. -/
  professional : Bool := false
  bankrupt : Bool := false
  beforeAlignment : Bool := false
  /-- (2)(a): its shares of the income (or loss) and of the net assets, in basis points, with related and affiliated
  persons. -/
  incomeBp : Nat
  assetsBp : Nat := 0
  /-- (2)(b), (c): another fiscal period begins in the year and ends after it, and at the end of the year the
  corporation is entitled to a share of it. -/
  straddling : Bool := true
  /-- A: its share of the partnership's income, and of its taxable capital gains, for the periods ending in the year
  (dividends deductible under 112 or 113 out). -/
  income : Cents
  taxableGains : Cents := 0
  /-- B: its share of the losses and allowable capital losses. -/
  losses : Cents := 0
  allowableLosses : Cents := 0
  /-- C, D: days. -/
  daysInYear : Nat
  daysEnding : Nat
  /-- E, F: designations. -/
  resourceDesignation : Cents := 0
  otherDesignation : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Facts.a (f : Facts) : Cents := f.income + f.taxableGains

/-- B: losses, with allowable capital losses only up to the taxable capital gains in A. -/
def Facts.b (f : Facts) : Cents := f.losses + min f.allowableLosses f.taxableGains

/-- "adjusted stub period accrual" (a). -/
def accrual (f : Facts) : Cents :=
  if f.daysEnding = 0 then 0 else (f.a - f.b) * f.daysInYear / f.daysEnding - (f.resourceDesignation + f.otherDesignation)

/-- 34.2(2): the conditions. -/
def applies (f : Facts) : Bool :=
  !f.professional && !f.bankrupt && !f.beforeAlignment && significant f.incomeBp f.assetsBp && f.straddling

/-- 34.2(2): the inclusion. -/
def inclusion (f : Facts) : Cents := if applies f then accrual f else 0

/-- 34.2(5)(a)(i): the part that is taxable capital gains, in the proportion of the allocations. -/
def gainPart (f : Facts) : Cents := if f.a = 0 then 0 else inclusion f * f.taxableGains / f.a

/-- 34.2(5)(a)(i): the part that is income. -/
def incomePart (f : Facts) : Cents := inclusion f - gainPart f

/-- 34.2(3): a new member's designated inclusion. -/
structure NewMember where
  professional : Bool := false
  bankrupt : Bool := false
  /-- A significant interest at the end of the period, which ends after the year but by its filing-due date. -/
  qualifies : Bool := true
  /-- A: its income from the partnership for the period; B: the days in both the year and the period; C: its days. -/
  periodIncome : Cents
  daysInYear : Nat
  periodDays : Nat
  designated : Cents
  deriving Repr, DecidableEq, Inhabited

def NewMember.inclusion (n : NewMember) : Cents :=
  if n.professional || n.bankrupt || !n.qualifies || n.periodDays = 0 then 0
  else min n.designated (n.periodIncome * n.daysInYear / n.periodDays)

/-- 34.2(4): the next year's deduction (income part) and allowable capital loss (gains part). -/
def reversal (f : Facts) : Cents × Cents := (incomePart f, gainPart f)

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨inclusion f > 0, [⟨s!"Partnership income of {c (f.a - f.b)} for the periods ending in the year, for the {f.daysInYear} days of the " ++
      s!"next period in the year over {f.daysEnding}, less designations: {c (inclusion f)} accrued, to be deducted next year.",
      "ITA 34.2(1), (2), (4)"⟩], []⟩

/-! ## Truths -/

/-- Never more than the net income prorated. -/
theorem inclusion_le (f : Facts) : inclusion f ≤ (f.a - f.b) * f.daysInYear / f.daysEnding := by
  unfold inclusion accrual; split
  · split
    · exact Nat.zero_le _
    · exact Nat.sub_le _ _
  · exact Nat.zero_le _

/-- 34.2(4), (5): the reversal gives back exactly what was included. -/
theorem reversal_total (f : Facts) : (reversal f).1 + (reversal f).2 = inclusion f := by
  have : gainPart f ≤ inclusion f := by
    unfold gainPart; split
    · exact Nat.zero_le _
    · rename_i h
      exact Nat.div_le_of_le_mul (Nat.le_trans (Nat.mul_le_mul_left _ (Nat.le_add_left _ _)) (Nat.le_of_eq (Nat.mul_comm _ _)))
  exact Nat.sub_add_cancel this

/-- A 10% interest is not significant; more than 10% is. -/
theorem ten_percent : significant 1000 1000 = false ∧ significant 1001 0 = true := by decide

/-- A professional corporation includes nothing. -/
theorem professional_nil (f : Facts) (h : f.professional = true) : inclusion f = 0 := by simp [inclusion, applies, h]

end Canteen.ITA.StubPeriodAccrual
