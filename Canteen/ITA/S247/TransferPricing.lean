import Canteen.Core.Answer
import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 247: transfer pricing

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-247.txt`):

**247(2)** Subsection (2.02) applies where a taxpayer (or partnership) and a non-resident with whom it does not deal at
arm's length participate in a transaction or series that includes actual conditions different from arm's length
conditions (**(2.01)** including a condition that would have existed at arm's length but does not). **(2.02)** The
amounts determined under the Act are adjusted to what they would have been under arm's length conditions. **(10)** An
adjustment that does not increase a transfer pricing adjustment (a downward one) is made only if the Minister thinks it
appropriate.

**247(1)** **"transfer pricing capital adjustment"** ½ of reductions of the adjusted cost base of capital property (other
than depreciable property) and all reductions of the capital cost of depreciable property; **"transfer pricing income
adjustment"** the increases in income (or decreases in a loss); the **setoff adjustments** are the reverse.

**247(3)** A penalty of 10% of (a) the capital and income adjustments, less those relating to transactions for which the
taxpayer made reasonable efforts to determine and use arm's length amounts (or a qualifying cost contribution
arrangement), and less the setoff adjustments relating to such transactions, where that exceeds (b) the lesser of 10%
of its gross revenue (before (2.02), 69(1), (1.2) and 245) and $10,000,000. **(4)** Reasonable efforts are deemed not
made unless contemporaneous documentation describing the property or services, terms, participants, functions, methods
and circumstances was made by the documentation-due date (and updated each year, and provided within 30 days of a
request).

**247(12)** For Part XIII, a Canadian corporation is deemed to pay a dividend to each non-arm's length non-resident (other
than a controlled foreign affiliate) of the capital (without the ½) and income adjustments relating to it, less the
setoffs relating to it; **(13)** reduced, with the Minister's concurrence, by amounts the non-resident repays.

Each transaction's upward and downward adjustments, its kind, the reasonable efforts (often a judgment call) and the
documentation are given. Percentages are rounded down to the cent.
-/

namespace Canteen.ITA.TransferPricing

inductive Kind where
  /-- An adjusted cost base of non-depreciable capital property (counted at ½). -/
  | capitalProperty
  /-- A capital cost of depreciable property. -/
  | depreciable
  /-- An amount of income or loss. -/
  | income
  deriving Repr, DecidableEq, Inhabited

/-- A transaction or series with a non-resident not at arm's length. -/
structure Transaction where
  counterparty : String
  kind : Kind
  /-- (2.02): the adjustment increasing income (or reducing cost), and the one decreasing income (or increasing cost). -/
  increase : Cents := 0
  decrease : Cents := 0
  /-- (3)(a)(ii)(B): reasonable efforts to determine and use arm's length amounts; (A) a qualifying cost contribution
  arrangement. -/
  reasonableEfforts : Answer := .fact false
  costContribution : Bool := false
  /-- (4): contemporaneous documentation made, kept up and provided in time. -/
  documented : Bool := false
  /-- (12): the counterparty is a controlled foreign affiliate (for section 17) throughout. -/
  controlledForeignAffiliate : Bool := false
  deriving Repr, Inhabited

/-- (4): reasonable efforts (or a qualifying arrangement) count only with the documentation. -/
def Transaction.protected (t : Transaction) : Bool := t.documented && (t.costContribution || t.reasonableEfforts.value)

/-- The share counted in the transfer pricing adjustments: ½ for capital property. -/
def counted (k : Kind) (x : Cents) : Cents := match k with
  | .capitalProperty => x / 2
  | _ => x

structure Facts where
  transactions : List Transaction
  /-- (3)(b)(i): gross revenue before (2.02), 69(1), (1.2) and 245. -/
  grossRevenue : Cents
  /-- (10): the Minister considers the downward adjustments appropriate. -/
  downwardAllowed : Bool := true
  /-- (13): amounts repaid by each non-resident with the Minister's concurrence. -/
  repatriated : List (String × Cents) := []
  /-- The Part XIII rate on the (12) dividends, in basis points. -/
  withholdingBp : Nat := 2500
  deriving Repr, Inhabited

/-- The transfer pricing capital and income adjustments. -/
def adjustments (f : Facts) : Cents := (f.transactions.map fun t => counted t.kind t.increase).sum

/-- The setoff adjustments (if (10) allows them). -/
def setoffs (f : Facts) (pred : Transaction → Bool := fun _ => true) : Cents :=
  if f.downwardAllowed then ((f.transactions.filter pred).map fun t => counted t.kind t.decrease).sum else 0

/-- (3)(a)(ii): the adjustments relating to protected transactions. -/
def protectedAdjustments (f : Facts) : Cents :=
  ((f.transactions.filter (·.protected)).map fun t => counted t.kind t.increase).sum

/-- (3)(a). -/
def netAdjustment (f : Facts) : Cents := adjustments f - (protectedAdjustments f + setoffs f (·.protected))

/-- (3)(b): the lesser of 10% of gross revenue and $10,000,000. -/
def threshold (f : Facts) : Cents := min (f.grossRevenue / 10) 1000000000

/-- 247(3): the penalty. -/
def penalty (f : Facts) : Cents := if threshold f < netAdjustment f then netAdjustment f / 10 else 0

/-- (12)(b): the dividend deemed paid to a counterparty: its increases (capital without the ½) less its setoffs; (13) less
what it repaid. -/
def deemedDividend (f : Facts) (who : String) : Cents :=
  let ts := f.transactions.filter fun t => t.counterparty == who && !t.controlledForeignAffiliate
  let up := (ts.map (·.increase)).sum
  let down := if f.downwardAllowed then (ts.map (·.decrease)).sum else 0
  let back := ((f.repatriated.filter (·.1 == who)).map (·.2)).sum
  (up - down) - back

/-- Part XIII on it. -/
def withholding (f : Facts) (who : String) : Cents := deemedDividend f who * f.withholdingBp / 10000

def judgments (f : Facts) : List String :=
  f.transactions.foldl (fun acc t => mergeIds acc t.reasonableEfforts.judgments) []

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨penalty f > 0, [
    ⟨s!"Transfer pricing adjustments {c (adjustments f)}; less {c (protectedAdjustments f)} with documented reasonable efforts " ++
      s!"and their setoffs: {c (netAdjustment f)}.", "ITA 247(1), (3)(a), (4)"⟩,
    ⟨s!"Against a threshold of {c (threshold f)}: a penalty of {c (penalty f)}.", "ITA 247(3)(b)"⟩], judgments f⟩

/-! ## Truths -/

/-- Within the threshold, no penalty. -/
theorem within_threshold (f : Facts) (h : netAdjustment f ≤ threshold f) : penalty f = 0 := by
  simp [penalty, Nat.not_lt.mpr h]

/-- The penalty is at most 10% of the adjustments. -/
theorem penalty_le (f : Facts) : penalty f ≤ adjustments f / 10 := by
  unfold penalty; split
  · exact Nat.div_le_div_right (Nat.sub_le _ _)
  · exact Nat.zero_le _

/-- (4): undocumented efforts protect nothing. -/
theorem undocumented (t : Transaction) (h : t.documented = false) : t.protected = false := by
  simp [Transaction.protected, h]

/-- The threshold never exceeds $10,000,000. -/
theorem threshold_le (f : Facts) : threshold f ≤ 1000000000 := Nat.min_le_right _ _

end Canteen.ITA.TransferPricing
