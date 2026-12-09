import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S91.ForeignAccrualPropertyIncome

/-!
# Subsections 93(1), (2) and (2.01): disposing of foreign affiliate shares

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-93-1-2-2.01.txt`):

**93(1)** A corporation resident in Canada may elect, under prescribed rules (Reg. 5902), for a share of a foreign
affiliate disposed of by it (or by another of its foreign affiliates): (a) an amount it designates, up to the gain, is
deemed a dividend received on the share immediately before, and not proceeds; (b) a 40(3) gain is reduced likewise. The
dividend is then deductible under 113(1) by the surplus it is paid from, so the gain, to the extent of exempt surplus
(and taxable surplus covered by underlying foreign tax), escapes tax.

**93(2), (2.01)** A loss on a foreign affiliate share (by the corporation, or by an affiliate on a share that is not
excluded property) is reduced to the greater of (a) A − (B − C): the loss, less the exempt dividends received on the
share (or one it was substituted for) by the corporation, related corporations and their affiliates, net of earlier
reductions for them; and (b) the lesser of the part due to currency fluctuations and the vendor's offsetting hedge
gains within 30 days.

The gain, the elected amount, the dividend's surplus parts (Reg. 5900, 5902; `ElectedDividend` computes them) and the
exempt dividends are given.
-/

namespace Canteen.ITA.AffiliateShareDisposition

open ForeignAccrualPropertyIncome (Dividend)

/-- 93(1): an election on a disposition. -/
structure Election where
  /-- The proceeds and adjusted cost base without 93(1). -/
  proceeds : Cents
  adjustedCostBase : Cents
  /-- The amount designated, and the surplus it is paid from (with the underlying taxes), as Reg. 5902 prescribes. -/
  designated : Cents
  surplus : Dividend
  deriving Repr, DecidableEq, Inhabited

/-- The gain without 93(1). -/
def Election.gainBefore (e : Election) : Cents := e.proceeds - e.adjustedCostBase

/-- 93(1)(a): the elected amount, up to the gain. -/
def Election.elected (e : Election) : Cents := min e.designated e.gainBefore

/-- (a)(ii): the proceeds, less the elected amount. -/
def Election.proceedsAfter (e : Election) : Cents := e.proceeds - e.elected

/-- The gain after the election. -/
def Election.gainAfter (e : Election) : Cents := e.proceedsAfter - e.adjustedCostBase

/-- 113(1): the deduction for the deemed dividend. -/
def Election.deduction (e : Election) : Cents := min e.surplus.deduction e.elected

/-- What remains taxable: the deemed dividend not deducted, and the gain left. -/
def Election.taxableDividend (e : Election) : Cents := e.elected - e.deduction

/-- 93(2.01): the loss as reduced. -/
def lossAfter (loss exemptDividends earlierReductions currencyPart hedgeGains : Cents) : Cents :=
  max (loss - (exemptDividends - earlierReductions)) (min currencyPart hedgeGains)

def explain (e : Election) : Finding :=
  let c := formatCents
  ⟨e.elected > 0, [
    ⟨s!"Of a gain of {c e.gainBefore}, {c e.elected} is elected as a dividend; the gain left is {c e.gainAfter}.", "ITA 93(1)"⟩,
    ⟨s!"The dividend's 113(1) deduction is {c e.deduction}; {c e.taxableDividend} of it is taxable.", "ITA 113(1)"⟩], []⟩

/-! ## Truths -/

private theorem split_nat (p a d : Nat) : min d (p - a) + (p - min d (p - a) - a) = p - a := by omega
private theorem left_zero (g x : Nat) (h : g + x = g) : x = 0 := by omega

/-- 93(1): the elected amount and the gain left add up to the gain. -/
theorem split (e : Election) : e.elected + e.gainAfter = e.gainBefore :=
  split_nat e.proceeds e.adjustedCostBase e.designated

/-- 93(1), 113(1)(a): electing the whole gain out of exempt surplus leaves nothing taxable. -/
theorem exempt_surplus (e : Election) (hd : e.designated = e.gainBefore) (hs : e.surplus = { exempt := e.gainBefore }) :
    e.gainAfter = 0 ∧ e.taxableDividend = 0 := by
  have he : e.elected = e.gainBefore := by simp [Election.elected, hd]
  have hg := split e
  rw [he] at hg
  refine ⟨left_zero _ _ hg, ?_⟩
  simp [Election.taxableDividend, Election.deduction, he, hs, Dividend.deduction, Dividend.paraA1, Dividend.paraB, Dividend.paraC]

/-- 93(2.01): the loss is never increased. -/
theorem loss_le (l x r cp hg : Cents) (h : min cp hg ≤ l) : lossAfter l x r cp hg ≤ l :=
  Nat.max_le.mpr ⟨Nat.sub_le _ _, h⟩

end Canteen.ITA.AffiliateShareDisposition
