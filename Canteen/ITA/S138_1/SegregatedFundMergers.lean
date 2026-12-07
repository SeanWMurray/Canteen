import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding
import Canteen.ITA.S152.Reassessment

/-!
# Segregated fund mergers: 138.2

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-138.2.txt`):

**138.2(1), (6)** A *qualifying transfer* occurs when all of a related segregated fund trust's property becomes another's,
every beneficiary of the transferor ceases to be one for nothing but an interest in the transferee, the trustee is
resident in Canada, and it elects within six months after the transfer (or later as the Minister allows). **(2)** The
funds' years end at the transfer; their losses of earlier years cannot be deducted afterwards; each beneficiary's
interest rolls over at its cost amount; 138.1(6) charges move to the new interest; and 138.1(4), (5) do not apply.
**(3), (4)** Each property of the transferor (transferred) and of the transferee (deemed reacquired) is disposed of at the
lesser of its fair market value and the greater of its cost amount and the amount designated. **(5)** The 138.1(3)
flow-out of capital losses does not apply to net capital losses on the transfer.

Values, costs, designations and dates are given.
-/

namespace Canteen.ITA.SegregatedFundMergers

open Canteen

/-! ## The qualifying transfer, 138.2(1), (6) -/

structure Transfer where
  allPropertyMoved : Bool := true
  beneficiariesOnlyGetTransfereeInterests : Bool := true
  trusteeResident : Bool := true
  transferDay : Date
  electionFiled : Date
  /-- (6)(b): a later day specified by the Minister. -/
  ministerDay : Option Date := none
  deriving Repr, DecidableEq, Inhabited

/-- (6): the later of six months after the transfer and the Minister's day. -/
def Transfer.due (t : Transfer) : Date :=
  let six := Reassessment.addMonths t.transferDay 6
  match t.ministerDay with
  | some d => if six.before d then d else six
  | none => six

def Transfer.qualifying (t : Transfer) : Bool :=
  t.allPropertyMoved && t.beneficiariesOnlyGetTransfereeInterests && t.trusteeResident && !t.due.before t.electionFiled

/-! ## The properties, 138.2(3), (4) -/

/-- The proceeds and new cost of each fund property: the lesser of value and the greater of cost amount and the amount
designated. -/
def transferAmount (value costAmount designated : Cents) : Cents := min value (max costAmount designated)

/-- A property's gain (positive) and loss (negative part), as (gain, loss). -/
def result (value costAmount designated : Cents) : Cents × Cents :=
  let p := transferAmount value costAmount designated
  (p - costAmount, costAmount - p)

/-- (5): the capital losses flowing out to policyholders under 138.1(3): only up to the gains on the transfer. -/
def lossesFlowingOut (gains losses : Cents) : Cents := min losses gains

/-! ## The beneficiaries and the funds, 138.2(2) -/

/-- (2)(c): the beneficiary's proceeds and new cost: its cost amount. -/
def beneficiaryRollover (costAmount : Cents) : Cents × Cents := (costAmount, costAmount)

/-- (2)(b): pre-transfer losses deductible afterwards. -/
def lossesCarriedOver (qualifying : Bool) (losses : Cents) : Cents := if qualifying then 0 else losses

theorem transfer_le_value (v c d : Cents) : transferAmount v c d ≤ v := Nat.min_le_left _ _

theorem flow_le_gains (g l : Cents) : lossesFlowingOut g l ≤ g := Nat.min_le_right _ _

def explain (t : Transfer) : Finding :=
  ⟨t.qualifying,
    [⟨if t.qualifying then "The merger is a qualifying transfer: the beneficiaries roll over at cost amount."
        else "The merger is not a qualifying transfer.", "ITA 138.2(1), (2)"⟩], []⟩

end Canteen.ITA.SegregatedFundMergers
