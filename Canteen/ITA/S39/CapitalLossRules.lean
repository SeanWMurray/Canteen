import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 39, the rest: bonds bought back, partnerships' Canadian securities, the business investment loss reduction,
# recovered debts, guarantees and repaid assistance: 39(3), (4.1), (9), (11) to (13)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-39-3-4.1-9-11-13.txt`):

**39(3)** A taxpayer buying its own bond or debenture back in the open market has (a) a capital gain of the excess of
the issue price over the purchase price, and (b) a capital loss of the excess of the purchase price over the greater of
the principal and the issue price, to the extent not otherwise on income account (ignoring 80(12), (13)). **(4.1)** A
partner applies the 39(4), (5) Canadian securities election as if it owned the partnership's securities and disposed of
them at the end of the fiscal period.

**39(9)** An individual's business investment loss on a property is reduced by the lesser of (a) the loss and (b) the
capital gains deductions claimed in earlier years, grossed up (twice for years ending before 1988 or beginning after
October 17, 2000; 3/2 for 1988 and 1989 and for years beginning after February 27, 2000 and ending before October 18,
2000; 4/3 for 1990 to February 27, 2000; the reciprocal of the inclusion rate for a year including February 28 or
October 18, 2000), less the earlier reductions (on earlier years' and this year's other properties).

**39(11)** A recovered debt deducted under 20(4.2) gives a taxable capital gain of half the recovery over the 12(1)(i.1)
amount. **(12)** For 39(1)(c), the part of a guarantee payment to an arm's length creditor that the corporation owes the
taxpayer is a debt owed by a small business corporation, if the corporation was one when the debt was incurred and at
some time in the 12 months before the guarantee first became payable. **(13)** Assistance (53(2)(k)(i)) or 53(2)(s)(ii)
amounts repaid after a non-depreciable capital property's disposition are a capital loss of the year (a disposition for
110.6).

Amounts, eras and the facts are given; amounts are rounded down. 39(7), (8) (unused share-purchase and 1980s SR&ED tax
credits) are obsolete, and 39(10) is the trust version of (9).
-/

namespace Canteen.ITA.CapitalLossRules

open Canteen

/-! ## Bonds bought back, 39(3) -/

/-- (3)(a), (b): the capital gain and capital loss on buying back the taxpayer's own obligation, before the income-account
part. -/
def buyBack (issuePrice principal purchasePrice incomeAccount : Cents) : Cents × Cents :=
  ((issuePrice - purchasePrice) - incomeAccount, (purchasePrice - max principal issuePrice) - incomeAccount)

/-! ## Partnerships' Canadian securities, 39(4.1) -/

/-- (4.1): a partner's election covers the partnership's Canadian securities, disposed of at the fiscal period's end. -/
def partnershipCovered (partnerElected canadianSecurity : Bool) : Bool := partnerElected && canadianSecurity

/-! ## The business investment loss reduction, 39(9) -/

inductive Era where
  /-- Years ending before 1988 or beginning after October 17, 2000: twice. -/
  | twice
  /-- 1988 and 1989, or beginning after February 27, 2000 and ending before October 18, 2000: 3/2. -/
  | threeHalves
  /-- 1990 to February 27, 2000: 4/3. -/
  | fourThirds
  /-- A year including February 28 or October 18, 2000: the reciprocal of its inclusion rate (numerator, denominator). -/
  | transitional (num den : Nat)
  deriving Repr, DecidableEq, Inhabited

def Era.grossUp (e : Era) (amount : Cents) : Cents := match e with
  | .twice => 2 * amount
  | .threeHalves => amount * 3 / 2
  | .fourThirds => amount * 4 / 3
  | .transitional n d => if n = 0 then 0 else amount * d / n

/-- (9)(b): the grossed-up earlier deductions less the earlier reductions. -/
def available (deductions : List (Era × Cents)) (earlierReductions : Cents) : Cents :=
  (deductions.map fun (e, a) => e.grossUp a).sum - earlierReductions

/-- (9): the reduction of the business investment loss on the property. -/
def reduction (loss : Cents) (deductions : List (Era × Cents)) (earlierReductions : Cents) : Cents :=
  min loss (available deductions earlierReductions)

/-- The business investment loss left (the reduction is an ordinary capital loss). -/
def bilAfter (loss : Cents) (deductions : List (Era × Cents)) (earlierReductions : Cents) : Cents :=
  loss - reduction loss deductions earlierReductions

/-! ## Recovered debts, guarantees and repaid assistance, 39(11) to (13) -/

/-- (11): the taxable capital gain on a recovery of a 20(4.2) bad debt. -/
def recoveredGain (recovered includedUnder12_1_i1 : Cents) : Cents := recovered / 2 - includedUnder12_1_i1

/-- (12): the guarantee payment's part owed to the taxpayer is a small business corporation debt. -/
def guaranteeDebtSbc (armsLengthCreditor sbcWhenIncurred sbcWithin12Months : Bool) : Bool :=
  armsLengthCreditor && sbcWhenIncurred && sbcWithin12Months

/-- (13): the capital loss for repayments after the disposition of non-depreciable capital property. -/
def repaymentLoss (repayments : List Cents) (afterDisposition nonDepreciable : Bool) : Cents :=
  if afterDisposition && nonDepreciable then repayments.sum else 0

/-! ## Results -/

theorem reduction_le (l : Cents) (d : List (Era × Cents)) (r : Cents) : reduction l d r ≤ l := Nat.min_le_left _ _

theorem no_deductions (l r : Cents) : bilAfter l [] r = l := by
  simp [bilAfter, reduction, available]

theorem not_sbc (a w : Bool) : guaranteeDebtSbc a false w = false := by simp [guaranteeDebtSbc]

def explain (loss : Cents) (deductions : List (Era × Cents)) (earlierReductions : Cents) : Finding :=
  ⟨decide (0 < reduction loss deductions earlierReductions),
    [⟨s!"Business investment loss reduced by {formatCents (reduction loss deductions earlierReductions)} to {formatCents (bilAfter loss deductions earlierReductions)}.",
      "ITA 39(9)"⟩], []⟩

end Canteen.ITA.CapitalLossRules
