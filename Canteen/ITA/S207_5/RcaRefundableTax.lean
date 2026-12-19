import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The refundable tax on retirement compensation arrangements
# (207.5(1) "refundable tax", (2), 207.6(1), (7), 207.7(1) to (3))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-207.5-207.7-refundable-tax.txt`):

**207.5(1) "refundable tax"** of an RCA at the end of a year is (a) 50% of all contributions made while it was an RCA
(other than excluded contributions made after March 27, 2023), plus (b) 50% of the excess of the RCA trust's cumulative
income and capital gains over its cumulative losses and capital losses, less (c) 50% of all distributions made while it
was an RCA. **(2)** If the custodian elects and the property is only cash, debt, listed shares and listed mutual fund
units, the refundable tax is instead the cash, the greater of each debt's principal and value, and the shares' and
units' value. **207.6(1)** Subject property not held in a trust is deemed held by a trust created when the arrangement
was established, with the custodian as trustee. **(7)** A direct lump-sum transfer to another (resident) RCA is not
income and not deductible. **207.7(1)** The custodian pays tax equal to the increase in refundable tax over the year;
**(2)** the decrease is refunded if the return is filed within three years; **(3)** the return is due 90 days after the
year end, with the tax.

Contributions, trust income and losses, distributions and property values are given. The taxes on advantages,
prohibited investments and RCA strips (207.62 to 207.65) are not encoded.
-/

namespace Canteen.ITA.RcaRefundableTax

open Canteen

structure Totals where
  /-- (a): contributions while an RCA, other than excluded contributions after March 27, 2023. -/
  contributions : Cents
  /-- (b)(i): cumulative income and capital gains of the RCA trust. -/
  income : Cents
  /-- (b)(ii): cumulative losses and capital losses. -/
  losses : Cents
  /-- (c): distributions while an RCA. -/
  distributions : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 207.5(1) "refundable tax". -/
def refundableTax (t : Totals) : Cents :=
  t.contributions / 2 + (t.income - t.losses) / 2 - t.distributions / 2

/-- 207.5(2): the elective amount, from cash, debts (greater of principal and value) and listed securities. -/
def electedRefundableTax (cash : Cents) (debts : List (Cents × Cents)) (listed : Cents) : Cents :=
  cash + (debts.map (fun d => max d.1 d.2)).sum + listed

/-- 207.7(1): tax for the year. -/
def tax (before after : Cents) : Cents := after - before

/-- 207.7(2): refund for the year, if the return is filed within three years. -/
def refund (before after : Cents) (filedInTime : Bool) : Cents := if filedInTime then before - after else 0

def explain (before : Cents) (t : Totals) : Finding :=
  let c := formatCents
  ⟨tax before (refundableTax t) > 0,
    [⟨s!"Refundable tax {c (refundableTax t)}: half of contributions and net income less half of distributions.",
      "ITA 207.5(1) refundable tax"⟩,
     ⟨s!"From {c before}: tax {c (tax before (refundableTax t))}; refund {c (refund before (refundableTax t) true)}.",
      "ITA 207.7(1), (2)"⟩],
    ["the contributions, trust income and distributions"]⟩

/-! ## Truths -/

/-- Tax and refund are never both positive. -/
theorem not_both (b a : Cents) : tax b a = 0 ∨ refund b a true = 0 := by
  have key : ∀ b a : Nat, a - b = 0 ∨ b - a = 0 := by intro b a; omega
  simpa [tax, refund] using key b a

/-- Over two years, tax paid less refunds tracks the refundable tax: paying the rise and getting back the fall leaves
the account at the new balance. -/
theorem tracks (b a : Cents) : b + tax b a - refund b a true = a := by
  have key : ∀ b a : Nat, b + (a - b) - (b - a) = a := by intro b a; omega
  exact key b a

/-- Refundable tax never exceeds half of contributions and net income. -/
theorem le_half (t : Totals) : refundableTax t ≤ t.contributions / 2 + (t.income - t.losses) / 2 := Nat.sub_le _ _

/-- A late return forfeits the refund. -/
theorem late (b a : Cents) : refund b a false = 0 := rfl

/-- `explain` concludes tax is payable exactly when it is. -/
theorem explain_sound (b : Cents) (t : Totals) :
    (explain b t).conclusion = decide (tax b (refundableTax t) > 0) := rfl

end Canteen.ITA.RcaRefundableTax
