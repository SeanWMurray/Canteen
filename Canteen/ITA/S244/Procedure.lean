import Canteen.Core.Date
import Canteen.Core.Finding
import Canteen.ITA.S152.Reassessment

/-!
# Procedure and evidence: prosecutions, limitation, notices sent and received, and partnerships: 244(1) to (6.1), (14)
# to (15), (20) to (22)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-244-1-6.1-14-15-20-22.txt`):

**244(1)** A CRA officer, an RCMP member or a person the Minister authorizes may lay an information, and its authority
is questioned only by the Minister. **(2)** One information may cover several offences. **(3)** It may be tried where
the accused resides, carries on business, is found or is in custody. **(4)** A summary conviction information may be laid
within 8 years after the day the matter arose. **(5), (6), (6.1)** An officer's affidavit proves sending by registered
mail, personal service or electronic sending, absent proof to the contrary. **(14)** A notice of assessment or
determination (or a 149.1(6.3), 152(3.1), 165(3) or 166.1(5) notice) mailed or sent electronically is presumed sent on
its date. **(14.1)** An individual's notice posted to their secure account (if authorized and not revoked) is sent and
received when the email alert is sent; **(14.2)** a notice referring to a business number is sent and received when
posted to the business account, unless the business asked, 30 days before, for mail. **(15)** An assessment is made on
the day its notice is sent. **(20)** A partnership's firm name means all its members, and a notice sent to the
partnership's latest address (or that of a member, a general partner for a limited partnership) is given to every
member. **(21), (22)** A print-out of an electronic filing proves the return.

Dates and the facts are given.
-/

namespace Canteen.ITA.Procedure

open Canteen

/-! ## Prosecutions, 244(1) to (4) -/

inductive Informant where
  | craOfficer | rcmp | authorized | other
  deriving Repr, DecidableEq, Inhabited

/-- 244(1): who may lay an information (an information under the Act is deemed laid by an authorized person). -/
def mayLay : Informant → Bool
  | .other => false
  | _ => true

/-- 244(3): a court with jurisdiction over where the accused resides, carries on business, is found or is in custody. -/
def jurisdiction (resides carriesOnBusiness found inCustody : Bool) : Bool :=
  resides || carriesOnBusiness || found || inCustody

/-- 244(4): the last day to lay a summary conviction information. -/
def limitationEnds (arose : Date) : Date := Reassessment.addYears arose 8

def timely (arose laid : Date) : Bool := !(limitationEnds arose).before laid

/-! ## Notices, 244(14) to (15) -/

inductive Channel where
  /-- Mailed or sent electronically (14). -/
  | mailOrElectronic (dated : Date)
  /-- (14.1): posted to an individual's secure account, with the date the alert email was sent and whether online
  notices are authorized and not revoked. -/
  | individualAccount (alertSent : Date) (authorized : Bool)
  /-- (14.2): posted to a business-number account, with the posting date and the date (if any) the business asked
  for mail. -/
  | businessAccount (posted : Date) (mailRequested : Option Date)
  deriving Repr, DecidableEq, Inhabited

/-- The presumed date sent (and, for (14.1), (14.2), received); none where the presumption does not apply. -/
def presumedSent : Channel → Option Date
  | .mailOrElectronic d => some d
  | .individualAccount d auth => if auth then some d else none
  | .businessAccount posted req => match req with
    | some r => if r.toDays + 30 ≤ posted.toDays then none else some posted
    | none => some posted

/-- 244(15): the assessment is made on the day its notice is sent. -/
def assessedOn (c : Channel) : Option Date := presumedSent c

/-! ## Partnerships, 244(20) -/

inductive Recipient where
  /-- The partnership, at its latest known address or place of business. -/
  | partnership
  /-- A member, whether a limited partner of a limited partnership. -/
  | member (limitedPartnerOfLp : Bool)
  | other
  deriving Repr, DecidableEq, Inhabited

/-- (20)(b): a document sent this way is given to every member. -/
def givenToAllMembers : Recipient → Bool
  | .partnership => true
  | .member limited => !limited
  | .other => false

theorem mail_presumed (d : Date) : presumedSent (.mailOrElectronic d) = some d := rfl

theorem limited_partner_not (b : Bool) (h : b = true) : givenToAllMembers (.member b) = false := by
  simp [givenToAllMembers, h]

def explain (c : Channel) : Finding :=
  match presumedSent c with
  | some d => ⟨true, [⟨s!"The notice is presumed sent on {d.toIso}.", "ITA 244(14) to (15)"⟩], []⟩
  | none => ⟨false, [⟨"No presumption of sending applies.", "ITA 244(14.1), (14.2)"⟩], []⟩

end Canteen.ITA.Procedure
