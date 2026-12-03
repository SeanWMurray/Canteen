import Canteen.Core.Answer
import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 20(14), (14.1), (21) and 18(9.1): accrued interest on transfers of debt, and prepayment penalties

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-20-14-14.1-21-18-9.1.txt`):

**20(14)** When a debt obligation (not an income bond or debenture) is transferred and the transferee becomes entitled to
interest accrued before the transfer but payable after, (a) the transferor includes that interest (to the extent not
already included), and (b) the transferee deducts it, to the extent it includes it as interest. **(14.1)** A debt issued
with interest for a period before its issue, paid for by the buyer, is treated as transferred by the issuer, who neither
deducts nor includes that interest.

**20(21)** On disposing of a debt obligation at fair market value, the holder deducts the interest it included in income
in respect of it, less what it received for that interest (and did not repay) and what it deducted under 20(14)(b): so
accrued interest that will never be collected is not taxed.

**18(9.1)** A payment for a reduction in a debt's interest rate, or a penalty or bonus for repaying principal early (not
for extending, substituting or converting the debt, and not contingent on production, revenue, profit or the like), is
deemed interest, paid at that time, to the extent it relates to and does not exceed the value of the interest that would
have been payable for later years; it is deductible in the year paid if the borrowed money (or the property) is still
used for an income-earning purpose.

Interest accrues daily on a 365-day year, at an annual rate in basis points, rounded down to the cent. The value of the
foregone interest is given.
-/

namespace Canteen.ITA.DebtTransfers

/-! ## Accrued interest, 20(14), (14.1) -/

/-- Simple interest for a number of days. -/
def accrued (principal : Cents) (rateBp days : Nat) : Cents := principal * rateBp * days / 3650000

structure Transfer where
  /-- The interest accrued to the transfer and payable after it. -/
  accruedInterest : Cents
  /-- (a): what the transferor already included in respect of it. -/
  alreadyIncluded : Cents := 0
  /-- (b): what the transferee includes as interest for the year (the coupon it collects). -/
  transfereeIncluded : Cents
  /-- An income bond or income debenture. -/
  incomeBond : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 20(14)(a): the transferor's inclusion. -/
def Transfer.transferorInclusion (t : Transfer) : Cents := if t.incomeBond then 0 else t.accruedInterest - t.alreadyIncluded

/-- 20(14)(b): the transferee's deduction. -/
def Transfer.transfereeDeduction (t : Transfer) : Cents := if t.incomeBond then 0 else min t.accruedInterest t.transfereeIncluded

/-- 20(14.1): a debt issued with pre-issue interest: the buyer deducts it (as a transferee); the issuer has nothing. -/
def issueWithInterest (unearned buyerIncluded : Cents) : Transfer :=
  { accruedInterest := unearned, alreadyIncluded := unearned, transfereeIncluded := buyerIncluded }

/-! ## Disposition, 20(21) -/

/-- 20(21): interest included, less amounts received for it (not repaid) and 20(14)(b) deductions. -/
def dispositionDeduction (included received deducted : Cents) (atFairMarketValue : Bool := true) : Cents :=
  if atFairMarketValue then included - (received + deducted) else 0

/-! ## Prepayment penalties and rate buy-downs, 18(9.1) -/

inductive Purpose where
  /-- (c): for a reduction in the rate of interest. -/
  | rateReduction
  /-- (d): a penalty or bonus for repaying principal before maturity. -/
  | prepayment
  deriving Repr, DecidableEq, Inhabited

structure Payment where
  amount : Cents
  purpose : Purpose
  /-- The value at the time of the interest that, but for the reduction or repayment, would have been payable for later
  years. -/
  foregoneValue : Cents
  /-- (a): in respect of an extension, substitution or conversion of the debt. -/
  extension : Bool := false
  /-- (b): contingent on production, revenue, profit, a commodity price or dividends. -/
  contingent : Bool := false
  /-- (f)(ii): the borrowed money (or the property, or property substituted for it) is used in the year to earn income. -/
  stillUsed : Answer := .fact true
  deriving Repr, Inhabited

/-- (e): the part deemed interest. -/
def Payment.deemedInterest (p : Payment) : Cents :=
  if p.extension || p.contingent then 0 else min p.amount p.foregoneValue

/-- (f): the part deductible as interest in the year. -/
def Payment.deductible (p : Payment) : Cents :=
  match p.purpose with
  | .rateReduction => p.deemedInterest
  | .prepayment => if p.stillUsed.value then p.deemedInterest else 0

def explain (t : Transfer) : Finding :=
  let c := formatCents
  ⟨true, [⟨s!"Interest of {c t.accruedInterest} accrued at the transfer: the transferor includes {c t.transferorInclusion}, " ++
    s!"the transferee deducts {c t.transfereeDeduction}.", "ITA 20(14)"⟩], []⟩

/-! ## Truths -/

/-- 20(14): the transferee never deducts more than accrued at the transfer. -/
theorem transferee_le (t : Transfer) : t.transfereeDeduction ≤ t.accruedInterest := by
  unfold Transfer.transfereeDeduction; split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

/-- 20(14.1): the issuer includes nothing. -/
theorem issuer_nothing (u b : Cents) : (issueWithInterest u b).transferorInclusion = 0 := by
  simp [issueWithInterest, Transfer.transferorInclusion]

/-- 20(21): never more than the interest included. -/
theorem disposition_le (i r d : Cents) (f : Bool) : dispositionDeduction i r d f ≤ i := by
  unfold dispositionDeduction; split
  · exact Nat.sub_le _ _
  · exact Nat.zero_le _

/-- 18(9.1): never more interest than the payment, nor than the foregone interest's value. -/
theorem deemed_le (p : Payment) : p.deemedInterest ≤ p.amount ∧ p.deemedInterest ≤ p.foregoneValue := by
  unfold Payment.deemedInterest; split
  · exact ⟨Nat.zero_le _, Nat.zero_le _⟩
  · exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

/-- 18(9.1)(b): a payment based on revenue or profit is never interest. -/
theorem contingent_out (p : Payment) (h : p.contingent = true) : p.deductible = 0 := by
  cases hp : p.purpose <;> simp [Payment.deductible, Payment.deemedInterest, hp, h]

end Canteen.ITA.DebtTransfers
