import Canteen.Core.Answer
import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 39(1.1), (2), (2.01) to (2.03), 40(10) and (11): foreign exchange gains and losses

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-39-1.1-2.03-40-10-11.txt`):

**39(2)** A gain or loss from fluctuations in a foreign currency's value against the Canadian dollar that is not
otherwise on income account (and not on the taxpayer's own shares) is a capital gain or loss from disposing of foreign
currency: so repaying a foreign currency debt on capital account at a different rate gives a capital gain or loss.
**39(1.1)** An individual nets the year's currency gains and losses, the first $200 of the net ignored.

**39(2.01), (2.02)** A foreign currency debt becomes *parked* when a non-arm's length holder (or one with a significant
interest in a corporate debtor) takes it over from an arm's length one, one of the main purposes being to avoid 39(2):
the debtor is deemed to realize then the gain it would have made by paying what the holder paid (or the debt's fair
market value).

**40(10), (11)** After 111(12) has realized a capital loss or gain on a foreign currency debt at an acquisition of
control, a later gain or loss on the same debt is the gain (or negative loss) otherwise, plus the earlier losses and less
the earlier gains attributable to the part repaid.

Exchange rates are in millionths (Canadian dollars per unit, × 1,000,000); conversions are rounded down to the cent.
-/

namespace Canteen.ITA.ForeignExchange

/-- Canadian dollars for a foreign amount at a rate in millionths. -/
def toCanadian (foreign : Cents) (rate : Nat) : Cents := foreign * rate / 1000000

/-- The gain (or, if negative, loss) on repaying a foreign currency debt: its Canadian amount when incurred less the
Canadian cost of repaying it. -/
def debtGain (principal : Cents) (rateIncurred rateRepaid : Nat) : Int :=
  (toCanadian principal rateIncurred : Int) - toCanadian principal rateRepaid

/-- 39(2): a currency gain or loss is capital unless on income account or on the taxpayer's own shares. -/
def capital (gain : Int) (incomeAccount ownShares : Bool) : Int := if incomeAccount || ownShares then 0 else gain

/-- 39(1.1): an individual's net currency capital gain (positive) or loss (negative), after the $200 exclusion. -/
def individualNet (gains losses : Cents) : Int :=
  ((gains - (losses + 20000) : Nat) : Int) - ((losses - (gains + 20000) : Nat) : Int)

/-- 39(2.02): a parked obligation. -/
def parked (holderNonArmsLength previouslyArmsLength : Bool) (avoidancePurpose : Answer) : Bool :=
  holderNonArmsLength && previouslyArmsLength && avoidancePurpose.value

/-- 39(2.01): the deemed gain on parking: the debt's Canadian amount when incurred, less the Canadian equivalent of what
the holder paid (or its fair market value). Only a gain. -/
def parkingGain (principal : Cents) (rateIncurred : Nat) (paidOrValue : Cents) (rateAtParking : Nat) : Cents :=
  toCanadian principal rateIncurred - toCanadian paidOrValue rateAtParking

/-- 40(11): A + B − C: the new gain (or negative loss) otherwise, plus the 111(12) losses and less the 111(12) gains
attributable to the relevant part. -/
def adjusted (newGainOrLoss : Int) (earlierLosses earlierGains : Cents) : Int := newGainOrLoss + earlierLosses - earlierGains

def explain (p : Cents) (r1 r2 : Nat) : Finding :=
  let c := formatCents
  let g := debtGain p r1 r2
  ⟨g ≠ 0, [⟨s!"A debt of {c p} (foreign), incurred at {r1} and repaid at {r2} (millionths): " ++
    (if g ≥ 0 then s!"a gain of {c g.toNat}." else s!"a loss of {c (-g).toNat}."), "ITA 39(2)"⟩], []⟩

/-! ## Truths -/

/-- 39(1.1): never both a gain and a loss. -/
private theorem one_side (g l : Nat) : g - (l + 20000) = 0 ∨ l - (g + 20000) = 0 := by omega

theorem not_both (g l : Cents) : (g - (l + 20000) : Nat) = 0 ∨ (l - (g + 20000) : Nat) = 0 := one_side g l

/-- 39(1.1): a net within $200 either way is ignored. -/
theorem within_200 (g l : Cents) (h1 : g ≤ l + 20000) (h2 : l ≤ g + 20000) : individualNet g l = 0 := by
  unfold individualNet; rw [Nat.sub_eq_zero_of_le h1, Nat.sub_eq_zero_of_le h2]; rfl

/-- 39(2): repaid at the rate it was incurred at, there is no gain or loss. -/
theorem same_rate (p : Cents) (r : Nat) : debtGain p r r = 0 := by simp [debtGain]

/-- 40(11): without earlier 111(12) amounts, the gain or loss is unchanged. -/
theorem no_history (g : Int) : adjusted g 0 0 = g := by simp [adjusted]

/-- 39(2.02): without an avoidance purpose, a debt is never parked. -/
theorem no_purpose (a b : Bool) : parked a b (.fact false) = false := by simp [parked, Answer.value]

end Canteen.ITA.ForeignExchange
