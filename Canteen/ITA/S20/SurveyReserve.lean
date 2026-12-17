import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The reserve for vessels' quadrennial surveys: 20(1)(o), 12(1)(h) and Regulation 3600

*Income Tax Act* and *Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in
`statute/ITA-12-1-h-20-1-o-ITR-3600.txt`):

**20(1)(o)** A taxpayer deducts the prescribed reserve for expenses it will incur on quadrennial or other special
surveys required under the Canada Shipping Act or by an approved classification society; **12(1)(h)** the reserve
deducted for the preceding year is included in income.

**Regulation 3600(1)** The prescribed reserve is (a) 1/4 of the estimate of the survey's expenses for the third year
before the year the survey is scheduled for, (b) 1/2 for the second, (c) 3/4 for the first, and (d) for the scheduled
year, if at its end the survey is not completed so far as to let the vessel proceed on a voyage, the estimate less the
survey expenses actually incurred in the year. **(2)** The estimate is a fair and reasonable estimate, made when filing
the return for the third year before, of the expenses the survey will necessarily cause and that no one is likely to
reimburse. A quadrennial survey is a periodical survey (or extended inspection) other than an annual one or one at the
vessel's construction; a survey is the drydocking, examination and inspection of the vessel and the work ordered on it
so that a safety and inspection certificate may issue or its class be kept.

Amounts are in cents.
-/

namespace Canteen.ITA.SurveyReserve

open Canteen

inductive Kind where
  | quadrennial
  /-- Another special survey or extended inspection required by the Act or a classification society. -/
  | special
  | annual
  | atConstruction
  deriving Repr, DecidableEq, Inhabited

def Kind.qualifies : Kind → Bool
  | .quadrennial | .special => true
  | _ => false

/-- A survey of a vessel, the year it is scheduled for, and the estimate made with the return three years before. -/
structure Survey where
  kind : Kind := .quadrennial
  scheduledYear : Nat
  estimate : Cents
  /-- Survey expenses actually incurred in the scheduled year. -/
  incurredInScheduledYear : Cents := 0
  /-- At the end of the scheduled year, the survey had progressed far enough for the vessel to proceed on a voyage. -/
  completedForVoyage : Bool := false
  deriving Repr, Inhabited

/-- 3600(1): the reserve for the survey for a year. -/
def Survey.reserve (s : Survey) (year : Nat) : Cents :=
  if !s.kind.qualifies then 0
  else if year + 3 == s.scheduledYear then s.estimate / 4
  else if year + 2 == s.scheduledYear then s.estimate / 2
  else if year + 1 == s.scheduledYear then s.estimate * 3 / 4
  else if year == s.scheduledYear && !s.completedForVoyage then s.estimate - s.incurredInScheduledYear
  else 0

/-- 20(1)(o) for the year, over all the taxpayer's surveys. -/
def deduction (ss : List Survey) (year : Nat) : Cents := (ss.map (·.reserve year)).sum

/-- 12(1)(h): last year's reserve. -/
def inclusion (ss : List Survey) (year : Nat) : Cents := deduction ss (year - 1)

/-- The net effect on income of the two, as a signed amount (negative: a net deduction). -/
def net (ss : List Survey) (year : Nat) : Int := (inclusion ss year : Int) - deduction ss year

/-! ## Properties -/

/-- An annual survey, or one at construction, has no reserve. -/
theorem annual_none (s : Survey) (y : Nat) (h : s.kind.qualifies = false) : s.reserve y = 0 := by
  simp [Survey.reserve, h]

/-- Once the vessel can sail at the end of the scheduled year, nothing is reserved that year: the earlier reserve comes
back into income against the actual expenses deducted. -/
theorem completed_nil (s : Survey) (hc : s.completedForVoyage = true) : s.reserve s.scheduledYear = 0 := by
  simp [Survey.reserve, hc]

/-- The reserve never exceeds the estimate. -/
theorem reserve_le (s : Survey) (y : Nat) : s.reserve y ≤ s.estimate := by
  unfold Survey.reserve
  split
  · exact Nat.zero_le _
  split
  · exact Nat.div_le_self _ _
  split
  · exact Nat.div_le_self _ _
  split
  · exact Nat.div_le_of_le_mul (by omega)
  split
  · exact Nat.sub_le _ _
  · exact Nat.zero_le _

def explain (ss : List Survey) (year : Nat) : Finding :=
  ⟨decide (0 < deduction ss year), [⟨s!"Survey reserve for {year}: {formatCents (deduction ss year)}; last year's " ++
    s!"{formatCents (inclusion ss year)} included.", "ITA 20(1)(o), 12(1)(h); ITR 3600"⟩], []⟩

end Canteen.ITA.SurveyReserve
