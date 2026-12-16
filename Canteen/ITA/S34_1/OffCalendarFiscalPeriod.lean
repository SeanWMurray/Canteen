import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 34.1 and subsections 249.1(1) to (7): a proprietor's off-calendar fiscal period

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-34.1-249.1-1-7.txt`):

**249.1(1)** A fiscal period is the period for which accounts are made up, but (a) a corporation's may not exceed 53
weeks, (b) an individual's (and a partnership of individuals' or professional corporations') may not end after the end
of the calendar year in which it began (unless the business is not carried on in Canada), (c) certain multi-tier
partnerships' likewise, and (d) any other's may not exceed 12 months. **(3)** The next fiscal period begins right after.
**(4)** (b) does not apply to a business carried on by an individual alone, or by a partnership all of whose members are
individuals (and which is not itself a member of a partnership), if the individual elects in prescribed form by the
filing-due date for the year of the first fiscal period beginning after 1994. **(5)** Nor to a tax shelter business.
**(6)** The election may be revoked. **(7)** No change in fiscal period without the Minister's concurrence.

**34.1(1)** Where an individual (not a graduated rate estate) has elected under 249.1(4) and a fiscal period begins in
the year and ends after it, the individual includes (A − B) × C/D: A its income from the business for fiscal periods
ending in the year; B the lesser of the 110.6 taxable capital gains in A and the 110.6 deduction; C the days it carries
on the business in the year in that later period; D the days in the fiscal periods ending in the year. **(2)** In the
year the business begins (no earlier than the start of the first such period), it may include up to (A − B) × C/D,
A the income for that period, D its days, as it designates. **(3)** The amount included under (1) or (2) is deducted the
next year. **(8)** (1) and (2) do not apply in a year the individual dies or ceases the business, or becomes bankrupt.
**(9)** Where the individual dies after the end of a fiscal period ending in the year, and another ends because of the
death (the short period), the legal representative may elect (or file a separate 150(4) return) to include (A − B) ×
C/D for the short period, A and D for the other periods ending in the year.

Days and incomes are given; each formula is rounded down to the cent.

A proprietor who disposes of a business may keep its fiscal period under 25 (`CeasingBusiness`).
-/

namespace Canteen.ITA.OffCalendarFiscalPeriod

/-- 249.1(1), (4) to (6): who must end the fiscal period at the end of the calendar year. -/
structure Taxpayer where
  /-- 249.1(1)(b): an individual, or a partnership of individuals or professional corporations, carrying on business
  in Canada. -/
  calendarRule : Bool := true
  /-- 249.1(4)(a), (b): carried on by an individual alone, or by a partnership all of whose members are individuals and
  which is not a member of a partnership. -/
  eligibleForElection : Bool := true
  /-- 249.1(4)(c), (d): the election filed on time. -/
  elected : Bool := false
  /-- 249.1(5): the expenditures are primarily tax shelter investments. -/
  taxShelter : Bool := false
  /-- 249.1(6): the election revoked. -/
  revoked : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 249.1(4): the alternative method applies. -/
def Taxpayer.alternative (t : Taxpayer) : Bool := t.eligibleForElection && t.elected && !t.taxShelter && !t.revoked

/-- 249.1(1)(b): the fiscal period beginning in `beginYear` may end in `endYear`. -/
def Taxpayer.mayEndIn (t : Taxpayer) (beginYear endYear : Nat) : Bool :=
  if t.calendarRule && !t.alternative then endYear == beginYear else endYear ≤ beginYear + 1

/-- 34.1(1): the year's facts. -/
structure Year where
  /-- A: the income from the business for the fiscal periods ending in the year. -/
  income : Cents
  /-- B: the 110.6 taxable capital gains in A, and the 110.6 deduction for the year. -/
  qualifyingGains : Cents := 0
  deduction110_6 : Cents := 0
  /-- C: the days in the year in the fiscal period that ends after it; D: the days in the periods ending in the year. -/
  daysAfter : Nat
  daysEnding : Nat
  /-- 34.1(8): the individual dies, ceases the business, or becomes bankrupt in the year. -/
  ends : Bool := false
  /-- 34.1(3): the amount included under (1) or (2) for the preceding year. -/
  priorAddition : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- B: the lesser of the 110.6 gains in A and the 110.6 deduction. -/
def Year.b (y : Year) : Cents := min y.qualifyingGains y.deduction110_6

/-- 34.1(1): the additional business income. -/
def Year.addition (y : Year) : Cents :=
  if y.ends || y.daysEnding = 0 then 0 else (y.income - y.b) * y.daysAfter / y.daysEnding

/-- The year's income from the business: the periods ending in it, plus (1), less (3). -/
def Year.businessIncome (y : Year) : Cents := y.income + y.addition - y.priorAddition

/-- 34.1(2): the year a business begins. -/
structure FirstYear where
  /-- A: the income for the first fiscal period (ending after the year); B as in (1). -/
  periodIncome : Cents
  qualifyingGains : Cents := 0
  deduction110_6 : Cents := 0
  /-- C: its days in the year; D: its days. -/
  daysInYear : Nat
  periodDays : Nat
  /-- (c): the amount designated. -/
  designated : Cents
  ends : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 34.1(2): the lesser of the designation and (A − B) × C/D. -/
def FirstYear.addition (y : FirstYear) : Cents :=
  if y.ends || y.periodDays = 0 then 0
  else min y.designated ((y.periodIncome - min y.qualifyingGains y.deduction110_6) * y.daysInYear / y.periodDays)

/-- 34.1(9): the year of death, with a short period ending on it. -/
structure DeathYear where
  /-- A: the income for the other fiscal periods ending in the year; B as in (1). -/
  income : Cents
  qualifyingGains : Cents := 0
  deduction110_6 : Cents := 0
  /-- C: the days in the short period; D: in the other periods ending in the year. -/
  shortDays : Nat
  otherDays : Nat
  /-- (d): the representative elects, or files a 150(4) return. -/
  elected : Bool
  deriving Repr, DecidableEq, Inhabited

def DeathYear.addition (y : DeathYear) : Cents :=
  if !y.elected || y.otherDays = 0 then 0 else (y.income - min y.qualifyingGains y.deduction110_6) * y.shortDays / y.otherDays

def explain (y : Year) : Finding :=
  let c := formatCents
  ⟨y.addition > 0, [⟨s!"Income of {c y.income} for the fiscal period ending in the year; for the {y.daysAfter} days of the next period " ++
      s!"in the year, {c y.addition} more; less last year's {c y.priorAddition}: {c y.businessIncome}.", "ITA 34.1(1), (3)"⟩], []⟩

/-! ## Truths -/

/-- 34.1(1): never more than the income for the periods ending in the year times C/D. -/
theorem addition_le (y : Year) : y.addition ≤ y.income * y.daysAfter / y.daysEnding := by
  unfold Year.addition; split
  · exact Nat.zero_le _
  · exact Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.sub_le _ _))

/-- 34.1(1), (3): when the business earns the same each year, the additions cancel and the year's income is the
period's. -/
theorem steady (y : Year) (h : y.priorAddition = y.addition) : y.businessIncome = y.income := by
  simp [Year.businessIncome, h]

/-- 34.1(8): in the year the business ends, only last year's addition comes off. -/
theorem ending_year (y : Year) (h : y.ends = true) : y.businessIncome = y.income - y.priorAddition := by
  simp [Year.businessIncome, Year.addition, h]

/-- 249.1(1)(b): without the election, an individual's period ends in the year it began. -/
theorem calendar (t : Taxpayer) (h : t.calendarRule = true) (he : t.elected = false) (b e : Nat) :
    t.mayEndIn b e = (e == b) := by
  simp [Taxpayer.mayEndIn, Taxpayer.alternative, h, he]

end Canteen.ITA.OffCalendarFiscalPeriod
