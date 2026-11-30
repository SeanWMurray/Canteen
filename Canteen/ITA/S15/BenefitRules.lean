import Canteen.ITA.S15.ShareholderBenefit

/-!
# Subsections 15(1.1) to (1.4), (7) and (9): stock dividends, forgiven debts, sales tax, relatives, and 80.4

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-15-1.1-1.4.txt`):

**15(1.1)** Where a corporation pays a stock dividend and one of the purposes may reasonably be considered to
have been to significantly alter the value of a specified shareholder's interest, its fair market value is
included in the recipient's income, except to the extent otherwise included under 82(1)(a), (a.1) or (c) to (e).

**15(1.2)** The benefit from settling or extinguishing a debt is the forgiven amount; **(1.21)** that is, the 80(1)
forgiven amount as if a commercial obligation, ignoring amounts otherwise included in income (other than by
6(1)(a)), paragraphs (f) and (h) of B, and 80(2)(b) and (q).

**15(1.3)** A cost or lease payment taken into account under section 15 includes the sales tax payable on it (or
that would be payable but for an exemption).

**15(1.4)** (a) A contemplated shareholder is one on whom a benefit is conferred in contemplation of becoming a
shareholder (or a member of a partnership that will); (b) members of a partnership that is a member of another are
members of it; (c) a benefit conferred on an individual who does not deal at arm's length with, or is affiliated
with, a shareholder (or such a partner, or contemplated shareholder) is conferred on the shareholder, except to the
extent included in anyone's income, unless the individual is (d) an excluded trust (one in which no such
individual is beneficially interested).

**15(7)** 15(1), (2) and (5) apply whether or not the corporation (or lender) was resident or carried on business in
Canada. **15(9)** An amount 80.4 deems a benefit on a loan or debt is a benefit conferred on a shareholder for 15(1),
unless 6(9) or 12(1)(w) applies to it.

The purpose in (1.1) is a judgment call or a fact. The forgiven amount is computed here as the principal less
what was paid to settle it (80(1) A less B (a) to (e)), the other terms of B being given as a total. Being at
arm's length, affiliation and excluded trusts are facts.
-/

namespace Canteen.ITA.BenefitRules

/-! ## 15(1.1): stock dividends -/

structure StockDividend where
  value : Cents
  /-- The amount otherwise included under 82(1) (for a stock dividend, usually the paid-up capital increase). -/
  includedUnder82 : Cents := 0
  /-- One of the purposes was to significantly alter the value of a specified shareholder's interest. -/
  purpose : Answer
  deriving Repr, DecidableEq, Inhabited

def StockDividend.inclusion (s : StockDividend) : Cents := if s.purpose.value then s.value - s.includedUnder82 else 0

/-! ## 15(1.2), (1.21): forgiven debts -/

structure Forgiveness where
  /-- 80(1) A: the principal (or the amount for which the obligation was issued). -/
  principal : Cents
  /-- 80(1) B: what was paid to settle it, and the other terms of B allowed by (1.21), together. -/
  paid : Cents := 0
  otherB : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 15(1.21): the forgiven amount. -/
def Forgiveness.forgiven (f : Forgiveness) : Cents := f.principal - (f.paid + f.otherB)

/-! ## 15(1.3): sales tax in a cost -/

def costWithTax (cost tax : Cents) : Cents := cost + tax

/-! ## 15(1.4)(c), (d): a benefit to a relative of a shareholder -/

structure Relative where
  /-- Does not deal at arm's length with, or is affiliated with, a shareholder (or partner, or contemplated shareholder). -/
  connected : Bool
  /-- (d): an excluded trust in respect of the corporation. -/
  excludedTrust : Bool := false
  /-- The part of the benefit included in computing anyone's income (the individual's own, under 6(1)(a), say). -/
  includedElsewhere : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (1.4)(c): treated as conferred on the shareholder. -/
def Relative.attributed (r : Relative) : Bool := r.connected && !r.excludedTrust

/-- The 15(1) facts for the shareholder, for a benefit conferred on the relative. -/
def Relative.forShareholder (r : Relative) (b : ShareholderBenefit.Facts) : ShareholderBenefit.Facts :=
  { b with shareholder := r.attributed, paid := b.paid + r.includedElsewhere }

/-! ## 15(9): the 80.4 benefit -/

/-- 15(9): the 15(1) facts for an 80.4 deemed interest benefit (from `ShareholderLoans.deemedInterest`), unless 6(9)
(employment) or 12(1)(w) (a partnership's or other's) applies. With 15(7), the corporation's residence does not matter. -/
def from80_4 (deemed : Cents) (employmentOr12w : Bool := false) : ShareholderBenefit.Facts :=
  { description := "the 80.4 deemed interest benefit", shareholder := !employmentOr12w, value := deemed }

/-! ## Truths -/

/-- (1.1): never more than the stock dividend's value. -/
theorem stock_le (s : StockDividend) : s.inclusion ≤ s.value := by
  unfold StockDividend.inclusion; split
  · exact Nat.sub_le _ _
  · exact Nat.zero_le _

/-- (1.1): without the purpose, nothing beyond 82(1). -/
theorem no_purpose (s : StockDividend) (h : s.purpose.value = false) : s.inclusion = 0 := by
  simp [StockDividend.inclusion, h]

/-- (1.21): settled in full, nothing is forgiven. -/
theorem paid_in_full (f : Forgiveness) (h : f.principal ≤ f.paid) : f.forgiven = 0 :=
  Nat.sub_eq_zero_of_le (Nat.le_trans h (Nat.le_add_right _ _))

/-- (1.4)(d): a benefit to an excluded trust is not attributed to the shareholder. -/
theorem excluded_trust (r : Relative) (h : r.excludedTrust = true) : r.attributed = false := by
  simp [Relative.attributed, h]

/-- (1.4)(c): an arm's length, unaffiliated individual's benefit is not the shareholder's. -/
theorem arms_length (r : Relative) (b : ShareholderBenefit.Facts) (h : r.connected = false) :
    ShareholderBenefit.inclusion (r.forShareholder b) = 0 := by
  simp [Relative.forShareholder, Relative.attributed, h, ShareholderBenefit.inclusion, ShareholderBenefit.applies]

/-- 15(9): the 80.4 benefit is included under 15(1), in full. -/
theorem benefit_80_4 (d : Cents) : ShareholderBenefit.inclusion (from80_4 d) = d := by
  simp [from80_4, ShareholderBenefit.inclusion, ShareholderBenefit.applies, ShareholderBenefit.excepted]

/-- 15(9): not where 6(9) or 12(1)(w) applies. -/
theorem employment_80_4 (d : Cents) : ShareholderBenefit.inclusion (from80_4 d true) = 0 := by
  simp [from80_4, ShareholderBenefit.inclusion, ShareholderBenefit.applies]

end Canteen.ITA.BenefitRules
