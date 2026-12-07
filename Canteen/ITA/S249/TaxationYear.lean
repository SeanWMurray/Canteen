import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Date

/-!
# Taxation years and the end of a partnership's fiscal period: 249(1) to (3), 99

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-249-1-3-99.txt`):

**249(1)** A taxation year is a corporation's or Canadian resident partnership's fiscal period, a graduated rate
estate's accounting period, and otherwise a calendar year. **(1.1)** A taxation year referred to by a calendar year is
each one ending in it. **(2)** "Ending in" includes ending on the last day of. **(3)** If a corporation's fiscal period
exceeds 365 days so that no taxation year ends in a calendar year, the year that would end in the next calendar year
ends on December 31 of that calendar year, the next beginning on January 1 (and likewise its fiscal period).

**99(1)** A partnership that would cease to exist but for 98(1) ends its fiscal period just before. **(2)** An individual
member may elect (where 249.1(4) does not apply) to treat the period as ending when it would have had the partnership
continued; **(3)** only if resident in Canada then, **(4)** and not if the individual elects the Income Tax Application
Rules for two fiscal periods ending in one year.

Dates and the facts are given.
-/

namespace Canteen.ITA.TaxationYear

open Canteen

/-! ## What a taxation year is, 249(1), (1.1), (2) -/

inductive Taxpayer where
  | corporation | residentPartnership | graduatedRateEstate | other
  deriving Repr, DecidableEq, Inhabited

inductive Period where
  | fiscalPeriod | estateAccounts | calendarYear
  deriving Repr, DecidableEq, Inhabited

/-- 249(1). -/
def period : Taxpayer → Period
  | .corporation | .residentPartnership => .fiscalPeriod
  | .graduatedRateEstate => .estateAccounts
  | .other => .calendarYear

/-- 249(1.1), (2): the taxation years (by their last days) referred to by a calendar year. -/
def referredTo (yearEnds : List Date) (calendar : Nat) : List Date := yearEnds.filter (·.year == calendar)

/-! ## Long fiscal periods, 249(3) -/

/-- 249(3): the year-ends, with December 31 inserted for each calendar year in which none would otherwise end. -/
def withDeemedEnds (prev : Date) : List Date → List Date
  | [] => []
  | n :: ns => ((List.range (n.year - (prev.year + 1))).map fun k => (⟨prev.year + 1 + k, 12, 31⟩ : Date))
      ++ n :: withDeemedEnds n ns

/-- Every actual year-end survives. -/
theorem kept : ∀ (prev : Date) (l : List Date), ∀ x ∈ l, x ∈ withDeemedEnds prev l
  | _, [], _, h => by simp at h
  | p, n :: ns, x, h => by
    simp only [List.mem_cons] at h
    simp only [withDeemedEnds, List.mem_append, List.mem_cons]
    rcases h with rfl | h
    · exact Or.inr (Or.inl rfl)
    · exact Or.inr (Or.inr (kept n ns x h))

/-! ## A partnership ceasing to exist, 99 -/

/-- 99(1): the fiscal period ends the day before the partnership would have ceased to exist. -/
def endsOn (ceased : Date) : Date := ceased.subDays 1

structure Member where
  elects : Bool
  /-- 99(2): 249.1(4) applies to the partnership. -/
  under249_1_4 : Bool := false
  /-- 99(3): resident in Canada when the period would end with the election. -/
  residentThen : Bool := true
  /-- 99(4): elected the Income Tax Application Rules for two fiscal periods in one year. -/
  itarElection : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Member.validElection (m : Member) : Bool := m.elects && !m.under249_1_4 && m.residentThen && !m.itarElection

/-- 99(1), (2): the end of the fiscal period for the member's income. -/
def memberPeriodEnd (m : Member) (ceased wouldHaveEnded : Date) : Date :=
  if m.validElection then wouldHaveEnded else endsOn ceased

def explain (m : Member) (ceased wouldHaveEnded : Date) : Finding :=
  ⟨m.validElection,
    [⟨s!"The partnership's fiscal period ends, for the member, on {repr (memberPeriodEnd m ceased wouldHaveEnded)}.",
      "ITA 99(1), (2)"⟩], []⟩

end Canteen.ITA.TaxationYear
