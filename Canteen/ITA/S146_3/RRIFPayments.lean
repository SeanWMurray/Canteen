import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# RRIF payments: income, spousal attribution, and the fund on death (146.3(5) to (6.3))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-146.3-5-6.3.txt`):

**146.3(5)** Amounts received out of a RRIF are income, except what is income of another taxpayer under (6) and (6.2),
the fund's own taxable income under (3.1), amounts that would be tax-paid amounts of an RRSP, and amounts on which the
annuitant paid (and was not refunded) Part XI.01 tax.

**146.3(5.1)** Where an amount from a spousal RRIF is income of the annuitant, and the couple are not living apart because
of a breakdown, the contributing spouse includes the least of (a) the premiums the contributor paid to spousal RRSPs in
the year and the two preceding years, (b) the amount, and (c) the amounts from the fund included in the annuitant's
income in the year so far, over the year's minimum amount. **(5.4)** The annuitant deducts what is attributed, and those
premiums are not counted again. **(5.5)** None of this applies in the year the contributor dies, if either is
non-resident, to a commutation rolled into a non-commutable annuity under 60(l), or to the amount deemed received on
death.

**146.3(6)** On the death of the last annuitant, the annuitant is deemed to receive the fair market value of the fund.
**(6.1)** A designated benefit received by the legal representative is deemed received by the individual. **(6.2)** From
the deemed amount, the estate may deduct up to A × [1 − (B + C − D) / (B + C)]: A the designated benefits (and related
tax-paid amounts), B the fund's value when the last designated benefit is paid (or, if later, the end of the year after
death), C the amounts paid out after death, and D the lesser of the value at death and B + C. **(6.3)** Once everything
is paid out, the annuitant may also deduct A − B in the year of death: A the deemed amount, the post-death amounts
included under (5) and the tax-paid amounts, and B everything paid out after death.

The premiums, minimum amount, residence, designated benefits and values are given.
-/

namespace Canteen.ITA.RRIFPayments

open Canteen

/-- An amount out of a spousal RRIF, with what 146.3(5.1) needs. -/
structure Payment where
  amount : Cents
  /-- The minimum amount under the fund for the year. -/
  minimum : Cents
  /-- Amounts from the fund already included in the annuitant's income in the year. -/
  earlierInYear : Cents := 0
  /-- Premiums the contributor paid to spousal RRSPs in the year and the two preceding years, not already attributed. -/
  spousalPremiums : Cents := 0
  /-- Living apart because of the breakdown of the marriage or common-law partnership. -/
  separated : Bool := false
  /-- A (5.5) exception: the contributor died in the year, either is non-resident, a 60(l) commutation, or the death
  amount. -/
  excepted : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 146.3(5.1): the part included in the contributor's income. -/
def attributed (p : Payment) : Cents :=
  if p.separated || p.excepted then 0
  else min (min p.spousalPremiums p.amount) (p.earlierInYear + p.amount - p.minimum)

/-- 146.3(5) less the 146.3(5.4)(b) deduction: the annuitant's net inclusion. -/
def annuitant (p : Payment) : Cents := p.amount - attributed p

/-! ## On death -/

/-- The fund on the death of its last annuitant. -/
structure Death where
  /-- Fair market value at death: deemed received by the annuitant (146.3(6)). -/
  fmvAtDeath : Cents
  /-- A of 146.3(6.2): designated benefits and the related tax-paid amounts. -/
  designated : Cents := 0
  /-- B: the fund's value when the last designated benefit is paid (or the end of the year after death, if later). -/
  valueLater : Cents := 0
  /-- C: amounts paid out after death and before then. -/
  paidOut : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 146.3(6.2): A × [1 − (B + C − D) / (B + C)], that is A × D / (B + C). -/
def designatedDeduction (d : Death) : Cents :=
  d.designated * min d.fmvAtDeath (d.valueLater + d.paidOut) / (d.valueLater + d.paidOut)

/-- The amount left in the annuitant's final return under (6) and (6.2). -/
def deathInclusion (d : Death) : Cents := d.fmvAtDeath - designatedDeduction d

/-- 146.3(6.3): the deduction for a fall in value after death, once all is paid out: A − B. -/
def postDeathLoss (deemed includedAfter taxPaid paidAfter : Cents) : Cents := deemed + includedAfter + taxPaid - paidAfter

def explain (p : Payment) : Finding :=
  let c := formatCents
  ⟨attributed p = 0,
    [⟨s!"Of {c p.amount} withdrawn, {c (attributed p)} is the contributing spouse's income and {c (annuitant p)} the annuitant's.",
      "ITA 146.3(5), (5.1), (5.4), (5.5)"⟩],
    ["the spousal premiums", "the minimum amount", "residence and separation"]⟩

/-! ## Truths -/

/-- Attribution never exceeds the payment, so the two inclusions add up to it. -/
theorem attributed_le (p : Payment) : attributed p ≤ p.amount := by
  unfold attributed; split
  · exact Nat.zero_le _
  · exact Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_right _ _)

theorem split (p : Payment) : attributed p + annuitant p = p.amount := by
  unfold annuitant; exact Nat.add_sub_cancel' (attributed_le p)

/-- Withdrawing no more than the minimum attributes nothing. -/
theorem within_minimum (p : Payment) (h : p.earlierInYear + p.amount ≤ p.minimum) : attributed p = 0 := by
  unfold attributed; split
  · rfl
  · rw [Nat.sub_eq_zero_of_le h]; exact Nat.min_eq_right (Nat.zero_le _)

/-- Attribution never exceeds the spousal premiums of the three years. -/
theorem attributed_le_premiums (p : Payment) : attributed p ≤ p.spousalPremiums := by
  unfold attributed; split
  · exact Nat.zero_le _
  · exact Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_left _ _)

/-- Separated spouses: nothing is attributed. -/
theorem separated_none (p : Payment) (h : p.separated = true) : attributed p = 0 := by simp [attributed, h]

/-- The designated benefit deduction never exceeds the designated benefits. -/
theorem designated_le (d : Death) : designatedDeduction d ≤ d.designated :=
  Nat.div_le_of_le_mul (by rw [Nat.mul_comm]; exact Nat.mul_le_mul_right _ (Nat.min_le_right _ _))

/-- If the fund has not grown since death, the whole designated benefit comes off the final return. -/
theorem no_growth (d : Death) (hpos : 0 < d.valueLater + d.paidOut) (h : d.valueLater + d.paidOut ≤ d.fmvAtDeath) :
    designatedDeduction d = d.designated := by
  unfold designatedDeduction
  rw [Nat.min_eq_right h, Nat.mul_div_cancel _ hpos]

/-- Paying out exactly what was deemed received leaves no post-death loss. -/
theorem no_loss (deemed : Cents) : postDeathLoss deemed 0 0 deemed = 0 := by simp [postDeathLoss]

/-- `explain` concludes nothing is attributed exactly when nothing is. -/
theorem explain_sound (p : Payment) : (explain p).conclusion = decide (attributed p = 0) := rfl

end Canteen.ITA.RRIFPayments
