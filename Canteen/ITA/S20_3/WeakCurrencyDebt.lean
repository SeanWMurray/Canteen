import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 20.3: weak currency debt

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-20.3.txt`):

**20.3(1) "weak currency debt"** A debt in a foreign currency (the weak currency) incurred after February 27, 2000 where
(a) the money (or the property acquired) is used, directly or indirectly, to earn income from a business or property in,
or to settle an obligation in, another currency (the final currency); (b) it and any other such debt in the same series
exceed $500,000; and (c) its interest rate exceeds by more than two percentage points the rate on an equivalent debt in
the final currency on the same terms (for a floating rate, tested at the commitment time).

**20.3(2)** For a taxpayer other than a bank, trust company, credit union or insurer: (a) interest deducted for a period
cannot exceed the interest on the equivalent final-currency debt; (b) the foreign exchange gain or loss on settling the
debt is income or a deduction from the business or property to which it relates; (c) interest denied by (a) is treated
as paid to settle the debt.

**20.3(3)** Gains and losses on a designated hedge decrease or increase the interest and principal paid.

**20.3(4)** Principal repaid early is treated as a separate debt from the commitment time.

Amounts are in Canadian dollars at the times concerned.
-/

namespace Canteen.ITA.WeakCurrencyDebt

structure Debt where
  /-- (a): used, directly or indirectly, to earn income (or settle an obligation) in another currency. -/
  finalCurrencyUse : Bool
  /-- (b): the debt with the other debts of the same series. -/
  seriesAmount : Cents
  /-- (c): the weak-currency rate and the equivalent final-currency rate, in basis points a year. -/
  rateBp : Nat
  finalRateBp : Nat
  /-- 248(1) "specified financial institution" (a), (b), (c) or (e): a bank, trust company, credit union or insurer. -/
  financialInstitution : Bool := false
  /-- The principal borrowed, at the exchange date. -/
  borrowed : Cents
  deriving Repr

/-- "weak currency debt". -/
def Debt.weak (d : Debt) : Bool :=
  d.finalCurrencyUse && d.seriesAmount > 50000000 && d.rateBp > d.finalRateBp + 200

def Debt.applies (d : Debt) : Bool := d.weak && !d.financialInstitution

structure Period where
  /-- Interest accrued in the weak currency. -/
  interest : Cents
  /-- (2)(a): the interest that would have accrued on the equivalent final-currency debt. -/
  equivalent : Cents
  /-- (3): foreign exchange gain (positive) or loss (negative) on a designated hedge of the interest. -/
  hedge : Int := 0
  deriving Repr

/-- (3): the interest after the hedge. -/
def Period.hedged (p : Period) : Cents := (p.interest - p.hedge).toNat

/-- (2)(a): the interest deductible. -/
def deduction (d : Debt) (p : Period) : Cents := if d.applies then min p.hedged p.equivalent else p.hedged

/-- (2)(c): interest denied. -/
def denied (d : Debt) (p : Period) : Cents := p.hedged - deduction d p

/-- (2)(b), (c): the foreign exchange gain (or, negative, loss) on settlement, the denied interest treated as paid to
settle the debt. `repaid` is the principal paid, after (3). -/
def fxGain (d : Debt) (ps : List Period) (repaid : Cents) : Int :=
  d.borrowed - repaid - (if d.applies then ((ps.map (denied d)).sum : Int) else 0)

/-! ## Results -/

theorem deduction_le (d : Debt) (p : Period) : deduction d p ≤ p.hedged := by
  unfold deduction
  split
  · exact Nat.min_le_left _ _
  · exact Nat.le_refl _

/-- (2)(a): never more than the final-currency interest. -/
theorem deduction_le_equivalent (d : Debt) (p : Period) (h : d.applies = true) : deduction d p ≤ p.equivalent := by
  simp only [deduction, h, ↓reduceIte]
  exact Nat.min_le_right _ _

/-- A spread of two points or less, $500,000 or less, or a financial institution: all the interest is deductible. -/
theorem not_weak (d : Debt) (p : Period) (h : d.rateBp ≤ d.finalRateBp + 200 ∨ d.seriesAmount ≤ 50000000 ∨
    d.financialInstitution = true) : deduction d p = p.hedged := by
  have : d.applies = false := by
    unfold Debt.applies Debt.weak
    rcases h with h | h | h
    · have : ¬ (d.rateBp > d.finalRateBp + 200) := Nat.not_lt.mpr h
      simp [this]
    · have : ¬ (d.seriesAmount > 50000000) := Nat.not_lt.mpr h
      simp [this]
    · simp [h]
  simp [deduction, this]

/-- Each period's interest is split between the deduction and the denied amount. -/
theorem split (d : Debt) (p : Period) : deduction d p + denied d p = p.hedged := by
  unfold denied
  exact Nat.add_sub_cancel' (deduction_le d p)

private theorem k (a b c x y z : Nat) (h1 : a + b = c) (h2 : x + y = z) : (a + x) + (b + y) = c + z := by omega

private theorem sumsN (d : Debt) (ps : List Period) :
    (ps.map (deduction d)).sum + (ps.map (denied d)).sum = (ps.map Period.hedged).sum := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    simp only [List.map_cons, List.sum_cons]
    exact k _ _ _ _ _ _ (split d p) ih

private theorem sums (d : Debt) (ps : List Period) :
    ((ps.map (deduction d)).sum : Int) + ((ps.map (denied d)).sum : Int) = ((ps.map Period.hedged).sum : Int) := by
  exact_mod_cast sumsN d ps

private theorem zero_sum (ps : List Period) (f : Period → Nat) (h : ∀ p, f p = 0) : (ps.map f).sum = 0 := by
  induction ps with
  | nil => rfl
  | cons p ps ih => simp [h, ih]

/-- (2)(b), (c): over the life of the debt, the interest deducted less the foreign exchange gain (plus the loss) is the
whole cost of the borrowing: all interest paid plus principal repaid, less principal borrowed. Interest denied is
recognized on settlement. -/
theorem conserved (d : Debt) (ps : List Period) (repaid : Cents) :
    ((ps.map (deduction d)).sum : Int) - fxGain d ps repaid = ((ps.map Period.hedged).sum : Int) + repaid - d.borrowed := by
  have hs := sums d ps
  unfold fxGain
  split
  · omega
  · rename_i h
    have hz : (ps.map (denied d)).sum = 0 :=
      zero_sum ps _ (fun p => by simp [denied, deduction, h])
    rw [hz] at hs
    omega

def explain (d : Debt) (p : Period) : Finding :=
  ⟨d.applies, [⟨s!"Weak currency debt: interest deductible limited to {formatCents (deduction d p)}.", "ITA 20.3(2)(a)"⟩], []⟩

end Canteen.ITA.WeakCurrencyDebt
