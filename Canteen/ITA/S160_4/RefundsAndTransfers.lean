import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Transfers by a corporation denied the 61.3 deduction, and excess refunds: 160.4, 160.1(1), (3), (4)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-160.1-1-3-4-160.4.txt`):

**160.4(1)** If a corporation transfers property to a non-arm's length person and, because of the transfer (alone or
with other transactions), 61.3(3) denies it the 61.3 deduction for insolvent corporations, the transferee is jointly
liable for the lesser of the corporation's tax for the year and the amount by which the property's value exceeds the
consideration. **(2)** A transferee from a person so liable, not at arm's length and where one reason for the transfer
is to prevent enforcement, is jointly liable for the lesser of the transferor's liability then and the shortfall in
consideration. **(3)** The Minister may assess at any time. **(4)** The transferee's payment discharges its own
liability; the corporation's payment discharges it only to the extent the corporation's remaining liability falls below
the joint amount.

**160.1(1)** An amount refunded in excess of the entitlement is payable from the day it was refunded, with interest
(except on an excess from the GST/HST credit, Canada child benefit, workers' benefit, climate action incentive or small
business carbon rebate). **(3)** The Minister may assess it at any time. **(4)** An amount applied to another liability
in excess of the entitlement is treated as refunded on the day it was applied.

Values, liabilities and the facts are given.
-/

namespace Canteen.ITA.RefundsAndTransfers

open Canteen

/-! ## Transfers, 160.4 -/

structure Transfer where
  value : Cents
  consideration : Cents
  nonArmsLength : Bool := true
  deriving Repr, DecidableEq, Inhabited

def Transfer.shortfall (t : Transfer) : Cents := t.value - t.consideration

/-- (1): the first transferee's joint liability, where 61.3(3) denied the deduction because of the transfer. -/
def firstLiability (t : Transfer) (denied61_3 : Bool) (corporationTax : Cents) : Cents :=
  if t.nonArmsLength && denied61_3 then min corporationTax t.shortfall else 0

/-- (2): a later transferee's joint liability, where one reason was to prevent enforcement. -/
def onwardLiability (t : Transfer) (toPreventEnforcement : Bool) (transferorLiability : Cents) : Cents :=
  if t.nonArmsLength && toPreventEnforcement then min transferorLiability t.shortfall else 0

/-- (4): what remains of the transferee's joint liability after its own payments and the corporation's remaining
liability. -/
def remainingJoint (joint ownPaid corporationRemaining : Cents) : Cents := min (joint - ownPaid) corporationRemaining

/-! ## Excess refunds, 160.1(1), (3), (4) -/

inductive Source where
  /-- 122.5, 122.61, 122.72, 122.8 or 127.421: no interest. -/
  | benefitOrRebate
  | other
  deriving Repr, DecidableEq, Inhabited

structure Excess where
  amount : Cents
  source : Source := .other
  /-- The day refunded, or (4) applied to another liability. -/
  refunded : Date
  deriving Repr, DecidableEq, Inhabited

/-- (1)(a): payable from the day refunded. -/
def Excess.payableFrom (e : Excess) : Date := e.refunded

/-- (1)(b), (3): whether interest runs. -/
def Excess.bearsInterest (e : Excess) : Bool := e.source == .other

/-- Days of interest to a payment. -/
def Excess.interestDays (e : Excess) (paid : Date) : Nat := if e.bearsInterest then paid.toDays - e.refunded.toDays else 0

theorem first_le_tax (t : Transfer) (d : Bool) (c : Cents) : firstLiability t d c ≤ c := by
  unfold firstLiability; split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

theorem first_le_shortfall (t : Transfer) (d : Bool) (c : Cents) : firstLiability t d c ≤ t.shortfall := by
  unfold firstLiability; split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

theorem remaining_le (j o r : Cents) : remainingJoint j o r ≤ j :=
  Nat.le_trans (Nat.min_le_left _ _) (Nat.sub_le _ _)

theorem rebate_no_interest (a : Cents) (d p : Date) : ({ amount := a, source := .benefitOrRebate, refunded := d } :
    Excess).interestDays p = 0 := rfl

def explain (t : Transfer) (denied : Bool) (tax : Cents) : Finding :=
  ⟨decide (0 < firstLiability t denied tax),
    [⟨s!"The transferee is jointly liable for {formatCents (firstLiability t denied tax)}.", "ITA 160.4(1)"⟩], []⟩

end Canteen.ITA.RefundsAndTransfers
