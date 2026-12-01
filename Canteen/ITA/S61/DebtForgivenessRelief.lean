import Canteen.Core.Money
import Canteen.Core.Answer
import Canteen.Core.Finding

/-!
# Sections 61.2 to 61.4: relief from the debt forgiveness inclusion

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-61.2-61.4.txt`):

**61.2** An individual (not a trust) resident in Canada throughout the year may deduct up to A + B − 0.2(C − $40,000):
A the 80(13) inclusions for the year (directly, or as the individual's share through a partnership) less 80(15)(a)
deductions; B the 56.2 inclusion (last year's 61.2 deduction coming back); C the greater of $40,000 and income without
61.2, 20(1)(ww), 56.2, 60(w), 80(13) and 80(15)(a). So the forgiven amount is taxed only as income exceeds $40,000,
at 20% of the excess.

**61.3(1)** A corporation resident in Canada throughout the year (not exempt) deducts the lesser of (a) its net 80(13)
inclusions (less 80(15)(a) deductions), and (b) A − 2(B − C − D − E): A the (a) amount; B the value of its assets at
the end of the year, the year's income taxes paid, and dividends, capital reductions, redemptions and other
distributions to non-arm's length persons in the last 12 months; C its total liabilities (by GAAP, without the year's
income taxes); D the principal of its distress preferred shares; E half of its income (without 61.3 and 61.4) over the
(a) amount. So an insolvent corporation includes only twice its net assets (plus half its other income), not the
whole inclusion. **(2)** The same for a corporation non-resident at any time in the year, on its taxable income (earned
in Canada). **(3)** Neither applies where property was transferred or debt incurred in the last 12 months partly to
increase the deduction.

**61.4** A corporation or trust resident throughout the year (or a non-resident with a fixed place of business in
Canada) may deduct a reserve up to the least of (a) A − B: A its net 80(13) inclusions of the year and earlier years
(less 80(15)(a) and 61.3 deductions); B the excess of A over the year's own net amount and the 56.3 inclusion (last
year's reserve coming back); (b) 4/5 of this year's net amount, 3/5 of last year's, 2/5 of the year before's, and 1/5
of the one before that; and (c) nil for a corporation that begins to wind up in the year (other than under 88(1)). So
the inclusion is spread over five years.

The amounts (the net inclusions by year, assets, liabilities, distributions, incomes) are given; GAAP liabilities are
a fact. Whether 61.3(3) applies is a fact or a judgment call. Amounts are rounded down to the cent.
-/

namespace Canteen.ITA.DebtForgivenessRelief

/-- 61.2: an individual's facts. -/
structure Individual where
  /-- A: 80(13) inclusions for the year (with partnership shares), less 80(15)(a) deductions. -/
  inclusions : Cents
  /-- B: the 56.2 inclusion. -/
  s56_2 : Cents := 0
  /-- C: income without 61.2, 20(1)(ww), 56.2, 60(w), 80(13) and 80(15)(a). -/
  otherIncome : Cents
  /-- Resident in Canada throughout the year, and not a trust. -/
  eligible : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- 61.2: the most the individual may deduct. -/
def Individual.limit (i : Individual) : Cents :=
  if !i.eligible then 0 else i.inclusions + i.s56_2 - (max 4000000 i.otherIncome - 4000000) / 5

/-- 61.3: a corporation's facts. -/
structure Corporation where
  /-- (a): 80(13) inclusions for the year (with partnership shares), less 80(15)(a) deductions. -/
  inclusions : Cents
  /-- B: (i) the value of the assets at the end of the year, (ii) the year's income taxes paid, (iii) distributions to
  non-arm's length persons in the last 12 months. -/
  assets : Cents
  taxesPaid : Cents := 0
  distributions : Cents := 0
  /-- C: total liabilities at the end of the year (GAAP, without the year's income taxes). -/
  liabilities : Cents
  /-- D: the principal of distress preferred shares. -/
  distressPreferred : Cents := 0
  /-- E (i): income (for (2), taxable income earned in Canada) without 61.3 and 61.4. -/
  income : Cents
  /-- Resident in Canada throughout the year and not exempt, or non-resident at some time in it (61.3(2)). -/
  eligible : Bool := true
  /-- 61.3(3): property transferred or debt incurred in the last 12 months partly to increase the deduction. -/
  manufactured : Answer := .fact false
  deriving Repr, Inhabited

/-- 61.3(1)(b) E: half of income beyond the (a) amount. -/
def Corporation.e (c : Corporation) : Cents := (c.income - c.inclusions) / 2

/-- 61.3(1)(b) B − C − D − E: the net assets (with taxes and distributions back) and half the other income. -/
def Corporation.netWorth (c : Corporation) : Cents :=
  c.assets + c.taxesPaid + c.distributions - (c.liabilities + c.distressPreferred + c.e)

/-- 61.3(1), (2): the deduction. -/
def Corporation.deduction (c : Corporation) : Cents :=
  if !c.eligible || c.manufactured.value then 0 else min c.inclusions (c.inclusions - 2 * c.netWorth)

/-- 61.4: the net 80(13) amounts by year, and the 56.3 inclusion. -/
structure Reserve where
  /-- This year's net amount (80(13) less 80(15)(a) and 61.3), and those of the last three years before it. -/
  thisYear : Cents
  lastYear : Cents := 0
  secondLast : Cents := 0
  thirdLast : Cents := 0
  /-- A: the net amounts of this year and all earlier years. -/
  cumulative : Cents
  /-- The 56.3 inclusion (last year's reserve). -/
  s56_3 : Cents := 0
  /-- (c): a corporation beginning to wind up in the year, other than under 88(1). -/
  windingUp : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 61.4(a): A − B, B the excess of A over this year's amount and the 56.3 inclusion. -/
def Reserve.paraA (r : Reserve) : Cents := r.cumulative - (r.cumulative - (r.thisYear + r.s56_3))

/-- 61.4(b): 4/5, 3/5, 2/5 and 1/5 of the four years' amounts. -/
def Reserve.paraB (r : Reserve) : Cents := (4 * r.thisYear + 3 * r.lastYear + 2 * r.secondLast + r.thirdLast) / 5

/-- 61.4: the most that may be claimed. -/
def Reserve.limit (r : Reserve) : Cents := if r.windingUp then 0 else min r.paraA r.paraB

def explainCorporation (c : Corporation) : Finding :=
  let fc := formatCents
  ⟨c.deduction > 0, [⟨s!"Net 80(13) inclusions of {fc c.inclusions}; assets, taxes and distributions less liabilities and half " ++
      s!"the other income: {fc c.netWorth}; so {fc c.deduction} is deducted for insolvency.", "ITA 61.3(1)"⟩],
    if c.eligible then c.manufactured.judgments else []⟩

/-! ## Truths -/

/-- 61.2: at or below $40,000 of other income, all of the inclusion may be deducted. -/
theorem individual_low_income (i : Individual) (h : i.eligible = true) (hc : i.otherIncome ≤ 4000000) :
    i.limit = i.inclusions + i.s56_2 := by
  simp [Individual.limit, h, Nat.max_eq_left hc]

/-- 61.3: never more than the net inclusions. -/
theorem deduction_le (c : Corporation) : c.deduction ≤ c.inclusions := by
  unfold Corporation.deduction; split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

/-- 61.3: a corporation whose liabilities exceed its assets (and taxes, distributions), with no other income, deducts
all of the inclusion. -/
theorem insolvent (c : Corporation) (he : c.eligible = true) (hm : c.manufactured.value = false)
    (h : c.assets + c.taxesPaid + c.distributions ≤ c.liabilities + c.distressPreferred + c.e) : c.deduction = c.inclusions := by
  have : c.netWorth = 0 := Nat.sub_eq_zero_of_le h
  simp [Corporation.deduction, he, hm, this]

/-- 61.3: a corporation worth at least half the inclusion deducts nothing. -/
theorem solvent (c : Corporation) (h : c.inclusions ≤ 2 * c.netWorth) : c.deduction = 0 := by
  unfold Corporation.deduction; split
  · rfl
  · rw [Nat.sub_eq_zero_of_le h]; exact Nat.min_zero _

/-- 61.4(b): never more than 4/5 of this year's amount where there is nothing from earlier years. -/
theorem reserve_first_year (r : Reserve) (h1 : r.lastYear = 0) (h2 : r.secondLast = 0) (h3 : r.thirdLast = 0) :
    r.limit ≤ 4 * r.thisYear / 5 := by
  unfold Reserve.limit; split
  · exact Nat.zero_le _
  · exact Nat.le_trans (Nat.min_le_right _ _) (by simp [Reserve.paraB, h1, h2, h3])

end Canteen.ITA.DebtForgivenessRelief
