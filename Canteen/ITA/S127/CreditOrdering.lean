import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Credit ordering: business foreign tax credits claimed, a cooperative's investment tax credit against patronage
# withholding, and partnership years for assistance: 126(2.3), 127(6), (23)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-126-2.3-127-6-23.txt`):

**126(2.3)** A 126(2)(a) claim for a country is (a) first for the year's business-income tax there, the rest for unused
foreign tax credits; (b) earlier years' unused credits are claimed before later ones; and (c) each only to the extent
not claimed before. **127(6)** A cooperative withholding tax under 135(3) from a patronage payment may keep, instead of
remitting it, up to its investment tax credit at the end of the preceding year (for property and expenditures to then),
less what it deducted under 127(5) for that year and what it kept earlier in the year; what it keeps reduces its
investment tax credit and is deemed remitted on the recipient's account. **127(23)** For 127(18) to (22), a
partnership's taxation year is its fiscal period, and its filing-due date is a corporation's.

Credits, withholdings and claims are given.
-/

namespace Canteen.ITA.CreditOrdering

open Canteen

/-! ## Business foreign tax credits, 126(2.3) -/

/-- An unused foreign tax credit of an earlier year, and what was claimed on it before. -/
structure Unused where
  year : Nat
  amount : Cents
  claimedBefore : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Unused.left (u : Unused) : Cents := u.amount - u.claimedBefore

/-- (b), (c): apply `n` to the unused credits, in the order given (earliest first), each to the extent not claimed. -/
def applyUnused : List Unused → Cents → List Cents
  | [], _ => []
  | u :: us, n => min u.left n :: applyUnused us (n - u.left)

private def insertByYear (u : Unused) : List Unused → List Unused
  | [] => [u]
  | v :: vs => if u.year ≤ v.year then u :: v :: vs else v :: insertByYear u vs

/-- Earliest year first. -/
def byYear : List Unused → List Unused
  | [] => []
  | u :: us => insertByYear u (byYear us)

/-- (a) to (c): the claim, split into the current year's tax and the unused credits it uses (earliest first). -/
def split (claim currentTax : Cents) (unused : List Unused) : Cents × List Cents :=
  let cur := min claim currentTax
  (cur, applyUnused (byYear unused) (claim - cur))

/-! ## A cooperative's patronage withholding, 127(6) -/

/-- (a) to (c): the most a cooperative may keep from the 135(3) withholding. -/
def keepable (itcPrior deductedPrior keptEarlier : Cents) : Cents := itcPrior - (deductedPrior + keptEarlier)

/-- (6): what it keeps of a withholding, and (d) the investment tax credit left. -/
def keep (withheld itcPrior deductedPrior keptEarlier : Cents) : Cents :=
  min withheld (keepable itcPrior deductedPrior keptEarlier)

def itcAfter (itc kept : Cents) : Cents := itc - kept

/-! ## Partnerships, 127(23) -/

/-- (23): a partnership's taxation year end for 127(18) to (22) is its fiscal period end; its filing-due date is six
months later (a corporation's), given as a month count. -/
def filingDueMonths : Nat := 6

theorem keep_le (w i d k : Cents) : keep w i d k ≤ w := Nat.min_le_left _ _

theorem current_first (c t : Cents) (u : List Unused) : (split c t u).1 ≤ t := Nat.min_le_right _ _

theorem applyUnused_length (us : List Unused) (n : Cents) : (applyUnused us n).length = us.length := by
  induction us generalizing n with
  | nil => rfl
  | cons _ _ ih => simp [applyUnused, ih]

def explain (withheld itcPrior deductedPrior keptEarlier : Cents) : Finding :=
  ⟨decide (0 < keep withheld itcPrior deductedPrior keptEarlier),
    [⟨s!"The cooperative keeps {formatCents (keep withheld itcPrior deductedPrior keptEarlier)} of the withholding.",
      "ITA 127(6)"⟩], []⟩

end Canteen.ITA.CreditOrdering
