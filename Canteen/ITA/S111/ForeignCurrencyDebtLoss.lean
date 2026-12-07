import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsection 111(12): foreign currency debts on a loss restriction event

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-111-12.txt`):

**111(12)** For 111(4), a taxpayer owing a foreign currency debt whose repayment would give a capital gain or loss is
deemed to own, just before the loss restriction event, a property (a) whose adjusted cost base is A + B − C: A the
principal at the current exchange rate, B and C the parts of gains and capital losses earlier recognized on the debt
because of 111(12) reasonably attributable to that principal; and (b) whose fair market value is the principal at the
rate when it was borrowed. So an accrued currency loss on the debt is realized under 111(4)(c), (d), and an accrued gain
may be realized by designation under 111(4)(e); 40(10), (11) then adjust the gain or loss on repayment.

Principal is in units of the foreign currency, rates in millionths of a dollar; B and C are given. Amounts are rounded
down.
-/

namespace Canteen.ITA.ForeignCurrencyDebtLoss

open Canteen

structure Debt where
  /-- Principal owed at the measurement time, in the foreign currency (cents). -/
  principal : Nat
  /-- Exchange rates (millionths) when borrowed and at the measurement time. -/
  rateBorrowed : Nat
  rateNow : Nat
  /-- B and C: earlier 111(12) gains and capital losses attributable to the principal. -/
  earlierGains : Cents := 0
  earlierLosses : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- A: the principal at the current rate. -/
def Debt.a (d : Debt) : Cents := d.principal * d.rateNow / 1000000

/-- (a): A + B − C. -/
def Debt.acb (d : Debt) : Cents := d.a + d.earlierGains - d.earlierLosses

/-- (b): the principal at the rate when borrowed. -/
def Debt.value (d : Debt) : Cents := d.principal * d.rateBorrowed / 1000000

/-- 111(4)(c), (d): the capital loss realized on the deemed property (the debt's accrued currency loss). -/
def Debt.lossRealized (d : Debt) : Cents := d.acb - d.value

/-- 111(4)(e): the most gain a designation can realize (the debt's accrued currency gain). -/
def Debt.designableGain (d : Debt) : Cents := d.value - d.acb

theorem loss_or_gain (d : Debt) : d.lossRealized = 0 ∨ d.designableGain = 0 := by
  unfold Debt.lossRealized Debt.designableGain
  rcases Nat.le_total d.acb d.value with h | h
  · exact Or.inl (Nat.sub_eq_zero_of_le h)
  · exact Or.inr (Nat.sub_eq_zero_of_le h)

/-- An unchanged rate, with no earlier amounts, gives neither. -/
theorem same_rate (p r : Nat) : ({ principal := p, rateBorrowed := r, rateNow := r } : Debt).lossRealized = 0 := by
  simp [Debt.lossRealized, Debt.acb, Debt.a, Debt.value]

def explain (d : Debt) : Finding :=
  ⟨decide (0 < d.lossRealized),
    [⟨s!"Deemed property: adjusted cost base {formatCents d.acb}, fair market value {formatCents d.value}.",
      "ITA 111(12)"⟩,
     ⟨s!"Capital loss realized: {formatCents d.lossRealized}; gain available to designate: {formatCents d.designableGain}.",
      "ITA 111(4)(c) to (e)"⟩], []⟩

end Canteen.ITA.ForeignCurrencyDebtLoss
