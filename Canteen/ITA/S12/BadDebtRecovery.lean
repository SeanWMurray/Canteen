import Canteen.ITA.S39.CapitalLossRules
import Canteen.ITA.S20.ReserveRecoveryRules

/-!
# Recovering a bad debt on class 14.1 property: 12(1)(i.1) with 39(11)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-12-1-i.1-20-4.2-39-11.txt`):

**12(1)(i.1)** An amount received in the year on account of a debt for which a bad debt deduction was made under
20(4.2) in an earlier year is included in income to the extent of A × B/C, where A is 1/2 of the amount received, B is
the amount deducted under 20(4.2) for the debt, and C is that deduction plus the amount 20(4.2) or the former 20(4.3)
deemed an allowable capital loss in respect of it. **39(11)** The rest of the half, A less the 12(1)(i.1) amount, is a
taxable capital gain. **20(4.2)** today allows 3/4 of the 20(4) deduction where 13(39) applied (eligible capital
property moved into class 14.1 in 2017) and deems no allowable capital loss, so C is B and the whole half is income;
before 2017 part of such a bad debt was an allowable capital loss, and the recovery splits in the same proportion.

The amount received, the 20(4.2) deduction and any deemed allowable capital loss are given; amounts are rounded down.
The deduction itself is `ReserveRecoveryRules.badDebt14_1`; 39(11) is `CapitalLossRules.recoveredGain`; recoveries of
ordinary bad debts, 12(1)(i), are in `DoubtfulDebts`.
-/

namespace Canteen.ITA.BadDebtRecovery

open Canteen Canteen.ITA

structure Facts where
  /-- The amount received in the year on account of the debt. -/
  received : Cents
  /-- B: the amount deducted under 20(4.2) for the debt in an earlier year. -/
  deducted : Cents
  /-- The amount 20(4.2) or 20(4.3) deemed an allowable capital loss in respect of the debt (none after 2016). -/
  deemedLoss : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- A: half the amount received. -/
def half (f : Facts) : Cents := f.received / 2

/-- C: the deduction plus the deemed allowable capital loss. -/
def total (f : Facts) : Cents := f.deducted + f.deemedLoss

/-- 12(1)(i.1): A × B/C (nothing where no 20(4.2) deduction or deemed loss was made). -/
def income (f : Facts) : Cents := if total f = 0 then 0 else half f * f.deducted / total f

/-- 39(11): the taxable capital gain, the rest of the half. -/
def gain (f : Facts) : Cents := CapitalLossRules.recoveredGain f.received (income f)

/-- Facts for a debt on a post-2016 class 14.1 disposition: the 20(4.2) deduction from the 20(4) amount. -/
def ofDisposition (received otherwise : Cents) : Facts :=
  { received, deducted := ReserveRecoveryRules.badDebt14_1 otherwise true }

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨income f > 0, [
    ⟨s!"Half the {c f.received} received is {c (half f)}; the 20(4.2) deduction was {c f.deducted} of " ++
      s!"{c (total f)}: {c (income f)} is income.", "ITA 12(1)(i.1)"⟩,
    ⟨s!"The other {c (gain f)} is a taxable capital gain.", "ITA 39(11)"⟩], []⟩

/-! ## Truths -/

theorem income_le_half (f : Facts) : income f ≤ half f := by
  unfold income; split
  · exact Nat.zero_le _
  · rename_i h
    apply Nat.div_le_of_le_mul
    have : f.deducted ≤ total f := Nat.le_add_right _ _
    rw [Nat.mul_comm (total f)]
    exact Nat.mul_le_mul_left _ this

/-- The income and the gain together are half the recovery. -/
theorem income_add_gain (f : Facts) : income f + gain f = half f := by
  unfold gain CapitalLossRules.recoveredGain
  exact Nat.add_sub_cancel' (income_le_half f)

/-- With no deemed allowable capital loss (every recovery after 2016), the whole half is income. -/
theorem no_loss_all_income (f : Facts) (h : f.deemedLoss = 0) (hd : 0 < f.deducted) : income f = half f := by
  unfold income total
  rw [h, Nat.add_zero]; split
  · rename_i h0; exact absurd h0 (Nat.ne_of_gt hd)
  · exact Nat.mul_div_cancel _ hd

end Canteen.ITA.BadDebtRecovery
