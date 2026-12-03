import Canteen.Core.Answer
import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# 128.1(4)(a), (b) for a corporation, and sections 219.1 and 219.3: corporate emigration

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-128.1-4-a-b-219.1-219.3.txt`):

**128.1(4)(a)** A corporation that ceases to be resident in Canada has its taxation year end immediately before, a new
one beginning then. **(b)** It is deemed to have disposed of each property it owns (with none of the exclusions an
individual has) for its fair market value, immediately before: so its accrued gains, recapture and inventory profits are
taxed in the final year.

**219.1(1)** It then pays a tax of 25% × (A − B): A, the fair market value of all its property immediately before; B,
(a) the paid-up capital of its shares, (b) its debts and obligations outstanding (not dividends payable or this tax), and
(c) four times the earlier emigration or branch tax for a year beginning before 1996 after it last became resident. So it
is a proxy for the dividend withholding tax its surplus would have paid. **(2)** The paid-up capital is nil if a Canadian
corporation controlled by non-residents owns shares of it and it becomes that corporation's foreign affiliate (foreign
affiliate dumping). **219.3** A treaty limiting the rate on a dividend to a parent replaces 25% with the treaty rate,
unless one of the main reasons for becoming resident in the other country was to reduce this or Part XIII tax.

Property values, costs and the treaty rate (in basis points) are given. Amounts are rounded down to the cent.
-/

namespace Canteen.ITA.CorporateEmigration

/-! ## The deemed disposition, 128.1(4)(b) -/

inductive Kind where
  | capital
  /-- Depreciable property of a class; its capital cost and its share of the undepreciated capital cost. -/
  | depreciable (capitalCost ucc : Cents)
  | inventory
  deriving Repr, DecidableEq, Inhabited

structure Property where
  fairMarketValue : Cents
  /-- The adjusted cost base (capital), or the cost (inventory). For depreciable property, the capital cost. -/
  cost : Cents
  kind : Kind := .capital
  deriving Repr, DecidableEq, Inhabited

/-- The capital gain (or, if negative, loss) on the deemed disposition. -/
def Property.gain (p : Property) : Int :=
  match p.kind with
  | .capital => (p.fairMarketValue : Int) - p.cost
  | .depreciable capitalCost _ => ((p.fairMarketValue - capitalCost : Nat) : Int)
  | .inventory => 0

/-- Income (or loss) on the deemed disposition: recapture on depreciable property, profit on inventory. -/
def Property.income (p : Property) : Int :=
  match p.kind with
  | .capital => 0
  | .depreciable capitalCost ucc => ((min p.fairMarketValue capitalCost : Nat) : Int) - ucc
  | .inventory => (p.fairMarketValue : Int) - p.cost

def gains (ps : List Property) : Int := (ps.map (·.gain)).sum
def income (ps : List Property) : Int := (ps.map (·.income)).sum
def value (ps : List Property) : Cents := (ps.map (·.fairMarketValue)).sum

/-! ## The emigration tax, 219.1 and 219.3 -/

structure Facts where
  property : List Property
  paidUpCapital : Cents
  /-- (b): debts and obligations outstanding (not dividends payable or this tax). -/
  debts : Cents
  /-- (c): the earlier emigration or branch tax, for a year beginning before 1996 after it last became resident. -/
  priorTax : Cents := 0
  /-- 219.1(2): a Canadian shareholder controlled by non-residents of which it becomes a foreign affiliate. -/
  affiliateDumping : Bool := false
  /-- 219.3: a treaty rate on dividends to a parent, in basis points, and whether a main reason for the move was to
  reduce this or Part XIII tax. -/
  treatyRateBp : Option Nat := none
  avoidancePurpose : Answer := .fact false
  deriving Repr, Inhabited

/-- B. -/
def Facts.b (f : Facts) : Cents := (if f.affiliateDumping then 0 else f.paidUpCapital) + f.debts + 4 * f.priorTax

/-- 219.3: the rate. -/
def Facts.rateBp (f : Facts) : Nat :=
  match f.treatyRateBp with
  | some r => if f.avoidancePurpose.value then 2500 else min r 2500
  | none => 2500

/-- 219.1(1): the tax. -/
def Facts.tax (f : Facts) : Cents := f.rateBp * (value f.property - f.b) / 10000

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨f.tax > 0, [
    ⟨s!"Every property deemed disposed of at fair market value: gains {c (gains f.property).toNat}, income {c (income f.property).toNat}.",
      "ITA 128.1(4)(a), (b)"⟩,
    ⟨s!"Property worth {c (value f.property)} less {c f.b} of paid-up capital and debts, at {f.rateBp / 100}%: {c f.tax}.",
      "ITA 219.1, 219.3"⟩], f.avoidancePurpose.judgments⟩

/-! ## Truths -/

private theorem pct (r v b : Nat) (h : r ≤ 2500) : r * (v - b) / 10000 ≤ 2500 * v / 10000 :=
  Nat.div_le_div_right (Nat.mul_le_mul h (Nat.sub_le _ _))

theorem rate_le (f : Facts) : f.rateBp ≤ 2500 := by
  unfold Facts.rateBp; split
  · split
    · exact Nat.le_refl _
    · exact Nat.min_le_right _ _
  · exact Nat.le_refl _

/-- Never more than 25% of the property's value. -/
theorem tax_le (f : Facts) : f.tax ≤ 2500 * value f.property / 10000 := pct _ _ _ (rate_le f)

/-- 219.1(2): ignoring the paid-up capital never lowers the tax. -/
theorem dumping_raises (f : Facts) : f.tax ≤ ({ f with affiliateDumping := true } : Facts).tax := by
  unfold Facts.tax Facts.b Facts.rateBp
  simp only
  refine Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.sub_le_sub_left ?_ _))
  exact Nat.add_le_add_right (Nat.add_le_add_right (Nat.zero_le _) _) _

/-- A corporation whose debts and paid-up capital cover its property pays nothing. -/
theorem no_surplus (f : Facts) (h : value f.property ≤ f.b) : f.tax = 0 := by
  simp [Facts.tax, Nat.sub_eq_zero_of_le h]

end Canteen.ITA.CorporateEmigration
