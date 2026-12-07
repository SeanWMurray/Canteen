import Canteen.ITA.S165.Objections

/-!
# The Minister's discretions: waiving forms, cancelling penalties and interest, late, amended and revoked elections,
# security, and assigning refunds: 220(2.1) to (4.2), (6), (7)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-220.txt`):

**220(2.1)** The Minister may waive a prescribed form or information (to be provided on request), **(2.2)** but not the
SR&ED form or investment tax credit information filed after its 37(11), 127(9) or clean economy credit deadline.
**(3)** The Minister may extend the time for a return. **(3.1)** Within ten calendar years after the end of a taxation
year (or fiscal period), the Minister may waive or cancel penalties and interest for it, reassessing as needed.
**(3.2)** Within the same ten years, on application, the Minister may extend the time for an election under a
prescribed provision, or allow it to be amended or revoked; **(3.21)** debt forgiveness designations, principal residence
designations and 132.11(6) designations count; **(3.3)** the election is deemed made on time (the old one, amended or
revoked, never made); **(3.4)** every year beginning before the application is reassessed as needed; **(3.5)** with a
penalty of the lesser of $8,000 and $100 for each complete month from the original due date to the application.
**(4)** The Minister may accept security; **(4.1)** must accept adequate security for an amount in controversy while it
is under objection or appeal, except what a large corporation may have collected under 225.1(7); **(4.2)** and must
surrender any excess over the amounts payable. **(6), (7)** A corporation may assign its refunds, without binding the
Crown.

Dates and amounts are given. (The emigration and trust distribution security of (4.5) to (4.71) is not encoded.)
-/

namespace Canteen.ITA.TaxpayerRelief

open Canteen Canteen.ITA.Objections

/-! ## Forms, 220(2.1), (2.2) -/

/-- (2.1), (2.2): the Minister may waive the form, unless it is an SR&ED or credit form filed after its deadline. -/
def mayWaiveForm (creditFormFiledLate : Bool) : Bool := !creditFormFiledLate

/-! ## Relief and late elections, 220(3.1) to (3.5) -/

/-- (3.1), (3.2): the last day: ten calendar years after the end of the taxation year. -/
def reliefDeadline (yearEnd : Date) : Date := ⟨yearEnd.year + 10, 12, 31⟩

/-- (3.1): the penalties and interest after a cancellation, if applied for in time. -/
def afterRelief (yearEnd applied : Date) (owing cancelled : Cents) : Cents :=
  if applied.toDays ≤ (reliefDeadline yearEnd).toDays then owing - cancelled else owing

/-- (3.2), (3.21): the Minister may extend, amend or revoke the election. -/
def lateElectionAvailable (prescribedProvision : Bool) (yearEnd applied : Date) : Bool :=
  prescribedProvision && decide (applied.toDays ≤ (reliefDeadline yearEnd).toDays)

/-- The complete months from one day to another. -/
def completeMonths (start finish : Date) : Nat :=
  let months := (finish.year * 12 + finish.month) - (start.year * 12 + start.month)
  if finish.day < start.day then months - 1 else months

/-- (3.5): the penalty for the extension, amendment or revocation. -/
def lateElectionPenalty (due applied : Date) : Cents := min 8000_00 (100_00 * completeMonths due applied)

/-- (3.4): the years reassessed: those beginning before the application. -/
def yearsReassessed (yearStarts : List Date) (applied : Date) : List Date :=
  yearStarts.filter (fun s => decide (s.toDays < applied.toDays))

/-! ## Security, 220(4.1), (4.2) -/

/-- (4.1): the security the Minister must accept for the amount in controversy (less what a large corporation may have
collected). -/
def securityRequired (large : Bool) (assessed inControversy : Cents) (notice day : Date) : Cents :=
  if large then inControversy - min inControversy (largeCollectible assessed inControversy notice day) else inControversy

/-- (4.2): the security surrendered on request: its excess over the amounts payable. -/
def surrendered (security payable : Cents) : Cents := security - payable

/-- (6), (7): a corporation's refund may be assigned, but the Crown need not pay the assignee. -/
def crownBound (assigned : Bool) : Bool := !assigned

theorem penalty_le (d a : Date) : lateElectionPenalty d a ≤ 8000_00 := Nat.min_le_left _ _

theorem relief_le (y a : Date) (o c : Cents) : afterRelief y a o c ≤ o := by
  unfold afterRelief; split
  · exact Nat.sub_le _ _
  · exact Nat.le_refl _

theorem security_le (l : Bool) (a c : Cents) (n d : Date) : securityRequired l a c n d ≤ c := by
  unfold securityRequired; split
  · exact Nat.sub_le _ _
  · exact Nat.le_refl _

def explain (due applied : Date) : Finding :=
  ⟨decide (0 < lateElectionPenalty due applied),
    [⟨s!"The late-filed election carries a penalty of {formatCents (lateElectionPenalty due applied)}.", "ITA 220(3.5)"⟩], []⟩

end Canteen.ITA.TaxpayerRelief
