import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Collection measures: certificates and memorials, seizure and sale, jeopardy orders and departing taxpayers: 223, 225,
# 225.2, 226

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-223-225-225.2-226.txt`):

**223(1) to (4)** An unpaid amount under the Act, the EI Act, the CPP or an agreeing province's tax may be certified and
registered in the Federal Court as a judgment, with interest and the reasonable costs of registration and collection.
**(5) to (8)** A memorial filed in a provincial registry charges the debtor's property like a provincial judgment,
**(6)** subordinate to charges for which every step to perfect was taken before it; **(9) to (11)** no sale under it
without the Minister's written consent; **(11.1)** registered under BIA 87(1), it is a secured claim; **(12)** totals and
interest may be stated generally.

**225** After 30 days' registered-mail notice of an unpaid amount, the Minister may certify the failure and seize goods;
they are kept 10 days at the owner's cost, then sold at public auction (advertised beforehand unless perishable), any
surplus after the debt and costs going to the owner; goods exempt from execution in the province are exempt.

**225.2** Despite the 225.1 collection stay, a judge satisfied on reasonable grounds that delay would jeopardize
collection must authorize immediate collection (even before the notice of assessment, the amount then being payable),
on affidavits that may be on belief. The authorization (with any unsent notice) is served personally (or as directed)
within 72 hours unless the judge orders otherwise; the taxpayer may within 30 days of service (or longer if allowed) on 6
clear days' notice seek review, in camera if justified, decided summarily, without appeal.

**226** If the Minister suspects a taxpayer has left or is about to leave Canada, all taxes, interest and penalties may
be demanded at once, and unpaid, the goods seized under 225.

Amounts, dates and the facts are given.
-/

namespace Canteen.ITA.CollectionMeasures

open Canteen

/-! ## Certificates and memorials, 223 -/

inductive Source where
  | incomeTax | employmentInsurance | pensionPlan | agreeingProvince | other
  deriving Repr, DecidableEq, Inhabited

def Source.certifiable : Source → Bool
  | .other => false
  | _ => true

/-- (3), (4): the judgment amount: the certified amount, interest to payment and the costs. -/
def judgmentAmount (certified interest costs : Cents) : Cents := certified + interest + costs

/-- (6): the memorial's charge ranks behind interests perfected (every step taken) before it was filed. -/
def ranksBehind (memorialFiled interestPerfected : Date) : Bool := interestPerfected.before memorialFiled

/-- Proceeds of a property under charges in priority order (perfected-before interests first, then the memorial, then
later interests): the memorial's share. -/
def memorialRecovery (proceeds priorCharges memorialAmount : Cents) : Cents :=
  min (proceeds - priorCharges) memorialAmount

/-- (9): no sale without the Minister's written consent. -/
def saleAllowed (ministerConsent : Bool) : Bool := ministerConsent

/-! ## Seizure and sale, 225 -/

/-- (1): seizure may be directed after the 30 days' notice expires unpaid. -/
def seizureAllowed (notice day : Date) (paid : Bool) : Bool := !paid && (notice.addDays 30).before day

/-- (2): the auction may proceed after the 10 days' holding without payment. -/
def auctionAllowed (seized day : Date) (paid : Bool) : Bool := !paid && (seized.addDays 10).before day

/-- (4): the surplus returned to the owner: proceeds less the amount owing and the costs. -/
def surplus (proceeds owing costs : Cents) : Cents := proceeds - owing - costs

/-- (5): goods exempt from execution in the province are not seized. -/
def seizable (exemptFromExecution : Bool) : Bool := !exemptFromExecution

/-! ## Jeopardy orders, 225.2 -/

/-- (2): the judge must authorize on reasonable grounds of jeopardy. -/
def authorized (reasonableGroundsOfJeopardy : Bool) : Bool := reasonableGroundsOfJeopardy

/-- (5): served within 72 hours (hours after the grant), unless the judge set another time. -/
def servedInTime (hoursAfterGrant : Nat) (judgeSetOtherTime : Bool) : Bool :=
  judgeSetOtherTime || decide (hoursAfterGrant ≤ 72)

/-- (8), (9): the review application within 30 days of service (or as extended), on 6 clear days' notice before the
hearing. -/
def reviewTimely (served applied hearing : Date) (extended : Bool) : Bool :=
  (extended || !(served.addDays 30).before applied) && decide (applied.toDays + 7 ≤ hearing.toDays)

inductive Outcome where
  | confirmed | setAside | varied
  deriving Repr, DecidableEq, Inhabited

/-- (11), (13): the judge's order is final. -/
def appealable (_o : Outcome) : Bool := false

/-! ## Departing taxpayers, 226 -/

/-- (1): on suspicion of departure, everything (due or not yet due) is payable at once. -/
def demandable (suspectsDeparture : Bool) (due notYetDue : Cents) : Cents :=
  if suspectsDeparture then due + notYetDue else due

theorem surplus_le (p o c : Cents) : surplus p o c ≤ p := Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

theorem recovery_le (p r m : Cents) : memorialRecovery p r m ≤ m := Nat.min_le_right _ _

theorem no_appeal (o : Outcome) : appealable o = false := rfl

def explain (proceeds owing costs : Cents) : Finding :=
  ⟨decide (0 < surplus proceeds owing costs),
    [⟨s!"The owner receives the {formatCents (surplus proceeds owing costs)} surplus from the sale.", "ITA 225(4)"⟩], []⟩

end Canteen.ITA.CollectionMeasures
