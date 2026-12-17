import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S152.Reassessment
import Canteen.ITA.S125_4.FilmCredits

/-!
# Accredited productions for the film or video production services credit: Regulation 9300

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-9300.txt`):

**9300(1)** For section 125.5 of the Act, an accredited production is (a) a film or video production whose aggregate
expenditures included in its cost in the period ending 24 months after principal filming or taping began exceed
$1,000,000, and (b) a production that is part of a series of television productions of two or more episodes, or is a
pilot for such a series, whose expenditures included in the cost of each episode in that period exceed (i) $100,000 for
an episode running less than 30 minutes and (ii) $200,000 in any other case. **(1.1)** The period is 36 months for
productions for which the corporation's Canadian labour expenditure for taxation years ending in 2020 or 2021 was more
than nil. **(2)** An accredited production does not include (a) news, current events or public affairs programming, or a
programme that includes weather or market reports, (b) a talk show, (c) a game, questionnaire or contest, (d) a sports
event or activity, (e) a gala presentation or awards show, (f) a production that solicits funds, (g) reality
television, (h) pornography, (i) advertising or (j) a production produced primarily for industrial, corporate or
institutional purposes.

Whether an expenditure is included in the production's cost, and when principal filming or taping began, are inputs.
-/

namespace Canteen.ITA.AccreditedProduction

open Canteen

inductive Genre where
  | drama | comedy | documentary | animation | childrens | variety
  | news | talkShow | game | sports | gala | fundraising | reality | pornography | advertising | corporate
  deriving Repr, DecidableEq, Inhabited

/-- 9300(2). -/
def Genre.excluded : Genre → Bool
  | .drama | .comedy | .documentary | .animation | .childrens | .variety => false
  | _ => true

/-- A production on its own, an episode of a series of two or more episodes, or a pilot for such a series. -/
inductive Format where
  | single
  | episode (runningMinutes : Nat) (seriesEpisodes : Nat)
  | pilot (runningMinutes : Nat)
  deriving Repr, DecidableEq, Inhabited

/-- An expenditure included in the production's cost, with the day it was made. -/
structure Expenditure where
  amount : Cents
  date : Date
  deriving Repr, DecidableEq, Inhabited

structure Production where
  genre : Genre := .drama
  format : Format := .single
  /-- When principal filming or taping began. -/
  filmingBegan : Date
  expenditures : List Expenditure
  /-- (1.1): the corporation's Canadian labour expenditure for the production for taxation years ending in 2020 or
  2021. -/
  labour2020or2021 : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (1), (1.1): 24 months, or 36 for productions with 2020 or 2021 Canadian labour expenditure. -/
def Production.windowMonths (p : Production) : Nat := if p.labour2020or2021 > 0 then 36 else 24

/-- The end of the period. -/
def Production.windowEnd (p : Production) : Date := Reassessment.addMonths p.filmingBegan p.windowMonths

/-- Expenditures in the period ending at the end of the window (none counted after it). -/
def Production.spent (p : Production) : Cents :=
  ((p.expenditures.filter (fun e => !p.windowEnd.before e.date)).map (·.amount)).sum

/-- (1)(b)(i), (ii): the per-episode floor. -/
def episodeFloor (runningMinutes : Nat) : Cents := if runningMinutes < 30 then 10000000 else 20000000

/-- (1)(a): more than $1,000,000. -/
def Production.paraA (p : Production) : Bool := decide (100000000 < p.spent)

/-- (1)(b): an episode of a series of two or more, or a pilot, above its floor. -/
def Production.paraB (p : Production) : Bool := match p.format with
  | .single => false
  | .episode m n => decide (2 ≤ n) && decide (episodeFloor m < p.spent)
  | .pilot m => decide (episodeFloor m < p.spent)

/-- 9300: an accredited production. -/
def Production.accredited (p : Production) : Bool := !p.genre.excluded && (p.paraA || p.paraB)

/-- The 125.5 credit, allowed only for an accredited production. -/
def credit (p : Production) (s : FilmCredits.Services) : Cents :=
  FilmCredits.Services.credit { s with accredited := s.accredited && p.accredited }

def explain (p : Production) : Finding :=
  let c := formatCents
  let what := if p.accredited then "an" else "not an"
  ⟨p.accredited, [
    ⟨s!"Expenditures in the {p.windowMonths} months after principal filming began: {c p.spent}.", "ITR 9300(1), (1.1)"⟩,
    ⟨s!"Excluded genre: {p.genre.excluded}; {what} accredited production.", "ITR 9300(1), (2)"⟩], []⟩

/-! ## Truths -/

/-- An excluded genre is never accredited, however much is spent. -/
theorem excluded_never (p : Production) (h : p.genre.excluded = true) : p.accredited = false := by
  simp [Production.accredited, h]

/-- A single production spending $1,000,000 or less in the period is not accredited. -/
theorem single_floor (p : Production) (hf : p.format = .single) (h : p.spent ≤ 100000000) :
    p.accredited = false := by
  simp [Production.accredited, Production.paraA, Production.paraB, hf, Nat.not_lt.mpr h]

/-- An episode needs a series of at least two. -/
theorem lone_episode (p : Production) (m : Nat) (hf : p.format = .episode m 1) (h : p.spent ≤ 100000000) :
    p.accredited = false := by
  simp [Production.accredited, Production.paraA, Production.paraB, hf, Nat.not_lt.mpr h]

/-- The window is 36 months only with 2020 or 2021 labour; otherwise 24. -/
theorem window_cases (p : Production) : p.windowMonths = 24 ∨ p.windowMonths = 36 := by
  unfold Production.windowMonths; split <;> simp

/-- No credit for a production that is not accredited. -/
theorem credit_nil (p : Production) (s : FilmCredits.Services) (h : p.accredited = false) : credit p s = 0 := by
  simp [credit, FilmCredits.Services.credit, h]

/-- `explain` concludes whether the production is accredited. -/
theorem explain_sound (p : Production) : (explain p).conclusion = p.accredited := rfl

end Canteen.ITA.AccreditedProduction
