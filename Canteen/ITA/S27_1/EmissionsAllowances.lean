import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# 27.1: emissions allowances and emissions obligations

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-27.1.txt`):

**248(1)** An *emissions allowance* is an allowance, credit or similar instrument representing a unit of emissions
usable to satisfy a federal or provincial requirement governing emissions of a regulated substance; an *emissions
obligation* is an obligation to surrender one (or that one can satisfy).

**27.1(1)** Despite section 10, an emissions allowance held in a business is valued at its cost (never written down).
**(2)** On acquiring identical allowances (usable for the same obligations), the old ones are disposed of at cost and
all are reacquired at the average, (A + B) / C. **(3)** The deduction for an emissions obligation for a year is at most
A + B × C: the cost of the allowances used to settle it in the year or held at year-end usable for it, plus the
allowances still needed (D − (E + F)) at their year-end value. **(4)** What was deducted for an obligation not settled
in the year is included the next year. **(5)** An allowance surrendered to settle an obligation is disposed of at its
cost. **(6)** At the year-end before a loss restriction event, allowances are written down to the lower of cost and
value, which becomes their cost.

Counts, costs and values are given.
-/

namespace Canteen.ITA.EmissionsAllowances

open Canteen

/-! ## Identical allowances, (1), (2) -/

/-- A pool of identical allowances: how many, and each one's cost. -/
structure Pool where
  count : Nat
  unitCost : Cents
  deriving Repr, DecidableEq, Inhabited

def Pool.total (p : Pool) : Cents := p.count * p.unitCost

/-- (2): acquiring `n` more for `cost` in total: each now costs (A + B) / C. -/
def Pool.acquire (p : Pool) (n : Nat) (cost : Cents) : Pool :=
  let c := p.count + n
  ⟨c, if c = 0 then 0 else (p.total + cost) / c⟩

/-- (5), and a sale: `n` leave the pool at the average cost; surrendered, the proceeds are that cost (no gain or loss);
sold, the gain or loss is income or a loss from the business. -/
def Pool.remove (p : Pool) (n : Nat) : Pool := ⟨p.count - n, p.unitCost⟩

/-- (5): proceeds for allowances surrendered to settle an obligation. -/
def surrenderProceeds (p : Pool) (n : Nat) : Cents := min n p.count * p.unitCost

/-- A sale for `proceeds`: the income and the loss. -/
def sale (p : Pool) (n : Nat) (proceeds : Cents) : Cents × Cents :=
  let cost := min n p.count * p.unitCost
  (proceeds - cost, cost - proceeds)

/-- (1): the value at the end of the year: cost, whatever the market. -/
def yearEndValue (p : Pool) (_marketUnit : Cents) : Cents := p.total

/-- (6): the year-end before a loss restriction event: the lower of cost and value, which becomes the cost. -/
def lossRestriction (p : Pool) (marketUnit : Cents) : Pool := ⟨p.count, min p.unitCost marketUnit⟩

/-- (2): averaging never creates cost: the reacquired pool costs no more than what was paid. -/
theorem acquire_le (p : Pool) (n : Nat) (cost : Cents) : (p.acquire n cost).total ≤ p.total + cost := by
  unfold Pool.acquire Pool.total
  simp only
  split
  · simp_all
  · exact Nat.mul_div_le _ _

theorem surrender_no_gain (p : Pool) (n : Nat) :
    surrenderProceeds p n - min n p.count * p.unitCost = 0 := Nat.sub_self _

theorem lossRestriction_le (p : Pool) (m : Cents) : (lossRestriction p m).total ≤ p.total :=
  Nat.mul_le_mul_left _ (Nat.min_le_left _ _)

/-! ## The obligation, (3), (4) -/

structure Obligation where
  /-- D: allowances required to satisfy it for the year. -/
  required : Nat
  /-- E and its cost: allowances used to settle it in the year. -/
  used : Nat
  usedCost : Cents
  /-- F and its cost: allowances held at year-end usable for it. -/
  held : Nat
  heldCost : Cents
  /-- C: an allowance's value at year-end. -/
  marketUnit : Cents
  /-- The expense otherwise deductible (e.g. as accrued). -/
  claimed : Cents
  /-- Settled in the year. -/
  settled : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (3): B, the allowances still needed. -/
def Obligation.shortfall (o : Obligation) : Nat := o.required - (o.used + o.held)

/-- (3): A + B × C. -/
def Obligation.cap (o : Obligation) : Cents := o.usedCost + o.heldCost + o.shortfall * o.marketUnit

/-- (3): the deduction. -/
def Obligation.deduction (o : Obligation) : Cents := min o.claimed o.cap

/-- (4): included the next year, to the extent not settled. -/
def Obligation.reversal (o : Obligation) : Cents := if o.settled then 0 else o.deduction

theorem deduction_le_cap (o : Obligation) : o.deduction ≤ o.cap := Nat.min_le_right _ _

/-- An unsettled obligation's deduction is only a deferral: next year takes it back whole. -/
theorem unsettled_reverses (o : Obligation) (h : o.settled = false) : o.reversal = o.deduction := by
  simp [Obligation.reversal, h]

def explain (o : Obligation) : Finding :=
  ⟨decide (o.deduction < o.claimed),
    [⟨s!"Deduction for the emissions obligation: {formatCents o.deduction} (cap {formatCents o.cap}).", "ITA 27.1(3)"⟩,
     ⟨s!"Included next year: {formatCents o.reversal}.", "ITA 27.1(4)"⟩], []⟩

end Canteen.ITA.EmissionsAllowances
