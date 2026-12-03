import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 125.6: the Canadian journalism labour tax credit

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-125.6.txt`):

**125.6(1) "qualifying journalism organization"** A qualified Canadian journalism organization that holds no
broadcasting licence and, if a corporation with share capital, meets the Canadian ownership conditions of a Canadian
newspaper. **"eligible newsroom employee"** An employee who works on average at least 26 hours a week, is (or is expected
to be) employed for at least 40 consecutive weeks, and spends at least 75% of their time producing original written news
content. **"qualifying labour expenditure"** For a year beginning after 2022, for each such employee, the lesser of $85,000
× (the year's qualifying days, at most 365) / 365 and the salary or wages payable for the qualifying part of the year less
the assistance for it not repaid.

**125.6(2)** A qualifying journalism organization (other than a partnership) filing the prescribed form is deemed to
have paid on account of its tax, on its balance-due day: (b) for a year beginning after 2022 and ending before 2027, 35%
of its qualifying labour expenditures less its Aid to Publishers funding; (c) for a year straddling 2027, 35% of the
part for days before 2027 and 25% of the part for days after, less that funding; (d) after 2026, 25%. **(2.1)** A
partnership's credit, so computed, goes to its members (other than partnerships and specified members) by their
specified proportions. **(3)** The credit is government assistance received at the end of the year.
-/

namespace Canteen.ITA.JournalismLabourCredit

structure Organization where
  qualifiedCanadian : Bool
  broadcastingLicence : Bool := false
  /-- 19(5) "Canadian newspaper" (e)(iii), for a corporation with share capital. -/
  canadianOwnership : Bool := true
  deriving Repr

def Organization.qualifying (o : Organization) : Bool :=
  o.qualifiedCanadian && !o.broadcastingLicence && o.canadianOwnership

structure Employee where
  averageWeeklyHours : Nat
  /-- Employed, or expected to be, for at least 40 consecutive weeks. -/
  fortyWeeks : Bool
  /-- Percent of time producing original written news content. -/
  newsPercent : Nat
  /-- Salary or wages for the qualifying part of the year, and the assistance for them not repaid. -/
  salary : Cents
  assistance : Cents := 0
  deriving Repr

def Employee.eligible (e : Employee) : Bool :=
  decide (26 ≤ e.averageWeeklyHours) && e.fortyWeeks && decide (75 ≤ e.newsPercent)

/-- "qualifying labour expenditure", (b): `days` is the year's qualifying days. -/
def Employee.expenditure (e : Employee) (days : Nat) : Cents :=
  if e.eligible then min (8500000 * min 365 days / 365) (e.salary - e.assistance) else 0

structure Year where
  /-- Days of the year the taxpayer is a qualifying journalism organization, and how many are before 2027. -/
  qualifyingDays : Nat
  daysBefore2027 : Nat
  employees : List Employee
  /-- Aid to Publishers funding received in the year. -/
  aidToPublishers : Cents := 0
  deriving Repr

def Year.total (y : Year) : Cents := (y.employees.map (·.expenditure y.qualifyingDays)).sum

/-- (2)(b) to (d): 35% of the part of the expenditures for days before 2027, 25% of the rest, less the funding. -/
def credit (o : Organization) (y : Year) : Cents :=
  if !o.qualifying || y.qualifyingDays = 0 then 0 else
    let a := y.total
    let before := min y.daysBefore2027 y.qualifyingDays
    (35 * (a * before / y.qualifyingDays) + 25 * (a * (y.qualifyingDays - before) / y.qualifyingDays)) / 100
      - y.aidToPublishers

/-- (2.1): a member's share of a partnership's credit, by its specified proportion over those of eligible members. -/
def memberShare (partnershipCredit proportion eligibleTotal : Cents) : Cents :=
  if eligibleTotal = 0 then 0 else partnershipCredit * proportion / eligibleTotal

/-! ## Results -/

/-- Never more than $85,000 per employee. -/
theorem expenditure_le (e : Employee) (d : Nat) : e.expenditure d ≤ 8500000 := by
  unfold Employee.expenditure
  split
  · refine Nat.le_trans (Nat.min_le_left _ _) (Nat.div_le_of_le_mul ?_)
    rw [Nat.mul_comm 365]
    exact Nat.mul_le_mul_left _ (Nat.min_le_left _ _)
  · exact Nat.zero_le _

theorem ineligible (e : Employee) (d : Nat) (h : e.eligible = false) : e.expenditure d = 0 := by
  simp [Employee.expenditure, h]

private theorem part_le (a b q : Nat) (h : b ≤ q) : a * b / q + a * (q - b) / q ≤ a := by
  rcases Nat.eq_zero_or_pos q with hq | hq
  · subst hq; simp
  · have h1 : a * b / q + a * (q - b) / q ≤ (a * b + a * (q - b)) / q := by
      apply (Nat.le_div_iff_mul_le hq).mpr
      rw [Nat.add_mul]
      exact Nat.add_le_add (Nat.div_mul_le_self _ _) (Nat.div_mul_le_self _ _)
    rw [← Nat.mul_add, Nat.add_sub_cancel' h, Nat.mul_div_cancel _ hq] at h1
    exact h1

private theorem rate_le (a x y : Nat) (h : x + y ≤ a) : (35 * x + 25 * y) / 100 ≤ 35 * a / 100 := by
  apply Nat.div_le_div_right
  omega

/-- At most 35% of the qualifying labour expenditures. -/
theorem credit_le (o : Organization) (y : Year) : credit o y ≤ 35 * y.total / 100 := by
  unfold credit
  split
  · exact Nat.zero_le _
  · exact Nat.le_trans (Nat.sub_le _ _)
      (rate_le _ _ _ (part_le _ _ _ (Nat.min_le_right _ _)))

theorem not_qualifying (o : Organization) (y : Year) (h : o.qualifying = false) : credit o y = 0 := by
  simp [credit, h]

theorem share_le (c p t : Cents) (h : p ≤ t) : memberShare c p t ≤ c := by
  unfold memberShare
  split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm t]; exact Nat.mul_le_mul_left _ h)

def explain (o : Organization) (y : Year) : Finding :=
  ⟨credit o y > 0, [⟨s!"Canadian journalism labour tax credit: {formatCents (credit o y)} on {formatCents y.total} of qualifying labour expenditures.",
    "ITA 125.6(2)"⟩], []⟩

end Canteen.ITA.JournalismLabourCredit
