import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Corporate instalment bases: Regulation 5301

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-5301.txt`):

**5301(1)** For 157(4) and 161(9), a corporation's first instalment base for a year is its tax under Parts I, VI, VI.1
and XIII.1 for the preceding year (before specified future tax consequences, **(10)**), times 365 over the days in that
year; **(2)** its second instalment base is the first instalment base for the preceding year. **(3)** If the preceding
year had fewer than 183 days, the greater of that and the same figure for the last preceding year of more than 182 days.

**(4)** For a new corporation formed by an 87 amalgamation, (a) in its first year the first instalment base is the total
of its predecessors' annualized taxes for their last years ((5) for a predecessor's last year under 183 days, the
greater of that and its first instalment base for that year), and the second the total of their first instalment bases
for their last years; (b) in its second year, the first instalment base is the usual one (if its first year had under
183 days, the greater of that and its first-year base), and the second its first-year first base.

**(6)** When all or substantially all of a subsidiary's property has been distributed to its parent on an 88(1)
winding-up, (a), (b) the subsidiary's bases for its year including that time are added to the parent's for its year
including it, and in the parent's next year (c) its first base gains the subsidiary's first base times the complete
months of the parent's year ended by then over 12, and (d) its second base gains the subsidiary's first base. **(8)** So
too for a transfer of all or substantially all of a corporation's property to a non-arm's length corporation with 85(1),
(2) or 142.7(3) applying to any of it. **(7), (9)** Instalments due before that time are computed without the additions.

Taxes and days are given. Amounts are rounded down to the cent.
-/

namespace Canteen.ITA.InstalmentBases

open Canteen

/-- A taxation year: its days, and its tax under Parts I, VI, VI.1 and XIII.1 before specified future tax
consequences. -/
structure TaxYear where
  days : Nat
  tax : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (1): annualized. -/
def TaxYear.annualized (y : TaxYear) : Cents := if y.days = 0 then 0 else y.tax * 365 / y.days

/-- (1), (3): the first instalment base from the preceding years (most recent first). -/
def firstBase : List TaxYear → Cents
  | [] => 0
  | y :: rest =>
    if y.days < 183 then
      match rest.find? (fun z => decide (182 < z.days)) with
      | some z => max y.annualized z.annualized
      | none => y.annualized
    else y.annualized

/-- (2). -/
def secondBase (prior : List TaxYear) : Cents := firstBase prior.tail

/-! ## Amalgamations, (4), (5) -/

structure Predecessor where
  last : TaxYear
  /-- Its first instalment base for its last taxation year. -/
  lastFirstBase : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (4)(a)(i), (5). -/
def Predecessor.contribution (p : Predecessor) : Cents :=
  if p.last.days < 183 then max p.last.annualized p.lastFirstBase else p.last.annualized

def amalgamatedFirst (ps : List Predecessor) : Cents := (ps.map (·.contribution)).sum

/-- (4)(a)(ii). -/
def amalgamatedSecond (ps : List Predecessor) : Cents := (ps.map (·.lastFirstBase)).sum

/-- (4)(b): the second year, from its first year and its first-year first base. -/
def secondYearFirst (firstYear : TaxYear) (firstYearBase : Cents) : Cents :=
  if 182 < firstYear.days then firstYear.annualized else max firstYear.annualized firstYearBase

/-! ## Wind-ups and transfers, (6) to (9) -/

structure Absorbed where
  /-- The subsidiary's (or transferor's) bases for its year that includes the particular time. -/
  first : Cents
  second : Cents
  /-- (c)(i): complete months of the parent's (or transferee's) year ended at or before that time. -/
  completeMonths : Nat
  deriving Repr, DecidableEq, Inhabited

structure Bases where
  first : Cents
  second : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (6)(a), (b), (8)(a), (b): the year that includes the time; (7), (9): instalments due before it ignore the
additions. -/
def thisYear (own : Bases) (a : Absorbed) (dueBefore : Bool) : Bases :=
  if dueBefore then own else ⟨own.first + a.first, own.second + a.second⟩

/-- (6)(c), (d), (8)(c), (d): the following year. -/
def nextYear (own : Bases) (a : Absorbed) : Bases :=
  ⟨own.first + a.first * min a.completeMonths 12 / 12, own.second + a.first⟩

/-! ## Truths -/

theorem full_year_same (t : Cents) : (TaxYear.mk 365 t).annualized = t := by
  simp [TaxYear.annualized]

theorem short_year_ge (y : TaxYear) (rest : List TaxYear) : y.annualized ≤ firstBase (y :: rest) := by
  simp only [firstBase]; split
  · split
    · exact Nat.le_max_left _ _
    · exact Nat.le_refl _
  · exact Nat.le_refl _

theorem next_first_le (own : Bases) (a : Absorbed) : (nextYear own a).first ≤ own.first + a.first := by
  unfold nextYear
  exact Nat.add_le_add_left (Nat.div_le_of_le_mul (by
    rw [Nat.mul_comm 12 a.first]; exact Nat.mul_le_mul_left _ (Nat.min_le_right _ _))) _

def explain (prior : List TaxYear) : Finding :=
  ⟨decide (0 < firstBase prior),
    [⟨s!"First instalment base {formatCents (firstBase prior)}; second {formatCents (secondBase prior)}.",
      "ITR 5301(1) to (3)"⟩], []⟩

end Canteen.ITA.InstalmentBases
