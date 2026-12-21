import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# DPSPs: definitions, registration date, deductions, connected beneficiaries, appropriations and revocation (147(1),
(1.1), (5) to (7), (9), (9.1), (10.3) to (10.5), (13) to (18))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-147-dpsp-remnants.txt`):

**147(1)** A *profit sharing plan* is an arrangement under which payments computed by reference to the employer's (or a
non-arm's-length corporation's) business profits are made to a trustee for employees; a *deferred profit sharing plan*
is one registered by the Minister; a *forfeited amount* is one to which a beneficiary has ceased to have rights (other
than on death). **(1.1)** An employer participates by making payments. **(16)** Payments "out of profits" count as
computed by reference to profits; **(17)** an "other beneficiary" is anyone else entitled through the employee. **(5)**
A plan is registered from the date of application, or a later commencement date it specifies. **(6)** While registered
it is not an employees profit sharing plan, **(7)** and its trust pays no Part I tax. **(9)** If the (5.1) limits are
not met for a year, the employer deducts nothing paid in that year except as the Minister permits; a payment in the
first two months for the preceding year is a payment of that year. **(9.1)** Nothing is deductible for a beneficiary
described in (2)(k.2) (a person connected with the employer), **(10.3)** and amounts allocated to that beneficiary from
employer contributions after December 1, 1982 or forfeitures are that beneficiary's income. **(10.4)** On disposing of a
share received under a (10.1) election, or emigrating, its fair market value at acquisition less its (10.2)(c) cost is
income. **(10.5)** Deferring an annuity to the year the individual turns 71 is not a disposition. **(13)** Trust funds
appropriated to the employer or a non-arm's-length corporation (other than to pay for its shares) are its income unless
repaid within a year after its year end and not part of a series. **(14)** The Minister may revoke registration for
non-compliance, from the date of the failure or later. **(15)** A revoked plan cannot be registered again for a year,
its trust is taxable, the employer deducts nothing paid to it, and receipts and appropriations are income. **(18)** A
trust selling below or buying above fair market value pays the difference to the counterparty, and it is taxable under
section 201.

Dates are day numbers; the employer's limits, the beneficiary's connection, repayments and values are given.
-/

namespace Canteen.ITA.DpspRemnants

open Canteen

/-- (1), (16): whether an arrangement is a profit sharing plan. -/
def profitSharing (computedByProfits outOfProfits paidToTrusteeForEmployees : Bool) : Bool :=
  (computedByProfits || outOfProfits) && paidToTrusteeForEmployees

/-- (5): the date registration takes effect. -/
def registeredFrom (applicationDate : Nat) (specifiedLater : Option Nat) : Nat :=
  match specifiedLater with
  | some d => max applicationDate d
  | none => applicationDate

/-- (9): the calendar year a payment counts in. -/
def paymentYear (year month : Nat) (forPrecedingYear : Bool) : Nat :=
  if forPrecedingYear && decide (month ≤ 2) then year - 1 else year

/-- An employer's payment to the trustee. -/
structure Payment where
  amount : Cents
  /-- The (5.1) limits are met for the year. -/
  limitsMet : Bool
  /-- The amount the Minister permits in writing if the limits are not met. -/
  permitted : Cents := 0
  /-- For a beneficiary described in 147(2)(k.2). -/
  connectedBeneficiary : Bool := false
  /-- The plan's registration has been revoked. -/
  revoked : Bool := false
  deriving Repr, DecidableEq

/-- (9), (9.1), (15)(c): the employer's deduction (subject to the 147(8) rules). -/
def employerDeduction (p : Payment) : Cents :=
  if p.connectedBeneficiary || p.revoked then 0
  else if p.limitsMet then p.amount else min p.amount p.permitted

/-- (10.3): a connected beneficiary's inclusion. -/
def connectedInclusion (connected : Bool) (fromPost1982Contributions forfeitures : Cents) : Cents :=
  if connected then fromPost1982Contributions + forfeitures else 0

/-- (10.4): the inclusion on disposing of an elected share or emigrating. -/
def electedShareInclusion (fmvAtAcquisition cost : Cents) : Cents := fmvAtAcquisition - cost

/-- (13): an appropriation to the employer. -/
def appropriationIncluded (amount : Cents) (forOwnShares repaidWithinYear partOfSeries : Bool) : Cents :=
  if forOwnShares || (repaidWithinYear && !partOfSeries) then 0 else amount

/-- (15)(a): a revoked plan may be registered again only after a year. -/
def reRegistrable (monthsSinceRevocation : Nat) : Bool := decide (12 ≤ monthsSinceRevocation)

/-- (7), (15)(b): whether the trust is exempt. -/
def trustExempt (revoked : Bool) : Bool := !revoked

/-- (18): the amount treated as received by the counterparty. -/
def offMarketReceived (fmv consideration : Cents) (trustSells : Bool) : Cents :=
  if trustSells then fmv - consideration else consideration - fmv

def explain (p : Payment) : Finding :=
  ⟨decide (employerDeduction p = p.amount),
    [⟨if p.connectedBeneficiary then "The payment is for a beneficiary connected with the employer."
        else "The beneficiary is not connected with the employer.", "ITA 147(9.1)"⟩,
     ⟨if p.revoked then "The plan's registration has been revoked." else "The plan is registered.", "ITA 147(15)(c)"⟩,
     ⟨if p.limitsMet then "The (5.1) limits are met for the year."
        else s!"The (5.1) limits are not met; the Minister permits {formatCents p.permitted}.", "ITA 147(9)"⟩,
     ⟨s!"The employer deducts {formatCents (employerDeduction p)} of {formatCents p.amount}.", "ITA 147(8), (9)"⟩],
    ["the payment, the limits and the beneficiary"]⟩

/-! ## Truths -/

/-- Nothing is deductible for a connected beneficiary. -/
theorem connected_none (p : Payment) (h : p.connectedBeneficiary = true) : employerDeduction p = 0 := by
  simp [employerDeduction, h]

/-- The deduction never exceeds the payment. -/
theorem deduction_le (p : Payment) : employerDeduction p ≤ p.amount := by
  unfold employerDeduction
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.le_refl _
    · exact Nat.min_le_left _ _

/-- Registration never takes effect before the application. -/
theorem registered_after (a : Nat) (s : Option Nat) : a ≤ registeredFrom a s := by
  cases s with
  | none => exact Nat.le_refl _
  | some d => exact Nat.le_max_left _ _

/-- An appropriation repaid in time, outside a series, is not income. -/
theorem repaid_free (v : Cents) : appropriationIncluded v false true false = 0 := by
  simp [appropriationIncluded]

/-- `explain` concludes full deduction exactly when it is. -/
theorem explain_sound (p : Payment) : (explain p).conclusion = decide (employerDeduction p = p.amount) := rfl

end Canteen.ITA.DpspRemnants
