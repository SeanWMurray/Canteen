import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The tax on excess transfers to advanced life deferred annuities (205, 206)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-205-206.txt`):

**205(1)** The *ALDA dollar limit* is $150,000 for 2020, indexed under 117.1 and rounded to the nearest $10,000. An
*excess ALDA transfer* is the part of a transfer from an RRSP, RRIF, DPSP, RPP money purchase account or PRPP to acquire
an ALDA that exceeds 25% of (C) the value of the plan property at the end of the previous year (other than defined
benefit, VPLA and annuity property) plus (D) the transfers from the plan to ALDAs in earlier years, less (E) earlier
transfers from the plan to ALDAs. The *cumulative excess amount* at a time is the greater of the excess ALDA transfers
and the total transfers to ALDAs less the year's dollar limit, minus refunds of premiums made to correct them. **(2)**
An individual pays a tax of 1% of the cumulative excess amount at the end of each month. **(3)** The Minister may waive
it for reasonable error if steps are being taken to eliminate the excess. **206** The individual files a Part XI return
by the filing-due date and pays by the balance-due day; the Part I administrative rules apply.

The plan values, the transfers, refunds and the year's ALDA dollar limit are given.
-/

namespace Canteen.ITA.AldaExcessTax

open Canteen

/-- One transfer from a plan to acquire an ALDA. -/
structure Transfer where
  amount : Cents
  /-- C: the plan's relevant property at the end of the previous year. -/
  priorYearValue : Cents
  /-- D: transfers from the plan to ALDAs in earlier years. -/
  earlierYears : Cents
  /-- E: all earlier transfers from the plan to ALDAs. -/
  earlier : Cents
  deriving Repr, DecidableEq

/-- The room under the 25% limit, 0.25(C + D) − E. -/
def room (t : Transfer) : Cents := (t.priorYearValue + t.earlierYears) / 4 - t.earlier

/-- The excess ALDA transfer, A − B. -/
def excessTransfer (t : Transfer) : Cents := t.amount - room t

/-- The cumulative excess amount, given the transfers so far, refunds so far and the year's dollar limit. -/
def cumulativeExcess (ts : List Transfer) (refunds limit : Cents) : Cents :=
  max (ts.map excessTransfer).sum ((ts.map Transfer.amount).sum - limit) - refunds

/-- 205(2), (3): the tax for a month, unless waived. -/
def monthlyTax (ts : List Transfer) (refunds limit : Cents) (waived : Bool := false) : Cents :=
  if waived then 0 else cumulativeExcess ts refunds limit / 100

def explain (ts : List Transfer) (refunds limit : Cents) : Finding :=
  let c := formatCents
  ⟨cumulativeExcess ts refunds limit > 0,
    [⟨s!"Excess ALDA transfers total {c (ts.map excessTransfer).sum}; transfers of {c (ts.map Transfer.amount).sum} " ++
        s!"against a dollar limit of {c limit}.", "ITA 205(1)"⟩,
     ⟨s!"The cumulative excess amount is {c (cumulativeExcess ts refunds limit)}; the month's tax is " ++
        s!"{c (monthlyTax ts refunds limit)}.", "ITA 205(2)"⟩],
    ["plan values", "transfers and refunds", "the year's ALDA dollar limit"]⟩

/-! ## Truths -/

/-- A transfer within 25% of the prior year's value, with no earlier transfers, is never excess. -/
theorem within_quarter (t : Transfer) (h : t.amount * 4 ≤ t.priorYearValue) (h2 : t.earlier = 0) :
    excessTransfer t = 0 := by
  have key : ∀ a c d : Nat, a * 4 ≤ c → a - ((c + d) / 4 - 0) = 0 := by intro a c d h; omega
  simp only [excessTransfer, room, h2]
  exact key _ _ _ h

/-- Refunds at least equal to both measures eliminate the excess. -/
theorem refunded (ts : List Transfer) (r l : Cents) (h1 : (ts.map excessTransfer).sum ≤ r)
    (h2 : (ts.map Transfer.amount).sum - l ≤ r) : cumulativeExcess ts r l = 0 :=
  Nat.sub_eq_zero_of_le (Nat.max_le.mpr ⟨h1, h2⟩)

/-- A waived month has no tax. -/
theorem waived_none (ts : List Transfer) (r l : Cents) : monthlyTax ts r l true = 0 := rfl

/-- `explain` concludes an excess exactly when there is one. -/
theorem explain_sound (ts : List Transfer) (r l : Cents) :
    (explain ts r l).conclusion = decide (cumulativeExcess ts r l > 0) := rfl

end Canteen.ITA.AldaExcessTax
