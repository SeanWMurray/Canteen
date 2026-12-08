import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Non-resident trusts deemed resident: contributors and beneficiaries, the deemed residence and its consequences,
# electing trusts, ceasing to be deemed resident, and the recovery limit: 94(1), (3), (5) to (8)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-94-1-3-5-8.txt`):

**94(1)** A *contributor* is a non-exempt person that has made a contribution; a *resident contributor* one resident
in Canada; a *connected contributor* one with a contribution not made at a *non-resident time* (while non-resident,
having been non-resident from 60 months before it until the earlier of 60 months after and the time in question). A
*resident beneficiary* is a resident, non-exempt, non-successor beneficiary when there is a connected contributor. The
*resident portion* is property contributed by resident contributors (or, with a resident beneficiary, connected
contributors), and its income; the rest is the *non-resident portion*.

**94(3)** A non-resident trust (not an exempt foreign trust) with a resident contributor or resident beneficiary at
the end of a year (a) is deemed resident for that year for computing and taxing its income and related purposes;
(c) if non-resident throughout the previous year, is deemed to dispose of its property (other than 128.1(1)(b)(i) to
(iv) property) at fair market value just before the year; (d) shares its tax liability jointly with each resident
contributor (other than an electing contributor) and resident beneficiary; (f) if it elects, its non-resident portion
is a separate, non-resident trust, the two transferring property as it moves between portions; (g) Part XIII tax
withheld counts against its tax.

**94(5)** It ceases to be resident at the first time in a year following a deemed-resident year that it has neither
resident contributor nor resident beneficiary; **(5.1)** or becomes an exempt foreign trust. **(6)** An exempt foreign
trust ceasing to be one with a resident contributor or beneficiary starts a new year.

**94(7)** A person's liability under (3)(d) is capped at their recovery limit if (a) they are liable only as a resident
beneficiary, or their (and non-arm's length persons') contributions are at most the greater of $10,000 and 10% of all
contributions; (b) they filed their 233.2 returns on time (unless at most $10,000); and (c) no transaction's purpose
was to limit the liability. **(8)** The *recovery limit* is the greater of (a) what they (and specified parties)
received from the trust (dispositions of interests, amounts payable, unpaid loans after August 27, 2010, benefits) and
(b) their contributions, less amounts already recovered and the extra tax they paid on the amounts received.

Residence, contributions and their timing, exemption, elections, purposes and amounts are given.
-/

namespace Canteen.ITA.NonResidentTrusts

open Canteen

/-! ## Contributors and beneficiaries, 94(1) -/

structure Contribution where
  amount : Cents
  /-- The contributor was non-resident when it was made. -/
  nonResidentThen : Bool := false
  /-- Resident at any time in the 60 months before it, or after it (to the earlier of 60 months and the time in
  question). -/
  residentWithin60Months : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Contribution.atNonResidentTime (c : Contribution) : Bool := c.nonResidentThen && !c.residentWithin60Months

structure Contributor where
  contributions : List Contribution
  resident : Bool
  exempt : Bool := false
  /-- An electing contributor ((16)). -/
  electing : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Contributor.isContributor (c : Contributor) : Bool := !c.exempt && !c.contributions.isEmpty
def Contributor.residentContributor (c : Contributor) : Bool := c.isContributor && c.resident
def Contributor.connected (c : Contributor) : Bool :=
  c.isContributor && c.contributions.any (fun x => !x.atNonResidentTime)
def Contributor.total (c : Contributor) : Cents := c.contributions.foldl (fun a x => a + x.amount) 0

structure Trust where
  /-- Non-resident, determined without 94(3). -/
  nonResident : Bool := true
  exemptForeign : Bool := false
  contributors : List Contributor
  /-- A resident beneficiary in person (not exempt, not a successor beneficiary). -/
  residentBeneficiaryPerson : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Trust.hasResidentContributor (t : Trust) : Bool := t.contributors.any Contributor.residentContributor
def Trust.hasResidentBeneficiary (t : Trust) : Bool :=
  t.residentBeneficiaryPerson && t.contributors.any Contributor.connected

/-- 94(3): deemed resident for the year. -/
def Trust.deemedResident (t : Trust) : Bool :=
  t.nonResident && !t.exemptForeign && (t.hasResidentContributor || t.hasResidentBeneficiary)

/-- 94(3)(d): the contributors who share the trust's liability (resident beneficiaries share it too). -/
def Trust.jointlyLiable (t : Trust) : List Contributor :=
  if t.deemedResident then t.contributors.filter (fun c => c.residentContributor && !c.electing) else []

/-! ## The year it becomes deemed resident, 94(3)(c) -/

structure Holding where
  value : Cents
  cost : Cents
  /-- 128.1(1)(b)(i) to (iv) property (Canadian real property, business property, and the like). -/
  excluded : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- The net gain from the deemed disposition, if the trust was non-resident throughout the previous year. -/
def entryGain (wasNonResidentLastYear : Bool) (hs : List Holding) : Int :=
  if wasNonResidentLastYear then
    (hs.filter (fun h => !h.excluded)).foldl (fun a h => a + ((h.value : Int) - h.cost)) 0
  else 0

/-! ## Electing trusts, 94(3)(f) -/

/-- The income taxed in the deemed-resident trust: all of it, or with the election only the resident portion's. -/
def residentIncome (residentPortionIncome nonResidentPortionIncome : Cents) (electing : Bool) : Cents :=
  if electing then residentPortionIncome else residentPortionIncome + nonResidentPortionIncome

/-! ## Ceasing to be deemed resident, 94(5), (5.1), (6) -/

/-- (5), (5.1): after a deemed-resident year, it ceases to be resident when it loses its resident contributors and
beneficiaries, or becomes an exempt foreign trust while it has some. -/
def ceasesToBeResident (priorYearDeemed : Bool) (t : Trust) : Bool :=
  priorYearDeemed && t.nonResident &&
    ((!t.exemptForeign && !t.hasResidentContributor && !t.hasResidentBeneficiary) ||
      (t.exemptForeign && (t.hasResidentContributor || t.hasResidentBeneficiary)))

/-- (6): a new taxation year begins when an exempt foreign trust stops being one with a resident contributor or
beneficiary. -/
def newYear (wasExempt : Bool) (t : Trust) : Bool :=
  wasExempt && !t.exemptForeign && (t.hasResidentContributor || t.hasResidentBeneficiary)

/-! ## The recovery limit, 94(7), (8) -/

structure Person where
  /-- Liable only because a resident beneficiary. -/
  onlyBeneficiary : Bool := false
  /-- Its and non-arm's length persons' contributions. -/
  groupContributions : Cents := 0
  ownContributions : Cents := 0
  /-- (8)(a): amounts received or receivable on its (or specified parties') interests, payable to them, unpaid loans and
  benefits. -/
  received : Cents := 0
  /-- (8)(c) to (e): amounts already recovered, and the extra tax it paid on the amounts received. -/
  recovered : Cents := 0
  extraTax : Cents := 0
  filedOnTime : Bool := true
  avoidancePurpose : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (8). -/
def Person.recoveryLimit (p : Person) : Cents := max p.received p.ownContributions - (p.recovered + p.extraTax)

/-- (7): whether the cap applies. -/
def Person.capped (p : Person) (allContributions : Cents) : Bool :=
  let small := decide (p.groupContributions ≤ max 10000_00 (allContributions / 10))
  (p.onlyBeneficiary || small) && (p.filedOnTime || decide (p.groupContributions ≤ 10000_00)) && !p.avoidancePurpose

/-- What can be recovered from the person for the trust's tax `trustTax`. -/
def Person.recoverable (p : Person) (allContributions trustTax : Cents) : Cents :=
  if p.capped allContributions then min trustTax p.recoveryLimit else trustTax

theorem exempt_not_deemed (t : Trust) (h : t.exemptForeign = true) : t.deemedResident = false := by
  simp [Trust.deemedResident, h]

theorem resident_not_deemed (t : Trust) (h : t.nonResident = false) : t.deemedResident = false := by
  simp [Trust.deemedResident, h]

theorem recoverable_le (p : Person) (a t : Cents) : p.recoverable a t ≤ t := by
  unfold Person.recoverable; split
  · exact Nat.min_le_left _ _
  · exact Nat.le_refl _

theorem electing_le (r n : Cents) : residentIncome r n true ≤ residentIncome r n false := Nat.le_add_right _ _

def explain (t : Trust) : Finding :=
  ⟨t.deemedResident,
    [⟨if t.deemedResident then "Deemed resident in Canada for the year." else "Not deemed resident.",
      "ITA 94(1), (3)"⟩], []⟩

end Canteen.ITA.NonResidentTrusts
