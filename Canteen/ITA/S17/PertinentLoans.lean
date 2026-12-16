import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Deemed interest on a pertinent loan or indebtedness owed by a non-resident corporation: 17.1, with Regulation
# 4301(b.1)

*Income Tax Act* and *Income Tax Regulations*, as consolidated to 2026-10-29 (the Act verbatim in
`statute/ITA-17.1.txt`; 4301 in `statute/ITR-4301.txt`):

**17.1(1)** If, in a taxation year of a corporation resident in Canada (the CRIC) or a fiscal period of a qualifying
Canadian partnership in respect of it, a non-resident corporation (or a partnership of which it is a member) owes it an
amount that is a pertinent loan or indebtedness under 15(2.11) or 212.3(11), (a) section 17 does not apply to it, and
(b) the CRIC or partnership includes A − B: A the greater of (i) interest on it at the prescribed rate for the period it
was pertinent, and (ii) the interest payable for that period by the CRIC, the partnership, a non-arm's length Canadian
resident or a partnership of either on a debt entered into in the same series, to the extent its proceeds funded the
amount owing; B the amounts included in income as interest on it for that period. **(2)** Where a 212.3 parent or group
of parents acquires control of a CRIC not controlled by non-residents just before, nothing is included on a 212.3(11)
pertinent loan or indebtedness from then until 180 days after. **(3)** A loan is not pertinent if a tax treaty would
reduce the inclusion.

**Reg. 4301(b.1)** The prescribed rate for 17.1(1) is that of 4301(a), the Treasury bill mean plus 4%, with the mean
rounded to two decimals rather than up to a whole percentage.

Each period's days, balance and rate, the funding debts' interest and the share of their proceeds that funded the amount
owing, and the interest already included are given. Interest is computed exactly and rounded down to the cent.
-/

namespace Canteen.ITA.PertinentLoans

open Canteen

/-- 4301(b.1): the auctions' average yields in thousandths of a percent; the mean rounded to two decimals, plus 4%, in
basis points. -/
def rateBp (yields : List Nat) : Nat :=
  if yields.isEmpty then 0 else (yields.sum + 5 * yields.length) / (10 * yields.length) + 400

/-- A period in the year during which the amount owing was a pertinent loan or indebtedness. -/
structure Period where
  start : Date
  days : Nat
  balance : Cents
  rateBp : Nat
  deriving Repr, DecidableEq, Inhabited

/-- (2): the days of a period within the 180 days after control was acquired. -/
def graceDays (p : Period) (acquired : Date) : Nat :=
  let s := max p.start.toDays acquired.toDays
  let e := min (p.start.toDays + p.days) (acquired.toDays + 181)
  e - s

/-- A debt of the CRIC or a related Canadian that funded the amount owing, (ii). -/
structure Funding where
  interestPayable : Cents
  /-- The share of its proceeds that funded the amount owing, in basis points. -/
  fundedBp : Nat
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  /-- 15(2.11) or 212.3(11). -/
  pertinent : Bool := true
  under212_3 : Bool := true
  /-- (3): a tax treaty would reduce the inclusion. -/
  treatyReduces : Bool := false
  periods : List Period
  funding : List Funding := []
  /-- (2): when a 212.3 parent acquired control of the CRIC, not then controlled by non-residents. -/
  controlAcquired : Option Date := none
  /-- B: amounts included in income as interest on it for the period. -/
  interestIncluded : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (3): still pertinent. -/
def Facts.applies (f : Facts) : Bool := f.pertinent && !f.treatyReduces

/-- (1)(a): section 17 is displaced. -/
def Facts.section17Applies (f : Facts) : Bool := !f.applies

/-- The days counted in a period, after (2). -/
def Facts.counted (f : Facts) (p : Period) : Nat :=
  match f.controlAcquired with
  | some d => if f.under212_3 then p.days - graceDays p d else p.days
  | none => p.days

/-- A(i). -/
def Facts.prescribedInterest (f : Facts) : Cents :=
  (f.periods.map fun p => p.balance * p.rateBp * f.counted p).sum / 3650000

/-- A(ii). -/
def Facts.fundingInterest (f : Facts) : Cents := (f.funding.map fun d => d.interestPayable * d.fundedBp / 10000).sum

def Facts.a (f : Facts) : Cents := max f.prescribedInterest f.fundingInterest

/-- (1)(b): A − B. -/
def Facts.inclusion (f : Facts) : Cents := if f.applies then f.a - f.interestIncluded else 0

/-! ## Truths -/

theorem treaty_nil (f : Facts) (h : f.treatyReduces = true) : f.inclusion = 0 := by
  simp [Facts.inclusion, Facts.applies, h]

theorem inclusion_le_a (f : Facts) : f.inclusion ≤ f.a := by
  unfold Facts.inclusion; split
  · exact Nat.sub_le _ _
  · exact Nat.zero_le _

theorem displaces_17 (f : Facts) (h : f.applies = true) : f.section17Applies = false := by
  simp [Facts.section17Applies, h]

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨f.applies, [⟨s!"Prescribed-rate interest {c f.prescribedInterest}, funding interest {c f.fundingInterest}; less " ++
    s!"{c f.interestIncluded} already included: {c f.inclusion}.", "ITA 17.1(1); ITR 4301(b.1)"⟩], []⟩

end Canteen.ITA.PertinentLoans
