import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Country-by-country reporting: multinational groups, who files in Canada, surrogate parents and the due date: 233.8

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-233.8.txt`):

**233.8(1)** A *business entity* is a person (other than an individual who is not a trust) or partnership, or a business
carried on through a permanent establishment with separate financial statements. An *MNE group* is two or more business
entities that are (or would be, if listed) required to prepare consolidated financial statements, in two or more
jurisdictions (by residence or a permanent establishment), other than an *excluded MNE group*, one with consolidated
revenue under €750 million in the preceding fiscal year. *Constituent entities* are those consolidated (or that would be
if listed) and those excluded only for size or materiality. The *ultimate parent entity* is the constituent entity
required to consolidate that no other constituent entity holds such an interest in. A *qualifying competent authority
agreement* requires automatic exchange of reports with Canada; a *systemic failure* is a jurisdiction with one that has
suspended exchange or persistently failed to provide reports. A *surrogate parent entity* is a constituent entity
appointed in the ultimate parent's place. **(2)** A partnership parent resides where it is resident for tax, otherwise
where organized.

**(3)** A country-by-country report for a reporting fiscal year is filed by (a) the ultimate parent entity, if resident
in Canada; or (b) a Canadian-resident constituent entity, if the parent's jurisdiction does not require a report, has no
qualifying agreement with Canada by the due date, or is in systemic failure and the Minister has so notified it. **(4)**
If several are described in (b), one may be designated to file for all. **(5)** None need file if a surrogate parent
files in a jurisdiction that requires reports, has a qualifying agreement with Canada, is not in systemic failure and was
notified. **(6)** The report is due on the later of 12 months after the year's end and, if a systemic failure was
notified, 30 days after the notice.

Revenue is in whole euros; the facts about each jurisdiction are given.
-/

namespace Canteen.ITA.CountryByCountry

open Canteen

/-! ## The group, 233.8(1), (2) -/

structure Group where
  /-- Required (or would be, if listed) to prepare consolidated financial statements. -/
  consolidates : Bool := true
  /-- The jurisdictions of residence of the business entities, and of their permanent establishments abroad. -/
  jurisdictions : List String
  /-- Consolidated group revenue for the preceding fiscal year, in euros. -/
  priorRevenueEuros : Nat
  deriving Repr, DecidableEq, Inhabited

/-- "excluded MNE group". -/
def Group.excluded (g : Group) : Bool := decide (g.priorRevenueEuros < 750000000)

/-- More than one jurisdiction. -/
def multiJurisdiction : List String → Bool
  | [] => false
  | j :: js => js.any (· != j)

/-- "MNE group". -/
def Group.mne (g : Group) : Bool := g.consolidates && multiJurisdiction g.jurisdictions && !g.excluded

/-- (2): a partnership parent's residence: where it is resident for tax, otherwise where organized. -/
def partnershipResidence (taxResidence : Option String) (organized : String) : String := taxResidence.getD organized

/-! ## Who files, 233.8(3) to (5) -/

structure Jurisdiction where
  requiresReports : Bool := true
  /-- A qualifying competent authority agreement with Canada in effect by the due date. -/
  agreement : Bool := true
  systemicFailure : Bool := false
  deriving Repr, DecidableEq, Inhabited

structure Surrogate where
  jurisdiction : Jurisdiction
  filedOnTime : Bool := true
  notifiedJurisdiction : Bool := true
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  group : Group
  parentInCanada : Bool
  parent : Jurisdiction := {}
  /-- The Minister has notified the Canadian constituent entities of the parent jurisdiction's systemic failure. -/
  notified : Bool := false
  /-- Canadian-resident constituent entities other than the parent. -/
  canadianEntities : Nat := 0
  /-- (4): one of them designated to file for all. -/
  designated : Bool := false
  surrogate : Option Surrogate := none
  deriving Repr, DecidableEq, Inhabited

/-- (3)(b)(ii): a reason for local filing. -/
def Facts.localTrigger (f : Facts) : Bool :=
  !f.parent.requiresReports || !f.parent.agreement || (f.parent.systemicFailure && f.notified)

/-- (5): the surrogate parent's filing relieves the Canadian entities. -/
def Surrogate.relieves (s : Surrogate) : Bool :=
  s.filedOnTime && s.jurisdiction.requiresReports && s.jurisdiction.agreement && !s.jurisdiction.systemicFailure &&
    s.notifiedJurisdiction

inductive Filer where
  | none
  | parent
  /-- (3)(b): each Canadian constituent entity, or (4) the one designated. -/
  | eachLocal (n : Nat)
  | designatedLocal
  deriving Repr, DecidableEq, Inhabited

/-- Who files the country-by-country report with the Minister. -/
def Facts.filer (f : Facts) : Filer :=
  if !f.group.mne then .none
  else if f.parentInCanada then .parent
  else if f.canadianEntities = 0 || !f.localTrigger || (f.surrogate.map (·.relieves)).getD false then .none
  else if f.designated then .designatedLocal
  else .eachLocal f.canadianEntities

/-! ## The due date, 233.8(6) -/

/-- 12 months after the fiscal year's end (February 29 becoming February 28). -/
def twelveMonthsAfter (d : Date) : Date :=
  if d.month = 2 && d.day = 29 then ⟨d.year + 1, 2, 28⟩ else ⟨d.year + 1, d.month, d.day⟩

/-- (6): the later of 12 months after the year's end and 30 days after a systemic-failure notice. -/
def dueDate (yearEnd : Date) (notice : Option Date) : Date :=
  match notice with
  | some n => if (twelveMonthsAfter yearEnd).toDays < (n.addDays 30).toDays then n.addDays 30 else twelveMonthsAfter yearEnd
  | none => twelveMonthsAfter yearEnd

theorem excluded_not_mne (g : Group) (h : g.excluded = true) : g.mne = false := by
  simp [Group.mne, h]

theorem domestic_not_mne (g : Group) (j : String) (h : g.jurisdictions = [j]) : g.mne = false := by
  simp [Group.mne, h, multiJurisdiction]

theorem parent_files (f : Facts) (h : f.group.mne = true) (p : f.parentInCanada = true) : f.filer = .parent := by
  simp [Facts.filer, h, p]

theorem due_no_notice (d : Date) : dueDate d none = twelveMonthsAfter d := rfl

def explain (f : Facts) : Finding :=
  ⟨f.filer != .none,
    [⟨match f.filer with
      | .none => "No country-by-country report is required to be filed with the Minister."
      | .parent => "The ultimate parent entity, resident in Canada, files the country-by-country report."
      | .eachLocal n => s!"Each of the {n} Canadian constituent entities must file the country-by-country report."
      | .designatedLocal => "The designated Canadian constituent entity files the report for all of them.",
      "ITA 233.8(3) to (5)"⟩], []⟩

end Canteen.ITA.CountryByCountry
