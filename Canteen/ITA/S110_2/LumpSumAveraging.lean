import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Retroactive lump-sum averaging (110.2, 120.31)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-110.2-120.31.txt`):

**110.2(1)** A *qualifying amount* (other than interest) is included in income and is (a) received under a court order,
judgment, arbitration award or settlement of proceedings and is employment income or damages for loss of employment,
(b) a lump-sum pension benefit for periodic payments of earlier years, (c) a wage loss replacement, disability or
support amount under 6(1)(f), (f.1), 56(1)(a)(iv) or (b), or (d) prescribed, less deductions under 8(1)(b), (n),
(n.1), 60(n), (o.1) or 110(1)(f) for it. An *eligible taxation year* ended after 1977 and before the year of receipt,
the individual was resident throughout it, and it did not end in a year of bankruptcy or fall in a former section 119
averaging period. The *specified portion* is the part relating to an eligible year, to the extent the individual was
entitled to it then. **(2)** An individual (not a trust) may deduct the specified portions received in the year if
they total at least $3,000. **120.31(2)**, **(3)** Tax is then increased, for each eligible year, by the notional tax:
the tax for that year recomputed with the portion added, plus notional interest from May 1 of the next year to the year
of receipt at the 164(3) rate if the year is earlier than the previous one, less the tax actually payable for it.

Recomputed tax and notional interest are given; one receipt per eligible year is assumed (120.31(3)(a)(ii) does not
arise).
-/

namespace Canteen.ITA.LumpSumAveraging

open Canteen

inductive Kind where
  | employmentAward | pensionArrears | wageLoss | supportArrears | prescribed | interest
  deriving Repr, DecidableEq, Inhabited

/-- One eligible year to which part of the amount relates. -/
structure Portion where
  year : Nat
  amount : Cents
  /-- Resident throughout, not a year of bankruptcy, not in a former averaging period. -/
  eligibleYear : Bool := true
  /-- Entitled to it in that year. -/
  entitled : Bool := true
  /-- Tax for the year as assessed, and recomputed with the portion added. -/
  taxPayable : Cents
  taxWith : Cents
  /-- Notional interest (years before the previous one). -/
  interest : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 110.2(1): the specified portion, for a qualifying (non-interest) amount. -/
def specified (k : Kind) (receiptYear : Nat) (p : Portion) : Cents :=
  if k ≠ .interest && p.eligibleYear && p.entitled && 1977 < p.year && p.year < receiptYear then p.amount else 0

def total (k : Kind) (y : Nat) (ps : List Portion) : Cents := (ps.map (specified k y)).sum

/-- 110.2(2): the deduction from taxable income in the year of receipt. -/
def deduction (isTrust : Bool) (k : Kind) (y : Nat) (ps : List Portion) : Cents :=
  if !isTrust && decide (300000 ≤ total k y ps) then total k y ps else 0

/-- 120.31(2), (3): the tax added for one eligible year. -/
def addition (p : Portion) : Cents := p.taxWith + p.interest - p.taxPayable

/-- 120.31(2): the total added, for the portions deducted. -/
def added (isTrust : Bool) (k : Kind) (y : Nat) (ps : List Portion) : Cents :=
  if deduction isTrust k y ps > 0 then ((ps.filter fun p => specified k y p > 0).map addition).sum else 0

/-- Whether averaging lowers tax, given the tax saved in the year of receipt by the deduction. -/
def worthwhile (isTrust : Bool) (k : Kind) (y : Nat) (ps : List Portion) (taxSaved : Cents) : Bool :=
  deduction isTrust k y ps > 0 && decide (added isTrust k y ps < taxSaved)

def explain (k : Kind) (y : Nat) (ps : List Portion) (saved : Cents) : Finding :=
  let c := formatCents
  ⟨worthwhile false k y ps saved,
    [⟨s!"Specified portions {c (total k y ps)}; deduction {c (deduction false k y ps)}.", "ITA 110.2(1), (2)"⟩,
      ⟨s!"Notional tax added {c (added false k y ps)} against {c saved} saved.", "ITA 120.31(2), (3)"⟩],
    ["the kind of amount", "the years it relates to and entitlement", "recomputed tax and notional interest"]⟩

/-! ## Truths -/

/-- Under $3,000 there is no deduction. -/
theorem under_threshold (t : Bool) (k : Kind) (y : Nat) (ps : List Portion) (h : total k y ps < 300000) :
    deduction t k y ps = 0 := by
  simp [deduction, Nat.not_le.mpr h]

/-- Trusts cannot average. -/
theorem no_trusts (k : Kind) (y : Nat) (ps : List Portion) : deduction true k y ps = 0 := by simp [deduction]

/-- Interest is never a qualifying amount. -/
theorem interest_out (y : Nat) (p : Portion) : specified .interest y p = 0 := by simp [specified]

/-- A portion for the year of receipt itself cannot be averaged back. -/
theorem same_year (k : Kind) (y : Nat) (p : Portion) (h : p.year = y) : specified k y p = 0 := by
  simp [specified, h]

/-- `explain` concludes averaging is worthwhile exactly when it is. -/
theorem explain_sound (k : Kind) (y : Nat) (ps : List Portion) (s : Cents) :
    (explain k y ps s).conclusion = worthwhile false k y ps s := rfl

end Canteen.ITA.LumpSumAveraging
