import Canteen.Core.Date
import Canteen.Core.Finding
import Canteen.ITA.S152.Reassessment

/-!
# When foreign affiliate elections must be made, and amending an 88(3.3) election: Regulation 5911

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-5911.txt`):

**5911(1), (2)** A listed election (under 88(3.1) on a disposing affiliate's liquidation and dissolution, under 88(3.3)
on a distribution of property, or jointly with the disposing affiliate under 88(3.5)) is made by notifying the Minister
in writing by the taxpayer's filing-due date for its taxation year that includes the last day of the affiliate's
taxation year in which the property was distributed (for a partnership, the earliest filing-due date of any member for
its year including the last day of the partnership's fiscal period that includes that day). **(3), (4)** An 88(3.3)
election made on time may be amended within 10 years after that filing-due date, if the taxpayer made reasonable
efforts to determine the relevant amounts and the Minister considers it just and equitable; the amended election is
deemed made when the original was, and the original never made. **(5)** An election for a property's relevant cost base
(95(4)) is due by the filing-due date for the taxpayer's year that includes the last day of the affiliate's year in
which the relevant cost base matters; **(6)** a 90(3) election on a distribution by the filing-due date for the year
including the last day of the affiliate's year of the distribution, a joint election by the earliest of the joint
electors' dates.

The filing-due dates of the relevant years are given.
-/

namespace Canteen.ITA.AffiliateElectionDeadlines

open Canteen

inductive Election where
  /-- 88(3.1), (3.3), (3.5): the listed elections. -/
  | liquidation88_3_1
  | distribution88_3_3
  | joint88_3_5
  /-- 95(4) "relevant cost base". -/
  | relevantCostBase
  /-- 90(3), by the taxpayer alone or jointly with connected persons. -/
  | upstreamDistribution
  | jointUpstreamDistribution
  deriving Repr, DecidableEq, Inhabited

/-- Who must elect: a corporation (or individual), or a partnership with its members' filing-due dates. -/
inductive Elector where
  | taxpayer (filingDue : Date)
  | partnership (memberDues : List Date)
  deriving Repr, DecidableEq, Inhabited

/-- The earliest of a list of dates. -/
def earliest : List Date → Option Date
  | [] => none
  | d :: ds => match earliest ds with
    | none => some d
    | some e => if e.before d then some e else some d

/-- An elector's deadline: its filing-due date, or for a partnership the earliest of its members'. -/
def Elector.deadline : Elector → Option Date
  | .taxpayer d => some d
  | .partnership ds => earliest ds

/-- 5911(1), (5), (6)(a): the deadline; (6)(b) a joint 90(3) election: the earliest of the electors' deadlines. -/
def deadline (electors : List Elector) : Option Date := earliest (electors.filterMap (·.deadline))

/-- Made on time. -/
def onTime (electors : List Elector) (made : Date) : Bool := match deadline electors with
  | some d => !d.before made
  | none => false

/-- 5911(3), (4): an 88(3.3) election made on time may be amended within 10 years after the deadline, with reasonable
efforts and the Minister's consent. -/
def amendable (e : Election) (electors : List Elector) (made amended : Date) (reasonableEfforts justAndEquitable : Bool) :
    Bool :=
  e == .distribution88_3_3 && onTime electors made && reasonableEfforts && justAndEquitable &&
    match deadline electors with
    | some d => !(Reassessment.addYears d 10).before amended
    | none => false

def explain (electors : List Elector) (made : Date) : Finding :=
  let when := match deadline electors with
    | some d => s!"{d.year}-{d.month}-{d.day}"
    | none => "none"
  ⟨onTime electors made, [⟨s!"Due by {when}; made {made.year}-{made.month}-{made.day}.", "ITR 5911(1), (5), (6)"⟩], []⟩

/-! ## Truths -/

private theorem earliest_none : ∀ ds : List Date, earliest ds = none → ds = []
  | [], _ => rfl
  | d :: ds, h => by
    unfold earliest at h
    cases hr : earliest ds with
    | none => rw [hr] at h; simp at h
    | some r => rw [hr] at h; by_cases hb : r.before d = true <;> simp [hb] at h

/-- The earliest date is never after any of the dates. -/
theorem earliest_le : ∀ (ds : List Date) (e : Date), earliest ds = some e → ∀ x ∈ ds, ¬ x.before e = true
  | [], _, _, _, hx => by simp at hx
  | d :: ds, e, h, x, hx => by
    unfold earliest at h
    cases hr : earliest ds with
    | none =>
      rw [hr] at h; simp at h; subst h
      have := earliest_none ds hr; subst this
      simp at hx; subst hx; simp [Date.before]
    | some r =>
      rw [hr] at h
      have ih := earliest_le ds r hr
      by_cases hb : r.before d = true
      · simp [hb] at h; subst h
        cases hx with
        | head => simp [Date.before] at hb ⊢; omega
        | tail _ hx' => exact ih x hx'
      · simp [hb] at h; subst h
        cases hx with
        | head => simp [Date.before]
        | tail _ hx' =>
          have := ih x hx'
          simp [Date.before] at hb this ⊢; omega

/-- A partnership's deadline is never later than any member's filing-due date. -/
theorem partnership_earliest (ds : List Date) (e : Date) (h : (Elector.partnership ds).deadline = some e) :
    ∀ x ∈ ds, ¬ x.before e = true := earliest_le ds e h

/-- Only an 88(3.3) election can be amended under 5911(3). -/
theorem only_distribution (e : Election) (es : List Elector) (m a : Date) (r j : Bool) (h : e ≠ .distribution88_3_3) :
    amendable e es m a r j = false := by
  simp [amendable, h]

/-- A late election can never be amended under 5911(3). -/
theorem late_not_amendable (es : List Elector) (m a : Date) (r j : Bool) (h : onTime es m = false) :
    amendable .distribution88_3_3 es m a r j = false := by
  simp [amendable, h]

/-- `explain` concludes whether the election was on time. -/
theorem explain_sound (es : List Elector) (m : Date) : (explain es m).conclusion = onTime es m := rfl

end Canteen.ITA.AffiliateElectionDeadlines
