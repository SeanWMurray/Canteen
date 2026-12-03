import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsection 127(5) and paragraphs (c), (e), (f) of 127(9) "investment tax credit": applying credits against tax

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127-5-9-itc.txt`):

**127(9) "investment tax credit"** (c), (e) The credits earned in the year include those earned in the preceding years (10,
as the consolidated text reads) and the 3 following years, (f) less what was deducted under 127(5) for them. **127(5)** A
taxpayer may deduct from its tax otherwise payable (a)(i) its credits for property acquired, or expenditures made, in the
year or earlier (within the window), and (a)(ii) its credits from the following years (carried back), only up to the tax
left after (i); and (b) with minimum tax, only the excess of the tax over the minimum amount.

A ledger of credits by the year earned, oldest first; the claim for a year takes the credits of that year and earlier
(within the window) oldest first, then the following years' credits, up to the tax. Credits older than the window
expire.
-/

namespace Canteen.ITA.CreditCarryover

/-- A credit earned in a year, with what is left of it. -/
structure Entry where
  year : Nat
  amount : Cents
  deriving Repr, DecidableEq, Inhabited

/-- Takes up to `room` from each entry that `ok` admits, in order; returns the amount taken and the ledger after. -/
def take (ok : Nat → Bool) : Cents → List Entry → Cents × List Entry
  | _, [] => (0, [])
  | room, e :: es =>
    let t := if ok e.year then min room e.amount else 0
    let (rest, es') := take ok (room - t) es
    (t + rest, { e with amount := e.amount - t } :: es')

/-- 127(5): the deduction for `year` against `tax`, the carryforward window `window` years, and the ledger after. -/
def claim (window year : Nat) (tax : Cents) (ledger : List Entry) : Cents × List Entry :=
  let (a, l1) := take (fun y => decide (year - window ≤ y) && decide (y ≤ year)) tax ledger
  let (b, l2) := take (fun y => decide (year < y) && decide (y ≤ year + 3)) (tax - a) l1
  (a + b, l2)

/-- The credits that expire at the end of `year`: those earned `window` years before. -/
def expiring (window year : Nat) (ledger : List Entry) : Cents :=
  ((ledger.filter fun e => e.year + window == year).map (·.amount)).sum

def explain (window year : Nat) (tax : Cents) (ledger : List Entry) : Finding :=
  let c := formatCents
  ⟨(claim window year tax ledger).1 > 0, [⟨s!"Against {c tax} of tax, {c (claim window year tax ledger).1} of credits deducted; " ++
    s!"{c (expiring window year (claim window year tax ledger).2)} expire.", "ITA 127(5); 127(9) \"investment tax credit\" (c), (e), (f)"⟩], []⟩

/-! ## Truths -/

private theorem step (room t rest : Nat) (ht : t ≤ room) (hr : rest ≤ room - t) : t + rest ≤ room := by omega

theorem take_le : ∀ (ok : Nat → Bool) (room : Cents) (es : List Entry), (take ok room es).1 ≤ room
  | _, _, [] => Nat.zero_le _
  | ok, room, e :: es => by
    simp only [take]
    apply step
    · split
      · exact Nat.min_le_left _ _
      · exact Nat.zero_le _
    · exact take_le _ _ _

/-- 127(5): never more than the tax. -/
theorem claim_le (w y : Nat) (t : Cents) (l : List Entry) : (claim w y t l).1 ≤ t := by
  simp only [claim]
  exact step _ _ _ (take_le _ _ _) (take_le _ _ _)

/-- No tax, no deduction: the credits carry on. -/
theorem no_tax (w y : Nat) (l : List Entry) : (claim w y 0 l).1 = 0 := Nat.le_zero.mp (claim_le w y 0 l)

end Canteen.ITA.CreditCarryover
