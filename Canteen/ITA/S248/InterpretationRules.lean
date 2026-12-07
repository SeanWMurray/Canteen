import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Interpretation rules: tax payable, interests in real property, series of shares, mailing and remittance dates,
# indirect interests, specified financial institutions, and farming and fishing: 248(2), (4), (4.1), (6), (7), (13),
# (14), (29)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-248-2-4-4.1-6-7-13-14-29.txt`):

**248(2)** Tax payable is the tax as assessed, subject to variation on objection or appeal. **(4), (4.1)** An interest
in real property (a real right in an immovable) includes a leasehold interest (a lease) but not a security interest
under a mortgage (hypothec) or agreement for sale. **(6)** For shares issued in series, "class" means a series of the
class. **(7)** Anything sent by first class mail is received on the day it is mailed, but a remittance of an amount
withheld, or a payment by a corporation, is made when the Receiver General receives it. **(13)** A person with an
interest in a trust or partnership, directly or indirectly, is a beneficiary or member for the income bond, income
debenture, term preferred share and taxable preferred share rules, 84(4.2), (4.3), 112(2.6) and 258. **(14)**
Corporations kept separate mainly to limit 112(2.1), (2.2) or 138(6) are related for the specified financial
institution definition. **(29)** Property used principally in a combination of farming and fishing is used principally
in a farming or fishing business for 40(1.1), 70, 73 and 110.6.

The facts are given.
-/

namespace Canteen.ITA.InterpretationRules

open Canteen

/-- (2): the tax payable: as assessed, or as varied on objection or appeal. -/
def taxPayable (assessed : Cents) (varied : Option Cents) : Cents := varied.getD assessed

inductive RealInterest where
  | ownership | leasehold | securityOnly
  deriving Repr, DecidableEq, Inhabited

/-- (4), (4.1). -/
def RealInterest.counts : RealInterest → Bool
  | .securityOnly => false
  | _ => true

/-- (6): the share class used by the Act: the series if issued in series. -/
def classOf (cls : Nat) (series : Option Nat) : Nat × Nat := (cls, series.getD 0)

inductive Sent where
  | mail
  /-- (7)(b): a remittance of an amount withheld, or a payment by a corporation. -/
  | remittance
  deriving Repr, DecidableEq, Inhabited

/-- (7): the day it is received (or made). -/
def receivedOn (s : Sent) (mailed received : Date) : Date :=
  match s with
  | .mail => mailed
  | .remittance => received

/-- (13): treated as a beneficiary or member for the listed rules if it has a direct or indirect interest. -/
def deemedMember (direct indirect : Bool) : Bool := direct || indirect

/-- (14): related for the SFI definition. -/
def deemedRelated (otherwise mainReasonToAvoid : Bool) : Bool := otherwise || mainReasonToAvoid

/-- (29): property used principally (more than half, in percent of use) in farming, in fishing, or in the two
combined, is used principally in a farming or fishing business. -/
def farmingOrFishing (farmingPct fishingPct : Nat) : Bool := decide (50 < farmingPct + fishingPct)

theorem unvaried (a : Cents) : taxPayable a none = a := rfl

theorem mortgage_not_interest : RealInterest.securityOnly.counts = false := rfl

theorem mail_when_mailed (m r : Date) : receivedOn .mail m r = m := rfl

def explain (s : Sent) (m r : Date) : Finding :=
  ⟨true, [⟨s!"Received (or made) on {(receivedOn s m r).toIso}.", "ITA 248(7)"⟩], []⟩

end Canteen.ITA.InterpretationRules
