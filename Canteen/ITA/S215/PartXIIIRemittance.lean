import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Part XIII withholding: who withholds and remits, exceptions and liability; the rental election's mechanics: 215,
# 216(1) (deadline), (2) to (8)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-215-216-2-8.txt`):

**215(1)** A payer of an amount subject to Part XIII tax (or that would be, ignoring 94(3)(a)(viii) and 216.1(1))
withholds the tax and remits it at once with a statement. **(1.1)** Not for an emigrating corporation's deemed
dividend to an arm's length non-resident corporation. **(1.2), (1.3)** Not for an individual's rent for a residence
(or within 36 months after the resident's death); the non-resident remits itself unless an agent must under (3).
**(2)** A paying agent (bearer coupons and the like) withholds and is treated as paying the full amount. **(3)** An
agent receiving an unwithheld amount for the non-resident withholds and remits. **(4), (5)** Regulations may exempt
non-residents carrying on business in Canada, or reduce withholding on pensions and similar amounts. **(6)** A person
failing to withhold is liable for the tax and may recover it from the non-resident.

**216(1)** The rental return is due within two years after the year (six months with an undertaking). **(2)** The Part
XIII tax withheld on the rent counts as paid on account of the 216 tax, and the excess is refunded. **(3)** Part I
applies to paying it. **(4)** With the non-resident's undertaking (NR6) to file within six months, an agent may remit
25% of the amount available out of the rent instead of 25% of the gross; if the non-resident does not file or pay, the
agent pays the shortfall to the full amount. **(4.1)** Likewise for a 94(3) deemed-resident trust. **(5), (6)** A
non-resident that deducted capital cost allowance on Canadian real or timber property under a 216 return must file a
Part I return for a later year in which it disposes of the property, but only if section 13 would include an amount,
and not for amounts already in taxable income earned in Canada. **(8)** Deductions denied to non-residents under Part I
stay denied.

Amounts, rates (in percent) and the facts are given.
-/

namespace Canteen.ITA.PartXIIIRemittance

open Canteen

/-! ## Who withholds, 215(1) to (3), (6) -/

inductive Exception where
  | none
  /-- (1.1): a 128.1(1)(c.1) deemed dividend to an arm's length non-resident corporation. -/
  | emigrationDividendArmsLength
  /-- (1.2): an individual's rent for a residence (or within 36 months after the resident's death). -/
  | residentialRentByIndividual
  /-- (4): regulations exempt a non-resident carrying on business in Canada. -/
  | regulatedBusiness
  deriving Repr, DecidableEq, Inhabited

inductive Remitter where
  | payer
  /-- (2): an agent paying for the debtor. -/
  | payingAgent
  /-- (3): an agent receiving for the non-resident, the payer not having withheld. -/
  | receivingAgent
  /-- (1.3): the non-resident itself. -/
  | nonResident
  /-- (4): annual return by the non-resident. -/
  | annualReturn
  deriving Repr, DecidableEq, Inhabited

/-- 215: who withholds or remits the tax. -/
def remitter (e : Exception) (throughPayingAgent receivingAgent : Bool) : Option Remitter :=
  match e with
  | .emigrationDividendArmsLength => none
  | .regulatedBusiness => some .annualReturn
  | .residentialRentByIndividual => some (if receivingAgent then .receivingAgent else .nonResident)
  | .none => some (if throughPayingAgent then .payingAgent else if receivingAgent then .receivingAgent else .payer)

/-- The tax withheld. -/
def tax (amount : Cents) (ratePct : Nat) : Cents := amount * ratePct / 100

/-- (6): the payer's liability for failing to withhold, recoverable from the non-resident. -/
def failureLiability (required withheld : Cents) : Cents := required - withheld

/-! ## The rental election, 216 -/

/-- 216(1): months after the year to file the rental return. -/
def electionDeadlineMonths (undertaking : Bool) : Nat := if undertaking then 6 else 24

/-- 216(2): the refund of Part XIII tax withheld over the 216 tax. -/
def refund (withheld liability : Cents) : Cents := withheld - liability

/-- 216(4), (4.1): what the agent remits in the year: 25% of the amount available (rent net of expenses paid). -/
def nr6Remittance (available : Cents) : Cents := available / 4

/-- 216(4)(b): the agent's shortfall payment if the non-resident does not file or pay: 25% of the gross rent less the
amounts remitted. -/
def nr6Shortfall (complied : Bool) (grossRent remitted : Cents) : Cents :=
  if complied then 0 else grossRent / 4 - remitted

/-- 216(5), (6): whether a later-year return is required on disposing of the property: CCA was deducted under a 216
return, and section 13 would include an amount. -/
def laterReturnRequired (ccaClaimedUnder216 : Bool) (recapture : Cents) : Bool := ccaClaimedUnder216 && decide (0 < recapture)

/-- 216(6)(b): the recapture to include under (5): less what is already in taxable income earned in Canada. -/
def laterInclusion (recapture alreadyIncluded : Cents) : Cents := recapture - alreadyIncluded

private theorem nat_top (r q : Nat) (h : r ≤ q) : r + (q - r) = q := by omega

theorem shortfall_tops_up (g r : Cents) (h : r ≤ g / 4) : r + nr6Shortfall false g r = g / 4 := by
  simp only [nr6Shortfall, Bool.false_eq_true, ite_false]; exact nat_top r (g / 4) h

theorem nr6_le_gross (avail g : Cents) (h : avail ≤ g) : nr6Remittance avail ≤ g / 4 := Nat.div_le_div_right h

def explain (e : Exception) (agentPays agentReceives : Bool) : Finding :=
  ⟨(remitter e agentPays agentReceives).isSome,
    [⟨match remitter e agentPays agentReceives with
        | some .payer => "The payer withholds and remits."
        | some .payingAgent => "The paying agent withholds and remits."
        | some .receivingAgent => "The receiving agent withholds and remits."
        | some .nonResident => "The non-resident remits the tax itself."
        | some .annualReturn => "The non-resident pays with an annual return."
        | none => "No withholding is required.", "ITA 215(1) to (4)"⟩], []⟩

end Canteen.ITA.PartXIIIRemittance
