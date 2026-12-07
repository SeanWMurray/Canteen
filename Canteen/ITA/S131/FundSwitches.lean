import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Answer
import Canteen.Core.Date

/-!
# Mutual fund corporations: refund interest, section 84, fund switches, start-ups and labour-sponsored corporations:
# 131(3) to (4.1), (8.01), (11)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-131-3-4.1-8.01-11.txt`):

**131(3)** The Minister may apply a capital gains refund to another liability. **(3.1)** Interest is paid on it at the
prescribed rate from the later of 120 days after the year-end and 30 days after a late return is filed, to the day it
is paid or applied. **(3.2)** If the refund is later reduced, the excess interest becomes payable when it was paid, with
interest, and may be assessed.

**(4)** Section 84 deems no dividend while the corporation is a mutual fund corporation. **(4.1)** A holder of a share of
a class recognized under securities legislation as (part of) an investment fund who exchanges it for a share of a
mutual fund corporation gets no 51, 85, 85.1, 86 or 87 rollover, unless (a) in an 86(1) or 87(1) reorganization, the
whole class is exchanged, the shares derive their value in the same proportions from the same property, and the series
is bona fide and not undertaken to qualify; (b) the shares are of the same class of the same corporation, derive their
value in the same proportions from the same property allocated to the class, and the class is a single investment fund;
or (c) they are shares of Capital régional et coopératif Desjardins deriving their value the same way and part of the
same investment fund.

**(8.01)** A corporation incorporated after 2014 and before March 22, 2016 that would have been a mutual fund corporation
on March 22, 2016 had it been able to elect public status, with a class recognized as an investment fund, and that
elects, is one from incorporation until the earlier of qualifying under (8) and December 31, 2017.

**(11)** Once a corporation is a prescribed labour-sponsored venture capital corporation: its 111(1)(b) deductions are
nil for non-eligible refundable dividend tax on hand, 129(4) "aggregate investment income" is read without (a), it may
elect into 84(1) despite (4), (5) no longer applies, and its capital dividend account is nil.

Dates, amounts and the facts are given.
-/

namespace Canteen.ITA.FundSwitches

open Canteen

/-! ## Refund interest, (3) to (3.2) -/

/-- (3.1): the day interest starts: the later of 120 days after the year-end and, for a late return, 30 days after it
was filed. -/
def interestStart (yearEnd filed due : Date) : Date :=
  let a := yearEnd.addDays 120
  if filed.toDays ≤ due.toDays then a
  else let b := filed.addDays 30
    if a.toDays ≤ b.toDays then b else a

/-- (3.1): the days of interest to the day the refund is paid or applied. -/
def interestDays (yearEnd filed due paid : Date) : Nat := paid.toDays - (interestStart yearEnd filed due).toDays

/-- (3.2)(a): the interest overpaid, payable as of when it was paid. -/
def overpaidInterest (paidInterest recomputedInterest : Cents) : Cents := paidInterest - recomputedInterest

/-- (3): the refund applied to another liability, and the remainder paid. -/
def applyRefund (refund otherLiability : Cents) : Cents × Cents := (min refund otherLiability, refund - otherLiability)

private theorem nat_min_sub (r l : Nat) : min r l + (r - l) = r := by omega

theorem applied_whole (r l : Cents) : (applyRefund r l).1 + (applyRefund r l).2 = r := nat_min_sub r l

/-! ## Section 84, (4), (11)(c) -/

/-- (4): section 84 deems a dividend: not while a mutual fund corporation, unless (11)(c) a labour-sponsored corporation
elected. -/
def section84Applies (mutualFund lsvccElected : Bool) : Bool := !mutualFund || lsvccElected

/-! ## Fund switches, (4.1) -/

structure Exchange where
  /-- The old share's class is recognized under securities legislation as (part of) an investment fund, and the new
  share is of a mutual fund corporation. -/
  fundClass : Bool := true
  toMutualFund : Bool := true
  /-- (a): in an 86(1) or 87(1) reorganization. -/
  reorganization : Bool := false
  wholeClassExchanged : Bool := false
  bonaFide : Answer := .fact true
  /-- (a)(ii), (b)(i), (c)(i): both derive their value in the same proportions from the same property. -/
  sameProperty : Bool := false
  /-- (b): the same class of the same corporation, a single investment fund. -/
  sameClass : Bool := false
  singleFund : Bool := false
  /-- (c): Capital régional et coopératif Desjardins shares of the same fund. -/
  desjardinsSameFund : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (4.1): sections 51, 85, 85.1, 86 and 87 remain available. -/
def Exchange.rolloverAvailable (e : Exchange) : Bool :=
  !(e.fundClass && e.toMutualFund)
    || (e.reorganization && e.wholeClassExchanged && e.sameProperty && e.bonaFide.value)
    || (e.sameClass && e.sameProperty && e.singleFund)
    || (e.desjardinsSameFund && e.sameProperty)

/-- Without a rollover, the switch is a disposition at value: the gain and loss. -/
def switch (e : Exchange) (acb value : Cents) : Cents × Cents :=
  if e.rolloverAvailable then (0, 0) else (value - acb, acb - value)

/-! ## Start-ups, (8.01) -/

/-- (8.01): deemed a mutual fund corporation on the given day. -/
def deemedMutualFund (incorporated qualifiedUnder8 : Option Date) (wouldHaveQualified fundClass elected : Bool)
    (on : Date) : Bool :=
  match incorporated with
  | none => false
  | some inc =>
    let window := decide ((⟨2015, 1, 1⟩ : Date).toDays ≤ inc.toDays) && decide (inc.toDays < (⟨2016, 3, 22⟩ : Date).toDays)
    let finish := match qualifiedUnder8 with
      | some q => if q.toDays ≤ (⟨2017, 12, 31⟩ : Date).toDays then q else ⟨2017, 12, 31⟩
      | none => ⟨2017, 12, 31⟩
    window && wouldHaveQualified && fundClass && elected && decide (inc.toDays ≤ on.toDays) && decide (on.toDays < finish.toDays)

/-! ## Labour-sponsored corporations, (11) -/

structure Lsvcc where
  /-- 111(1)(b) deductions after it became one. -/
  netCapitalLossDeductions : Cents
  capitalDividendAccount : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (11)(a), (e): the 111(1)(b) deductions counted for non-eligible refundable dividend tax on hand, and the capital
dividend account; (d) whether 131(5) still applies. -/
def lsvcc (prescribed : Bool) (l : Lsvcc) : Cents × Cents × Bool :=
  if prescribed then (0, 0, false) else (l.netCapitalLossDeductions, l.capitalDividendAccount, true)

def explain (e : Exchange) (acb value : Cents) : Finding :=
  ⟨!e.rolloverAvailable,
    [⟨if e.rolloverAvailable then "A rollover remains available for the switch."
      else s!"No rollover: gain {formatCents (switch e acb value).1}, loss {formatCents (switch e acb value).2}.",
      "ITA 131(4.1)"⟩], e.bonaFide.judgments⟩

end Canteen.ITA.FundSwitches
