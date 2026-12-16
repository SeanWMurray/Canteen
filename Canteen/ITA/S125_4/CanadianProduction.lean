import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# What is a Canadian film or video production: Regulation 1106

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-1106.txt`):

**1106(4)** A Canadian film or video production is a production, other than an excluded production, of a prescribed
taxable Canadian corporation, certified by the Minister of Canadian Heritage (the certificate not revoked), that is (a)
a treaty co-production (**(3)**: under a co-production treaty or one of the listed memoranda), or (b) one (i) whose
producer is a Canadian throughout, (ii) allotted at least six points, (iii) at least 75% of whose service costs (other
than costs based on income, remuneration of the producer and the point-earning individuals, insurance, financing,
brokerage, legal and accounting fees, and post-production costs) are for services by or to Canadians, and (iv) at least
75% of whose post-production costs are for services in Canada.

**(5)** Points: (a) for a live-action production, a Canadian director (2), screenwriter (2), highest-paid and
second-highest-paid lead performers (1 each), art director, director of photography, music composer and picture editor
(1 each); (b) for an animation production, a Canadian director, lead voice, design supervisor, camera operator (camera
work in Canada), music composer and picture editor (1 each), (c) one if both the principal screenwriter and the
storyboard supervisor are Canadians, and (d) one each for layout and background work, key animation, and assistant
animation and in-betweening done in Canada. **(6)** A live-action production needs the 2 points of the director or the
screenwriter and 1 point of a lead performer; **(7)** an animation production 1 point for the director or (c), 1 for the
lead voice, and 1 for key animation. **(8)** Where a non-Canadian takes part in writing the screenplay, the screenwriter
is a Canadian only if the principal screenwriter is, and the screenplay is based on a Canadian's work published in
Canada. **(9)** A documentary with fewer than six points only because positions are unoccupied qualifies if every
occupied position is held by a Canadian.

**(1) "excluded production"** is one (a) for which (i) no application for a certificate of completion is filed by the
application deadline, (ii) none is issued by the certification deadline, (iii) (other than a treaty co-production)
someone other than the corporation or a prescribed person owns the copyright for commercial exploitation in the 25 years
after completion, or controls initial licensing, (iv) there is no written fair market value agreement to show it in
Canada within two years with a Canadian distributor or a licensed broadcaster, or (v) a non-Canadian distributes it in
Canada within those two years; or (b) that is news or public affairs, a game or contest (other than for minors), sports,
a gala or awards show, a fundraiser, reality television, pornography, advertising, an industrial or corporate
production, or (other than a documentary) all or substantially all stock footage. **"Canadian"**: a citizen or permanent
resident, or a Canadian-controlled corporation under the *Investment Canada Act*. **(2)** A prescribed taxable Canadian
corporation is a taxable Canadian corporation that is a Canadian, not controlled by persons exempt from Part I tax and
not a prescribed labour-sponsored venture capital corporation.

Each position is given as unoccupied or as held by a Canadian or not; the cost totals and the facts behind each
exclusion are given.
-/

namespace Canteen.ITA.CanadianProduction

open Canteen

/-- A position: unoccupied (`none`), or held by a Canadian or not. -/
abbrev Position := Option Bool

def pts (p : Position) (n : Nat) : Nat := if p == some true then n else 0

/-- (8)(c): the screenwriter, where non-Canadians took part. -/
def screenwriter (principalCanadian nonCanadianTookPart basedOnCanadianWork : Bool) : Position :=
  some (principalCanadian && (!nonCanadianTookPart || basedOnCanadianWork))

structure LiveAction where
  director : Position
  screenwriter : Position
  lead1 : Position
  lead2 : Position := none
  artDirector : Position := none
  photography : Position := none
  composer : Position := none
  editor : Position := none
  deriving Repr, DecidableEq, Inhabited

def LiveAction.points (l : LiveAction) : Nat :=
  pts l.director 2 + pts l.screenwriter 2 + pts l.lead1 1 + pts l.lead2 1 + pts l.artDirector 1 + pts l.photography 1 +
    pts l.composer 1 + pts l.editor 1

/-- (6). -/
def LiveAction.keyPositions (l : LiveAction) : Bool :=
  (l.director == some true || l.screenwriter == some true) && (l.lead1 == some true || l.lead2 == some true)

/-- (9): every occupied position held by a Canadian. -/
def LiveAction.allOccupiedCanadian (l : LiveAction) : Bool :=
  [l.director, l.screenwriter, l.lead1, l.lead2, l.artDirector, l.photography, l.composer, l.editor].all
    (· != some false)

structure Animation where
  director : Position
  leadVoice : Position
  designSupervisor : Position := none
  cameraOperatorInCanada : Position := none
  composer : Position := none
  editor : Position := none
  /-- (c): both the principal screenwriter and the storyboard supervisor are Canadians. -/
  writerAndStoryboard : Bool := false
  /-- (d): layout and background, key animation, and assistant animation and in-betweening done in Canada. -/
  layoutInCanada : Bool := false
  keyAnimationInCanada : Bool := false
  assistantAnimationInCanada : Bool := false
  deriving Repr, DecidableEq, Inhabited

def b2n (b : Bool) : Nat := if b then 1 else 0

def Animation.points (a : Animation) : Nat :=
  pts a.director 1 + pts a.leadVoice 1 + pts a.designSupervisor 1 + pts a.cameraOperatorInCanada 1 + pts a.composer 1 +
    pts a.editor 1 + b2n a.writerAndStoryboard + b2n a.layoutInCanada + b2n a.keyAnimationInCanada +
    b2n a.assistantAnimationInCanada

/-- (7). -/
def Animation.keyPositions (a : Animation) : Bool :=
  (a.director == some true || a.writerAndStoryboard) && a.leadVoice == some true && a.keyAnimationInCanada

inductive Kind where
  | liveAction (l : LiveAction) (documentary : Bool)
  | animation (a : Animation)
  deriving Repr, DecidableEq, Inhabited

def Kind.points : Kind → Nat
  | .liveAction l _ => l.points
  | .animation a => a.points

def Kind.keyPositions : Kind → Bool
  | .liveAction l documentary => l.keyPositions || (documentary && l.allOccupiedCanadian)
  | .animation a => a.keyPositions

/-- (9): a documentary short of six points only for unoccupied positions. -/
def Kind.enoughPoints : Kind → Bool
  | .liveAction l documentary => decide (6 ≤ l.points) || (documentary && l.allOccupiedCanadian)
  | .animation a => decide (6 ≤ a.points)

inductive Genre where
  | drama | documentary | childrens | variety
  | news | game | sports | gala | fundraising | reality | pornography | advertising | corporate | stockFootage
  deriving Repr, DecidableEq, Inhabited

/-- (1) "excluded production" (b); a game or contest for minors is not excluded. -/
def Genre.excluded : Genre → Bool
  | .drama | .documentary | .childrens | .variety => false
  | _ => true

structure Corporation where
  taxableCanadian : Bool := true
  canadian : Bool := true
  controlledByExempt : Bool := false
  labourSponsored : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (2). -/
def Corporation.prescribed (c : Corporation) : Bool :=
  c.taxableCanadian && c.canadian && !c.controlledByExempt && !c.labourSponsored

structure Production where
  corporation : Corporation := {}
  kind : Kind
  genre : Genre := .drama
  treatyCoproduction : Bool := false
  certified : Bool := true
  /-- (1)(a): (i), (ii) the application and certificate of completion in time; (iii) copyright and initial licensing
  kept by the corporation or prescribed persons; (iv) a fair market value agreement to show it in Canada within two
  years; (v) no non-Canadian distribution in Canada within two years. -/
  completionTimely : Bool := true
  copyrightKept : Bool := true
  canadianShowingAgreement : Bool := true
  nonCanadianDistribution : Bool := false
  /-- (4)(b)(i), (iii), (iv). -/
  producerCanadian : Bool := true
  serviceCosts : Cents
  canadianServiceCosts : Cents
  postProductionCosts : Cents
  postProductionInCanada : Cents
  deriving Repr, DecidableEq, Inhabited

def Production.excluded (p : Production) : Bool :=
  !p.completionTimely || (!p.treatyCoproduction && !p.copyrightKept) || !p.canadianShowingAgreement ||
    p.nonCanadianDistribution || p.genre.excluded

def Production.costTests (p : Production) : Bool :=
  decide (75 * p.serviceCosts ≤ 100 * p.canadianServiceCosts) &&
    decide (75 * p.postProductionCosts ≤ 100 * p.postProductionInCanada)

/-- (4). -/
def Production.canadian (p : Production) : Bool :=
  !p.excluded && p.corporation.prescribed && p.certified &&
    (p.treatyCoproduction ||
      (p.producerCanadian && p.kind.enoughPoints && p.kind.keyPositions && p.costTests))

/-! ## Truths -/

theorem excluded_not_canadian (p : Production) (h : p.excluded = true) : p.canadian = false := by
  simp [Production.canadian, h]

theorem live_points_le (l : LiveAction) : l.points ≤ 10 := by
  unfold LiveAction.points pts
  repeat' split
  all_goals omega

theorem sports_excluded : Genre.sports.excluded = true := rfl

def explain (p : Production) : Finding :=
  let what := if p.canadian then "a" else "not a"
  ⟨p.canadian, [⟨s!"{p.kind.points} points; {what} Canadian film or video production.", "ITR 1106(4) to (9)"⟩], []⟩

end Canteen.ITA.CanadianProduction
