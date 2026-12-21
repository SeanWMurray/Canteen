import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# RRSPs: security, non-arm's-length trades, estate designations and other rules (146(5.201), (5.21), (6.1), (7),
(8.01), (8.1), (8.5), (8.93), (9), (20), (21.1) to (21.3), (22))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-146-other-rules.txt`):

**146(5.201)** A premium paid before 2013 may by election be deemed paid in the year of the (5.2) transfer. **(5.21)**
If a registered pension plan or DPSP is amended or administered to cut the individual's membership, contributions or
accruals, and a main reason is to reduce the pension adjustment, the RRSP deduction is limited to what it would have
been without the change. **(6.1)** A prescribed premium not designated for 60(j), (j.1) or (l) is deductible. **(7)**
When a loan secured by the plan trust's property ends, the annuitant may deduct the amount included under (10), less the
trust's net loss from the security (other than interest and changes in value). **(8.01)** If a home buyers' or lifelong
learning withdrawal is later found not to be an excluded withdrawal, assessments may be made despite the normal period.
**(8.1)** An individual and the deceased annuitant's legal representative may jointly designate a payment to the estate
as a refund of premiums received by the individual, up to the amount the estate pays the individual as a beneficiary or
under a family property settlement, if it would have been a refund of premiums paid directly. **(8.5)** Spousal premiums
are attributed under (8.3) in the order paid, earliest first. **(8.93)** The (8.92) post-death deduction is denied,
unless the Minister waives it, if the trust held a non-qualified investment after the death or the last payment was
made after the end of the year following the year of death. **(9)** If the trust sells property for less than its fair
market value, or buys it for more, the difference is the annuitant's income. **(20)** Interest credited to a deposit
plan is not received by anyone merely because it is credited, if the annuitant was alive in that or the preceding
calendar year. **(21.1)** to **(21.3)** Contributions to a specified pension plan are RRSP premiums, the account is an
RRSP, and payments from it are RRSP payments for the spousal rules. **(22)** If the Minister directs, a premium paid
after the first 60 days of a year is deemed paid at the start of the year, and may be designated for the preceding year.

The plan's amounts, values, the main reason, waivers and directions are given.
-/

namespace Canteen.ITA.RrspOtherRules

open Canteen

/-- (5.201): the year a pre-2013 premium counts in. -/
def premiumYear (paidYear transferYear : Nat) (elected : Bool) : Nat :=
  if elected && decide (paidYear < 2013) then transferYear else paidYear

/-- (5.21): the RRSP deduction, capped at what it would have been without a change made mainly to cut the pension
adjustment. -/
def capByAvoidance (deduction withoutChange : Cents) (mainReason : Bool) : Cents :=
  if mainReason then min deduction withoutChange else deduction

/-- (6.1): the prescribed premium less the part designated for 60(j), (j.1) or (l). -/
def prescribedDeduction (premium designated : Cents) : Cents := premium - designated

/-- (7): the deduction when a loan secured by the trust's property ends. -/
def loanEndDeduction (includedUnder10 netLoss : Cents) : Cents := includedUnder10 - netLoss

/-- (8.01): an assessment can be made if within the normal period, or if the withdrawal was later found not to be
excluded. -/
def assessable (withinNormalPeriod foundNotExcluded : Bool) : Bool := withinNormalPeriod || foundNotExcluded

/-- (8.1): the designation. -/
structure Designation where
  designated : Cents
  /-- Paid by the estate to the individual as a beneficiary or under a family property settlement. -/
  estatePayment : Cents
  /-- Would have been a refund of premiums if paid directly to the individual. -/
  wouldBeRefund : Bool
  deriving Repr, DecidableEq

def Designation.valid (d : Designation) : Bool := d.wouldBeRefund && decide (d.designated ≤ d.estatePayment)

/-- The amount treated as the individual's refund of premiums (and removed from the estate). -/
def Designation.shifted (d : Designation) : Cents := if d.valid then d.designated else 0

/-- (8.5): attribute an included amount to spousal premiums in the order paid, earliest first. -/
def attributeInOrder : List Cents → Cents → List Cents
  | [], _ => []
  | p :: ps, r => min p r :: attributeInOrder ps (r - min p r)

/-- (8.93): whether the (8.92) post-death deduction is available. -/
def postDeathAllowed (nqiAfterDeath lateLastPayment waived : Bool) : Bool :=
  waived || !(nqiAfterDeath || lateLastPayment)

/-- (9): the annuitant's inclusion when the trust deals at other than fair market value. -/
def offMarketInclusion (fmv consideration : Cents) (trustSells : Bool) : Cents :=
  if trustSells then fmv - consideration else consideration - fmv

/-- (20): credited deposit interest is received by someone only if the plan is unregistered or the annuitant died
before the preceding calendar year. -/
def creditedReceived (registered aliveThisOrPrior : Bool) : Bool := !(registered && aliveThisOrPrior)

/-- (21.1): RRSP premiums for the deduction include specified pension plan contributions. -/
def premiums (rrsp specifiedPensionPlan : Cents) : Cents := rrsp + specifiedPensionPlan

/-- (22): whether a premium is moved to the start of the year. -/
def movedToYearStart (directed : Bool) (dayOfYear : Nat) : Bool := directed && decide (60 < dayOfYear)

def explain (d : Designation) : Finding :=
  ⟨d.valid,
    [⟨if d.wouldBeRefund then "The payment would have been a refund of premiums if paid directly."
        else "The payment would not have been a refund of premiums.", "ITA 146(8.1)(b)"⟩,
     ⟨s!"The estate paid the individual {formatCents d.estatePayment}; {formatCents d.designated} is designated.",
        "ITA 146(8.1)(a)"⟩],
    ["the payments and the designation"]⟩

/-! ## Truths -/

/-- (8.5): the attributed parts never exceed the included amount. -/
theorem attribute_sum_le (ps : List Cents) (r : Cents) : (attributeInOrder ps r).sum ≤ r := by
  induction ps generalizing r with
  | nil => simp [attributeInOrder]
  | cons p ps ih =>
    simp only [attributeInOrder, List.sum_cons]
    have h := ih (r - min p r)
    have key : ∀ a b c : Nat, c ≤ b - min a b → min a b + c ≤ b := by intro a b c h; omega
    exact key _ _ _ h

/-- (9): dealing at fair market value includes nothing. -/
theorem at_fmv (v : Cents) (s : Bool) : offMarketInclusion v v s = 0 := by
  cases s <;> simp [offMarketInclusion]

/-- (20): crediting interest to a registered deposit while the annuitant lives is not a receipt. -/
theorem alive_not_received : creditedReceived true true = false := rfl

/-- (5.21) only ever lowers the deduction. -/
theorem cap_le (d w : Cents) (m : Bool) : capByAvoidance d w m ≤ d := by
  cases m <;> simp [capByAvoidance, Nat.min_le_left]

/-- `explain` concludes valid exactly when the designation is. -/
theorem explain_sound (d : Designation) : (explain d).conclusion = d.valid := rfl

end Canteen.ITA.RrspOtherRules
