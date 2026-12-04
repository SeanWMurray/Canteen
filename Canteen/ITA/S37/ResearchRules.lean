import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# SR&ED, the rest of section 37: related businesses, availability for use, the economic zone, foreign salary, foreign
SR&ED, filing, and work for non-arm's length persons

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-37-1.1-13.txt`):

**37(1.1)** A corporation's SR&ED related to the business of a related corporation (not only by a 251(5)(b) right)
that is actively engaged in it is related to the corporation's own business. **(1.2)** A capital expenditure is not made
before the property is available for use. **(1.3)** Expenditures in a Canadian business for SR&ED in Canada's exclusive
economic zone (or the airspace above, or the seabed and subsoil below) are made in Canada. **(1.4), (1.5)** Salary of
Canadian-resident employees for SR&ED abroad, directly undertaken, related to the business and solely supporting its
Canadian SR&ED, counts as in Canada up to 10% of its Canadian SR&ED salary. **(2)** Current expenditures on SR&ED abroad
(directly or on the taxpayer's behalf, related to the business, beyond (1.4)) and payments to approved institutions for
it, with the right to exploit the results, are deductible in computing business income (outside the pool).

**(3)** The Minister may obtain scientific advice. **(4)** Buying rights in or arising out of SR&ED is not deductible
here. **(5)** An amount deductible here is not a charitable gift. **(6)** Capital SR&ED claims are capital cost allowance
on a separate class (for recapture). **(7)** "Approved" by the Minister. **(10)** A proxy election is filed with the
first prescribed form. **(11), (11.1), (12)** A claimed expenditure needs a prescribed form within 12 months after the
filing-due date, with the prescribed and claim-preparer information; without it, the expenditure is not SR&ED.
**(13)** Work a taxpayer performs for a non-arm's length person that would be SR&ED if that person did it is SR&ED.

Amounts and facts are given. Percentages round down to the cent.
-/

namespace Canteen.ITA.ResearchRules

open Canteen

/-- (1.1): SR&ED related to the taxpayer's business, directly or through a related, actively engaged corporation. -/
def relatedToBusiness (ownBusiness relatedCorporation onlyByRight activelyEngaged : Bool) : Bool :=
  ownBusiness || (relatedCorporation && !onlyByRight && activelyEngaged)

/-- (1.2): the day a capital expenditure is made: not before the property is available for use. -/
def madeOn (spentDay availableDay : Nat) : Nat := max spentDay availableDay

/-- (1.3): where SR&ED is carried on. -/
inductive Place where
  | canada
  /-- Canada's exclusive economic zone, its airspace, seabed or subsoil. -/
  | economicZone
  | abroad
  deriving Repr, DecidableEq, Inhabited

def inCanada (p : Place) (canadianBusiness : Bool) : Bool :=
  match p with
  | .canada => true
  | .economicZone => canadianBusiness
  | .abroad => false

/-- (1.5)(a): foreign SR&ED salary meeting the conditions. -/
structure ForeignSalary where
  salary : Cents
  residentEmployee : Bool
  directlyUndertaken : Bool
  relatedToBusiness : Bool
  solelySupportingCanadian : Bool
  deriving Repr

def ForeignSalary.qualifies (f : ForeignSalary) : Bool :=
  f.residentEmployee && f.directlyUndertaken && f.relatedToBusiness && f.solelySupportingCanadian

/-- (1.4), (1.5): the foreign salary deemed made in Canada: the lesser of the qualifying salary and 10% of the Canadian
SR&ED salary. -/
def deemedCanadian (fs : List ForeignSalary) (canadianSalary : Cents) : Cents :=
  min ((fs.filter (·.qualifies)).map (·.salary)).sum (canadianSalary / 10)

/-- (2): current foreign SR&ED deductible against business income: what is left after (1.4), plus payments to approved
institutions with the right to exploit the results. -/
def foreignDeduction (foreignCurrent deemedCanadianPart institutionPayments : Cents) (approved exploitRights : Bool) :
    Cents :=
  (foreignCurrent - deemedCanadianPart) + (if approved && exploitRights then institutionPayments else 0)

/-- (4): buying rights in or arising out of SR&ED is not deductible. -/
def deductible (amount : Cents) (forRights : Bool) : Cents := if forRights then 0 else amount

/-- (5): the charitable deduction or credit is not available for an amount deductible here. -/
def giftClaim (gift : Cents) (deductibleHere : Bool) : Cents := if deductibleHere then 0 else gift

/-- (11), (11.1), (12): the form is filed within 12 months of the filing-due date (days) and has the information. -/
def formTimely (filedDay filingDueDay : Nat) : Bool := decide (filedDay ≤ filingDueDay + 365)

def claimable (amount : Cents) (filedDay filingDueDay : Nat) (prescribedInfo preparerInfo : Bool) : Cents :=
  if formTimely filedDay filingDueDay && prescribedInfo && preparerInfo then amount else 0

/-- (13): work for a non-arm's length person is SR&ED if it would be in that person's hands. -/
def isResearch (itself nonArmsLengthFor wouldBeForThem : Bool) : Bool := itself || (nonArmsLengthFor && wouldBeForThem)

/-! ## Results -/

theorem deemed_le_tenth (fs : List ForeignSalary) (c : Cents) : deemedCanadian fs c ≤ c / 10 := Nat.min_le_right _ _

theorem not_before_available (s a : Nat) : a ≤ madeOn s a := Nat.le_max_right _ _

theorem late_form_nil (x : Cents) (f d : Nat) (p q : Bool) (h : f > d + 365) : claimable x f d p q = 0 := by
  simp [claimable, formTimely]
  intro h'
  omega

theorem rights_nil (x : Cents) : deductible x true = 0 := rfl

theorem zone_needs_business : inCanada .economicZone false = false := rfl

def explain (fs : List ForeignSalary) (canadian : Cents) : Finding :=
  ⟨deemedCanadian fs canadian > 0,
    [⟨s!"Qualifying foreign SR&ED salary: {((fs.filter (·.qualifies)).map (·.salary)).sum}.", "ITA 37(1.5)(a)"⟩,
     ⟨s!"10% of Canadian SR&ED salary: {canadian / 10}.", "ITA 37(1.5)(b)"⟩,
     ⟨s!"Deemed made in Canada: {deemedCanadian fs canadian}.", "ITA 37(1.4)"⟩], []⟩

end Canteen.ITA.ResearchRules
