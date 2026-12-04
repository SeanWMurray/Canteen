import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# SR&ED expenditure limits across groups, transfers of qualified expenditures, and the anti-avoidance rules

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127-10.4-10.64-13-17-21-25.txt`):

**127(10.4), (10.63)** If associated CCPCs (or an eligible Canadian public corporations' consolidated group) do not file
an allocation agreement within 30 days of the Minister's notice, the Minister allocates the group's limit. **(10.61),
(10.62)** An eligible Canadian public corporation in a consolidated group has a nil expenditure limit unless the group
allocates the (10.6) limit by agreement. **(10.5), (10.64)(a), (b)** A corporation with two years ending in a calendar
year while associated (or grouped) keeps the first year's limit; a year under 51 weeks prorates the limit by days over
365. **(10.64)(c) to (e)** Revenue of short fiscal years is grossed up to 365 days, and fewer than three years are
averaged over those there are.

**(13)** A transferor and a non-arm's length transferee may agree to transfer the least of (a) the specified amount,
(b) the transferor's SR&ED qualified expenditure pool, and (c) the would-be contract payments for the non-arm's length
work paid within 180 days; the transferor deducts it (C) and the transferee adds it (B); if the specified amounts of
all agreements exceed the pool, each is nil. **(14)** Amounts identified with particular expenditures (not beyond them)
become the transferee's qualified expenditures of the same nature, and reduce the transferor's current expenditures.
**(15), (22)** An agreement not in prescribed form, not filed in time (by the filing-due date or within either party's
objection period), without the corporate resolutions, or since amended (unless (16) applied), is not filed. **(16)**
If the parties became non-arm's length principally to make the agreement, the transferee adds nothing. **(17)** The
years are reassessed as needed.

**(21)** Assistance or a contract payment received for SR&ED performed by a non-arm's length person, not applied by
(19), is government assistance to that person: the lesser of its qualified expenditures for that work and the amount
not already applied. **(24)** Payments by one person through arm's length parties to a non-arm's length person, one main
purpose of which is to make them qualified expenditures, are not. **(25)** Receipts an arm's length arrangement
principally keeps from being contract payments are contract payments.

Amounts, filing facts and purposes are given. Prorations round down to the cent.
-/

namespace Canteen.ITA.ResearchTransfers

open Canteen

/-! ## Expenditure limits -/

/-- (10.3), (10.4), (10.61) to (10.63): a member's limit: its agreed allocation if the agreed total fits the group
limit, else the Minister's allocation, else nil. -/
def memberLimit (agreed : Option Cents) (totalAgreed groupLimit : Cents) (minister : Option Cents) : Cents :=
  match agreed with
  | some a => if totalAgreed ≤ groupLimit then a else minister.getD 0
  | none => minister.getD 0

/-- (10.4), (10.63): the Minister's allocations must total the group limit. -/
def ministerValid (allocations : List Cents) (groupLimit : Cents) : Bool := allocations.sum == groupLimit

/-- 51 weeks, in days. -/
def shortYearDays : Nat := 357

/-- (10.5)(b), (10.64)(b): a short year's limit. -/
def prorated (limit : Cents) (days : Nat) : Cents := if days < shortYearDays then limit * days / 365 else limit

/-- (10.5)(a), (10.64)(a): a later year in the same calendar year takes the first year's limit. -/
def sameCalendarYear (firstYearLimit thisYearLimit : Cents) (laterYearWhileAssociated : Bool) : Cents :=
  if laterYearWhileAssociated then firstYearLimit else thisYearLimit

/-- (10.64)(c), (d): a short fiscal year's revenue grossed up to 365 days. -/
def annualized (revenue : Cents) (days : Nat) : Cents :=
  if days = 0 then 0 else if days < shortYearDays then revenue * 365 / days else revenue

/-- (10.6), (10.64)(e): average annual revenue over the (up to) three preceding fiscal years, oldest first. -/
def averageRevenue (years : List (Cents × Nat)) : Cents :=
  let last := years.drop (years.length - 3)
  if last.length = 0 then 0 else (last.map (fun y => annualized y.1 y.2)).sum / last.length

/-! ## Transfers, (13) to (17), (22) -/

/-- A (13) or (20) agreement. -/
structure Agreement where
  /-- (13)(a) -/
  specified : Cents
  /-- (13)(c): would-be contract payments for the non-arm's length work, paid with the expenditures within 180 days. -/
  contractPayments : Cents
  prescribedForm : Bool := true
  /-- (15)(b), (22)(b): by the filing-due date or within either party's objection period. -/
  timely : Bool := true
  /-- (15)(c), (22)(c): the certified resolutions. -/
  resolutions : Bool := true
  /-- (15)(d), (22)(d): an amending agreement has since been filed. -/
  amended : Bool := false
  /-- (16): non-arm's length principally to enable the agreement. -/
  arranged : Bool := false
  deriving Repr

/-- (15), (22): whether the agreement counts as filed. -/
def Agreement.filed (a : Agreement) : Bool := a.prescribedForm && a.timely && a.resolutions && !a.amended

/-- (13): the amount transferred out of the transferor's pool (C), given its pool without agreements and the total
specified across all its agreements for the year. -/
def Agreement.transferred (a : Agreement) (pool totalSpecified : Cents) : Cents :=
  if !a.filed || totalSpecified > pool then 0 else min (min a.specified pool) a.contractPayments

/-- (13)(e), (16): the amount the transferee adds (B). -/
def Agreement.received (a : Agreement) (pool totalSpecified : Cents) : Cents :=
  if a.arranged then 0 else a.transferred pool totalSpecified

/-- (14)(c): identifications for one expenditure must not exceed it. -/
def identificationsValid (expenditure : Cents) (identified : List Cents) : Bool := decide (identified.sum ≤ expenditure)

/-- (14)(e): the transferor's current expenditures after the identified current amounts. -/
def transferorCurrent (current identifiedCurrent : Cents) : Cents := current - identifiedCurrent

/-! ## (21), (24), (25) -/

/-- (21): the assistance deemed received by the non-arm's length performer. -/
def deemedAssistance (nalExpenditures amount alreadyApplied : Cents) (rule19Applies : Bool) : Cents :=
  if rule19Applies then 0 else min nalExpenditures (amount - alreadyApplied)

/-- (24): a payment routed between non-arm's length persons to make it a qualified expenditure is not one. -/
def qualifiedExpenditure (otherwise routedNal mainPurpose : Bool) : Bool := otherwise && !(routedNal && mainPurpose)

/-- (25): a receipt an arrangement keeps from being a contract payment is one. -/
def contractPayment (otherwise arrangedAway mainPurpose : Bool) : Bool := otherwise || (arrangedAway && mainPurpose)

/-! ## Results -/

theorem minister_fallback (t g : Cents) (m : Option Cents) : memberLimit none t g m = m.getD 0 := rfl

theorem prorated_le (l : Cents) (d : Nat) : prorated l d ≤ l := by
  unfold prorated
  split
  · rename_i h
    exact Nat.div_le_of_le_mul (by
      rw [Nat.mul_comm 365 l]
      exact Nat.mul_le_mul_left l (Nat.le_of_lt (Nat.lt_trans h (by decide))))
  · exact Nat.le_refl _

theorem transferred_le_pool (a : Agreement) (p t : Cents) : a.transferred p t ≤ p := by
  unfold Agreement.transferred
  split
  · exact Nat.zero_le _
  · exact Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_right _ _)

theorem transferred_le_payments (a : Agreement) (p t : Cents) : a.transferred p t ≤ a.contractPayments := by
  unfold Agreement.transferred
  split
  · exact Nat.zero_le _
  · exact Nat.min_le_right _ _

/-- Overcommitted agreements transfer nothing. -/
theorem overcommitted (a : Agreement) (p t : Cents) (h : t > p) : a.transferred p t = 0 := by
  simp [Agreement.transferred, h]

theorem unfiled_nothing (a : Agreement) (p t : Cents) (h : a.filed = false) : a.transferred p t = 0 := by
  simp [Agreement.transferred, h]

theorem arranged_nothing (a : Agreement) (p t : Cents) (h : a.arranged = true) : a.received p t = 0 := by
  simp [Agreement.received, h]

theorem received_le (a : Agreement) (p t : Cents) : a.received p t ≤ a.transferred p t := by
  unfold Agreement.received
  split
  · exact Nat.zero_le _
  · exact Nat.le_refl _

theorem assistance_le (e x y : Cents) (r : Bool) : deemedAssistance e x y r ≤ e := by
  unfold deemedAssistance
  split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

def explain (a : Agreement) (pool total : Cents) : Finding :=
  ⟨a.transferred pool total > 0,
    [⟨if a.filed then "The agreement is in prescribed form, on time, with resolutions, and not amended."
      else "The agreement is deemed not filed.", "ITA 127(15)"⟩,
     ⟨if total > pool then "The agreements specify more than the pool: each is nil."
      else s!"Least of the specified amount, the pool and the contract payments: {a.transferred pool total}.",
      "ITA 127(13)"⟩,
     ⟨if a.arranged then "Non-arm's length principally to make the agreement: the transferee adds nothing."
      else s!"The transferee adds {a.received pool total}.", "ITA 127(13)(e), (16)"⟩], []⟩

end Canteen.ITA.ResearchTransfers
