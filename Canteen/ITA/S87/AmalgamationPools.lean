import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Paragraphs 87(2)(h), (i), (l), (m), (v) and (z): reserves, pools and carryforwards that continue on an amalgamation

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-87-2-h-i-l-m-v-z.txt`):

**87(2)(h)** For bad and doubtful debt deductions (20(1)(l), (l.1), (p)), the predecessors' receivables are treated as
having been included in the new corporation's income (so it may deduct or reserve for them). **(i)** For the 20(1)(n)
reserve, amounts the predecessors included for property sold are treated as the new corporation's. **(l)** For section
37 (the SR&ED pool) and Part VIII, the new corporation continues each predecessor. **(m)** A capital gains reserve
(40(1)(a)(iii), 44(1)(e)(iii)) a predecessor claimed for its last year is treated as the new corporation's for its
previous year: brought into its income and claimable again. **(v)** For 110.1, its unused gifts continue. **(z)** For
126(7) and (2.3), its unused foreign tax credits continue.

The predecessors' balances at the end of their last years are given; the new corporation's opening balances are their
sums.
-/

namespace Canteen.ITA.AmalgamationPools

structure Predecessor where
  /-- (h): receivables included in income, and the doubtful debt reserve deducted for the last year. -/
  receivables : Cents := 0
  doubtfulReserve : Cents := 0
  /-- (i): the 20(1)(n) reserve for the last year. -/
  instalmentReserve : Cents := 0
  /-- (l): the SR&ED pool. -/
  scientificPool : Cents := 0
  /-- (m): the capital gains reserve claimed for the last year. -/
  capitalGainsReserve : Cents := 0
  /-- (v), (z): unused gifts and unused foreign tax credits, by year. -/
  gifts : List (Nat × Cents) := []
  foreignTaxCredits : List (Nat × Cents) := []
  deriving Repr, DecidableEq, Inhabited

/-- The new corporation's opening balances: the sums. -/
def total (f : Predecessor → Cents) (ps : List Predecessor) : Cents := (ps.map f).sum

/-- 87(2)(h), (i), (m) with 87(2)(g): the reserves the predecessors claimed come into the new corporation's income in its
first year (where it may claim them again). -/
def reservesIncluded (ps : List Predecessor) : Cents :=
  total (·.doubtfulReserve) ps + total (·.instalmentReserve) ps + total (·.capitalGainsReserve) ps

/-- (l): the SR&ED pool continued. -/
def scientificPool (ps : List Predecessor) : Cents := total (·.scientificPool) ps

/-- (v), (z): the carryforwards, each in its year. -/
def gifts (ps : List Predecessor) : List (Nat × Cents) := ps.flatMap (·.gifts)
def foreignTaxCredits (ps : List Predecessor) : List (Nat × Cents) := ps.flatMap (·.foreignTaxCredits)

/-- (m): the new corporation's capital gains reserve for its first year: as it claims, up to what it brought in (and
the 40(1)(a)(iii) limit, given). -/
def capitalGainsReserve (ps : List Predecessor) (claim limit : Cents) : Cents :=
  min claim (min (total (·.capitalGainsReserve) ps) limit)

def explain (ps : List Predecessor) : Finding :=
  let c := formatCents
  ⟨true, [⟨s!"Reserves brought into income {c (reservesIncluded ps)}; SR&ED pool {c (scientificPool ps)}; " ++
    s!"{(gifts ps).length} years of gifts and {(foreignTaxCredits ps).length} of foreign tax credits carried.",
    "ITA 87(2)(g), (h), (i), (l), (m), (v), (z)"⟩], []⟩

/-! ## Truths -/

/-- The opening balances add the predecessors'. -/
theorem total_append (f : Predecessor → Cents) (a b : List Predecessor) : total f (a ++ b) = total f a + total f b := by
  simp [total, List.map_append, List.sum_append]

/-- (m): the new corporation's reserve never exceeds what the predecessors claimed. -/
theorem reserve_le (ps : List Predecessor) (c l : Cents) : capitalGainsReserve ps c l ≤ total (·.capitalGainsReserve) ps :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _)

/-- (v), (z): nothing is lost: every predecessor's carryforward years are kept. -/
theorem gifts_kept (p : Predecessor) (ps : List Predecessor) (h : p ∈ ps) (g : Nat × Cents) (hg : g ∈ p.gifts) :
    g ∈ gifts ps := List.mem_flatMap.mpr ⟨p, h, hg⟩

end Canteen.ITA.AmalgamationPools
