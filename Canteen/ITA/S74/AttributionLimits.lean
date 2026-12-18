import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Reaching and limiting attribution: back-to-back transfers, guarantees, trusts and exceptions (74.5(6) to (13))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-74.5-6-13.txt`):

**74.5(6)** Where an individual lends or transfers property to another person, and that property (or substituted
property) is lent or transferred by a third party to or for a specified person, or the transfer was made on condition
that a third party do so, the third party's loan or transfer is deemed the individual's for 74.1 to 74.4, and the third
party's consideration is deemed the individual's for 74.5(1). **74.5(7)** Where the individual guarantees (or otherwise
undertakes for) a third party's loan to a specified person, or its interest, the loan is deemed the individual's, and
interest the individual pays to the third party does not count as interest paid for 74.5(2). **74.5(8)** A specified
person is a designated person in respect of the individual, or a corporation (other than a small business corporation)
of which a designated person would be a specified shareholder (reading that definition without (a) and (d)). **74.5(9)** A
loan or transfer, by any means, to a trust in which another taxpayer is beneficially interested is deemed made to or
for the benefit of that taxpayer.

**74.5(11)** Sections 74.1 to 74.4 do not apply where one of the main reasons for the loan or transfer was to reduce the
tax on the income and gains from the property (attribution used in reverse). **74.5(12)** Sections 74.1 to 74.3 do not
apply to (a) a deductible spousal RRSP premium, (a.2) an RDSP contribution, (b) a deductible payment to a spouse, or to
a minor who does not deal at arm's length or is a niece or nephew, that the recipient includes in income (support), or
(c) property given to a spouse and held in the spouse's TFSA or FHSA, while the contribution created no excess amount.
**74.5(13)** Attribution under 74.1(1), (2), 74.3(1) and 75(2) does not apply to amounts in a specified individual's split
income (taxed instead under 120.4).

Who the parties are and why the property was transferred are given.
-/

namespace Canteen.ITA.AttributionLimits

open Canteen

/-- The ultimate recipient. -/
inductive Recipient where
  /-- A designated person in respect of the individual (spouse, minor child, niece or nephew, non-arm's-length minor). -/
  | designated
  /-- A corporation of which a designated person would be a specified shareholder. -/
  | corporation (smallBusiness : Bool)
  | other
  deriving Repr, DecidableEq, Inhabited

/-- 74.5(8): a specified person. -/
def Recipient.specified : Recipient → Bool
  | .designated => true
  | .corporation sb => !sb
  | .other => false

/-- How the property reached the recipient. -/
inductive Route where
  | direct
  /-- 74.5(6): a third party lends or transfers it on, back to back or on condition. -/
  | thirdParty
  /-- 74.5(7): a third party's loan guaranteed by the individual. -/
  | guarantee
  /-- 74.5(9): a transfer to a trust in which the recipient is beneficially interested. -/
  | trust
  deriving Repr, DecidableEq, Inhabited

/-- What the transfer was. -/
inductive Kind where
  | ordinary
  /-- 74.5(12)(a): a premium to a spousal RRSP, deductible by the individual. -/
  | spousalRrsp
  /-- (a.2): an RDSP contribution. -/
  | rdsp
  /-- (b): a deductible payment (such as support) included in the recipient's income. -/
  | deductiblePayment
  /-- (c): a gift to a spouse held in the spouse's TFSA or FHSA; `withinRoom` when it created no excess amount. -/
  | registeredAccount (withinRoom : Bool)
  deriving Repr, DecidableEq, Inhabited

structure Transfer where
  recipient : Recipient
  route : Route := .direct
  kind : Kind := .ordinary
  /-- 74.5(11): one of the main reasons was to reduce tax by attributing. -/
  reverseAttribution : Bool := false
  /-- 74.5(13): the amount is in the recipient's split income. -/
  splitIncome : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- Whether the transfer reaches the recipient for 74.1 to 74.4: directly, or deemed by (6), (7) or (9). A trust beneficiary
is reached under (9) whatever its relationship; 74.1 to 74.4 then decide who is caught. -/
def reached (t : Transfer) : Bool :=
  match t.route with
  | .direct | .trust => true
  | .thirdParty | .guarantee => t.recipient.specified

/-- 74.5(12): the kinds excepted from 74.1 to 74.3. -/
def Kind.excepted : Kind → Bool
  | .ordinary => false
  | .registeredAccount w => w
  | _ => true

/-- Whether attribution can apply (subject to the rest of 74.1 to 74.5). -/
def mayAttribute (t : Transfer) : Bool := reached t && !t.kind.excepted && !t.reverseAttribution && !t.splitIncome

/-- 74.5(7)(b): interest that counts as paid by the borrower, leaving out what the guarantor paid. -/
def interestPaid (paid byGuarantor : Cents) : Cents := paid - byGuarantor

def explain (t : Transfer) : Finding :=
  ⟨mayAttribute t,
    [⟨if reached t then "The loan or transfer reaches the recipient." else "Not a loan or transfer to a specified person.",
        "ITA 74.5(6) to (9)"⟩,
      ⟨if mayAttribute t then "No exception applies." else "Excepted or not reached.", "ITA 74.5(11) to (13)"⟩],
    ["who the recipient is", "the route", "the kind of transfer", "the purpose"]⟩

/-! ## Truths -/

/-- Lending through a bank on the individual's guarantee is lending by the individual, for a spouse. -/
theorem guarantee_to_spouse : mayAttribute { recipient := .designated, route := .guarantee } = true := rfl

/-- A small business corporation is not a specified person: back-to-back transfers to it are not reached. -/
theorem small_business_not_reached :
    reached { recipient := .corporation true, route := .thirdParty } = false := rfl

/-- A gift to a spouse for a TFSA within the spouse's room is not attributed; one over the room may be. -/
theorem tfsa_gift : mayAttribute { recipient := .designated, kind := .registeredAccount true } = false ∧
    mayAttribute { recipient := .designated, kind := .registeredAccount false } = true := ⟨rfl, rfl⟩

/-- Split income is never attributed: 120.4 taxes it in the recipient's hands. -/
theorem split_income (t : Transfer) (h : t.splitIncome = true) : mayAttribute t = false := by
  simp [mayAttribute, h]

/-- Attribution sought to lower tax does not apply. -/
theorem reverse (t : Transfer) (h : t.reverseAttribution = true) : mayAttribute t = false := by
  simp [mayAttribute, h]

/-- Interest the guarantor pays does not count. -/
theorem guarantor_interest (p : Cents) : interestPaid p p = 0 := Nat.sub_self p

/-- `explain` concludes whether attribution may apply. -/
theorem explain_sound (t : Transfer) : (explain t).conclusion = mayAttribute t := rfl

end Canteen.ITA.AttributionLimits
