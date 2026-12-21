import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Amateur athlete trusts (143.1)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-143.1.txt`):

**143.1(1)** An *amateur athlete* is a member of a registered Canadian amateur athletic association, eligible to compete
for Canada's national team in an international event sanctioned by an international federation, and not a professional
athlete. *Qualifying performance income* is endorsement income, prize money, or appearance or speaking fees received in
a year in which the individual was an amateur and never a professional athlete, in connection with participation in
those events. **(1.1), (1.2)** Where a national sport organization holds amounts for the athlete under federation rules,
or the athlete opens an account at a bank or similar issuer that accepts only qualifying performance income and its
income, needs an arm's length third party to sign every payment, and is neither an RRSP nor a TFSA, an amateur athlete
trust is deemed to exist: the property and income are the trust's, the trust pays no Part I tax, payments to the
athlete are distributions, and the organization or third party is the trustee. **(2)** The athlete includes
distributions in income. **(3)** If the athlete has not competed for Canada for eight years counted from the later of
the last competition and the trust's creation, the trust is deemed to distribute everything at the end of that year;
**(4)** likewise immediately before the athlete's death. The deemed distribution is the property's fair market value,
or 60% of it if the trust owes Part XII.2 tax for the year.

Membership, eligibility, the nature of the income, the account terms, competition years and values are given.
-/

namespace Canteen.ITA.AmateurAthleteTrust

open Canteen

structure Athlete where
  member : Bool
  nationalTeamEligible : Bool
  professional : Bool
  deriving Repr, DecidableEq

def amateur (a : Athlete) : Bool := a.member && a.nationalTeamEligible && !a.professional

inductive IncomeKind where
  | endorsement
  | prize
  | appearance
  | other
  deriving Repr, DecidableEq

/-- Qualifying performance income: received in a year as an amateur, never a professional, in connection with
    international events, and of the listed kinds. -/
def qualifying (amateurInYear professionalInYear connected : Bool) (k : IncomeKind) : Bool :=
  amateurInYear && !professionalInYear && connected && k != .other

structure Account where
  /-- (1.1)(a): held by a national sport organization under federation rules. -/
  heldBySportOrganization : Bool
  /-- (1.1)(b): an issuer's account accepting only qualifying performance income and its income. -/
  qualifyingIssuer : Bool
  onlyPerformanceIncome : Bool
  thirdPartySigns : Bool
  rrspOrTfsa : Bool
  deriving Repr, DecidableEq

/-- (1.1): whether a deemed amateur athlete trust exists. -/
def deemedTrust (a : Account) : Bool :=
  a.heldBySportOrganization || (a.qualifyingIssuer && a.onlyPerformanceIncome && a.thirdPartySigns && !a.rrspOrTfsa)

/-- (3): the year the eight-year period ends, counted from the later of the last competition and creation. -/
def wrapUpYear (lastCompeted : Option Nat) (created : Nat) : Nat := max (lastCompeted.getD created) created + 8

/-- (3), (4): the deemed distribution. -/
def deemedDistribution (fmv : Cents) (partXII2 : Bool) : Cents := if partXII2 then fmv * 60 / 100 else fmv

/-- The athlete's income from the trust for the year: distributions plus any deemed distribution. -/
def athleteIncome (distributed : Cents) (wrapUp : Bool) (fmv : Cents) (partXII2 : Bool) : Cents :=
  distributed + (if wrapUp then deemedDistribution fmv partXII2 else 0)

def explain (a : Account) (distributed : Cents) : Finding :=
  let c := formatCents
  ⟨deemedTrust a,
    [⟨if deemedTrust a then "An amateur athlete trust is deemed to exist; it pays no Part I tax."
        else "No amateur athlete trust: the income is the athlete's.", "ITA 143.1(1.1), (1.2)"⟩,
     ⟨s!"Distributions of {c distributed} are the athlete's income.", "ITA 143.1(2)"⟩],
    ["membership and eligibility", "the nature of the income", "the account terms"]⟩

/-! ## Truths -/

/-- A professional athlete is never an amateur. -/
theorem pro_not_amateur (a : Athlete) (h : a.professional = true) : amateur a = false := by
  simp [amateur, h]

/-- An RRSP or TFSA is never an amateur athlete trust unless held by a sport organization. -/
theorem rrsp_not_trust (a : Account) (h1 : a.heldBySportOrganization = false) (h2 : a.rrspOrTfsa = true) :
    deemedTrust a = false := by
  simp [deemedTrust, h1, h2]

/-- The deemed distribution never exceeds the property's value. -/
theorem deemed_le (v : Cents) (p : Bool) : deemedDistribution v p ≤ v := by
  unfold deemedDistribution
  split
  · have key : ∀ x : Nat, x * 60 / 100 ≤ x := by intro x; omega
    exact key _
  · exact Nat.le_refl _

/-- The wrap-up comes at least eight years after creation. -/
theorem eight_years (l : Option Nat) (c : Nat) : c + 8 ≤ wrapUpYear l c :=
  Nat.add_le_add_right (Nat.le_max_right _ _) _

/-- `explain` concludes a trust exists exactly when one is deemed. -/
theorem explain_sound (a : Account) (d : Cents) : (explain a d).conclusion = deemedTrust a := rfl

end Canteen.ITA.AmateurAthleteTrust
