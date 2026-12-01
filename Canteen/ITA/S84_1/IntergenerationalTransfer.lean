import Canteen.Core.Answer
import Canteen.Core.Money
import Canteen.ITA.S38.CapitalGains
import Canteen.ITA.S84_1.SurplusStripping

/-!
# Subsections 84.1(2.3) to (2.32): intergenerational business transfers

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-84.1-2.3-2.32-40-1.1-1.2.txt`):

**84.1(2)(e)** Where (2.31) or (2.32) applies to a disposition of subject shares to a purchaser corporation, the
taxpayer and the purchaser corporation are deemed to deal at arm's length, so 84.1(1) does not apply
(`SurplusStripping`).

**(2.31)** An *immediate* transfer qualifies if: (a) the taxpayer has not, after 2023, sought the (2)(e) exception for
shares deriving their value from a relevant business; (b) at the disposition time (i) the taxpayer is an individual,
not a trust, (ii) the purchaser corporation is controlled by one or more of its children, each 18 or older, and (iii)
the subject shares are qualified small business corporation shares or shares of a family farm or fishing corporation;
(c) at all times after, the taxpayer (alone or with a spouse or common-law partner) does not control, *directly or
indirectly in any manner whatever*, the subject corporation, the purchaser corporation or any relevant group entity
(one carrying on a relevant business, an active business relevant to (b)(iii)); (d) at all times after, they do not
own 50% or more of any class of shares (other than non-voting preferred shares, 256(1.1) "specified class") of the
subject or purchaser corporation, or of any class of equity interest in a relevant group entity; (e) within 36
months and at all times after, they own none of those shares or equity interests; (f) for 36 months (i) the children
control the purchaser corporation, (ii) a child is actively engaged on a regular, continuous and substantial basis in
a relevant business, and (iii) each relevant business is carried on as an active business; (g) within 36 months (or a
greater period reasonable in the circumstances), the taxpayer and spouse have taken reasonable steps to transfer
management of each relevant business to a child in (f)(ii) and permanently cease to manage it; and (h) the taxpayer
and each child jointly elect by the taxpayer's filing-due date.

**(2.32)** A *gradual* transfer qualifies on the same conditions, except: (c) only *control* (de jure) is tested;
(f) within 10 years (the *final sale time*) and at all times after, the taxpayer and spouse own no more than 50% (a
family farm or fishing corporation) or 30% (qualified small business corporation shares) of the value of the
interests (debt or equity) they held in the subject corporation, the purchaser corporation and the relevant group
entities immediately before; (g) the children's control, engagement and the active business continue until the later
of 60 months and the final sale time; (h) management passes within 60 months; (i) the joint election.

**(2.3)** (a) A *child* is one within 70(10) (a child, grandchild or great-grandchild; a child's spouse; a dependent
person in the taxpayer's custody), and also a niece or nephew of the taxpayer or the taxpayer's spouse, a niece's or
nephew's spouse, and a niece's or nephew's child. (b) For (c)(iii), a partnership is a corporation with 100 shares,
each member holding its specified proportion (or, failing one, its share of the value of all interests) times 100. (c)
Owning "directly or indirectly" looks through shares, partnership and trust interests, but not, for (d) and (e),
through non-voting preferred shares or debt of the subject or purchaser corporation or a relevant group entity. (d) A
trustee's discretion is deemed fully exercised (or not), whichever applies. (e) A child's sale of all the shares of
the purchaser corporation, subject corporation or all relevant group entities to an arm's length person (with all the
child's equity interests in the relevant businesses) deems (2.31)(f), (g) or (2.32)(g), (h) met at that time. (f) A
sale to another child deems them met and continuing for the new child. (g) The death or severe and prolonged
impairment of the engaged child (or each of them) deems them met at that time. (h) A business ceasing because its
assets went to creditors deems the business conditions ((2.31)(f)(ii), (iii) and (g)(i), or (2.32)(g)(ii), (iii) and
(h)(i)) met at that time. (i) Management is direction or supervision, not advice.

**40(1.1)** The capital gains reserve (40(1)(a)(iii)) is ⅒ a year over ten, not ⅕ over five, for land or depreciable
property used in farming or fishing, a family farm or fishing corporation share or partnership interest, or a
qualified small business corporation share disposed of to a child (70(10)) resident in Canada; **40(1.2)** and for a
share of a Canadian corporation disposed of to another corporation meeting (2.31) or (2.32).

**152(4)(b.9)** The reassessment period for the year is extended by three years after an election under (2.31)(h),
and by ten after one under (2.32)(i). **160(1.5)** The taxpayer and the children who elected are jointly and severally
liable for the tax beyond what it would have been had the conditions been met.

Whether each condition holds over its period is given (the months it lasted, the highest share held, and so on);
"directly or indirectly in any manner whatever" (256(5.1)) and "reasonable" are often judgment calls. Who is a child
under 70(10) is a fact.
-/

namespace Canteen.ITA.IntergenerationalTransfer

open CapitalGains (Disposition)

/-- (2.31) or (2.32). -/
inductive Route where
  | immediate
  | gradual
  deriving Repr, DecidableEq, Inhabited

/-- 84.1(2.3)(a): the purchaser corporation's controller's relationship to the taxpayer. -/
inductive Relation where
  /-- A child within 70(10): a child, grandchild, great-grandchild, a child's spouse, or a dependent person in the
  taxpayer's custody. -/
  | child70_10
  /-- (i): a niece or nephew of the taxpayer. -/
  | nieceOrNephew
  /-- (ii): a niece or nephew of the taxpayer's spouse or common-law partner. -/
  | spousesNieceOrNephew
  /-- (iii): a spouse or common-law partner of one in (i) or (ii). -/
  | nieceOrNephewsSpouse
  /-- (iv): a child of one in (i) or (ii). -/
  | nieceOrNephewsChild
  | other
  deriving Repr, DecidableEq, Inhabited

/-- 84.1(2.3)(a). -/
def Relation.isChild : Relation → Bool
  | .other => false
  | _ => true

/-- One of the children who control the purchaser corporation at the disposition time. -/
structure Child where
  name : String
  relation : Relation
  /-- Age at the disposition time. -/
  age : Nat
  deriving Repr, DecidableEq, Inhabited

/-- (b)(iii): what the subject shares are at the disposition time. -/
inductive SubjectShares where
  | qualifiedSmallBusiness
  | familyFarmOrFishing
  | other
  deriving Repr, DecidableEq, Inhabited

/-- 84.1(2.3)(e) to (h): an event deeming the continuing conditions met as of its time. -/
inductive Relief where
  /-- (e): the children sold all the shares of the purchaser corporation, the subject corporation or every relevant
  group entity to an arm's length person or group, with all their equity interests in the relevant businesses. -/
  | armsLengthSale
  /-- (g): the death or severe and prolonged impairment of the engaged child (or each engaged child). -/
  | deathOrImpairment
  /-- (h): the business ceased because its assets were disposed of to satisfy creditors (the business conditions
  only). -/
  | creditors
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  route : Route
  /-- (a): after 2023, the taxpayer sought the (2)(e) exception for shares deriving their value from a relevant business. -/
  priorException : Bool := false
  /-- (b)(i): the taxpayer is an individual other than a trust. -/
  individual : Bool := true
  /-- (b)(ii): the children who control the purchaser corporation at the disposition time (empty: not controlled by
  children). -/
  controllingChildren : List Child
  subjectShares : SubjectShares
  /-- (c): after the disposition time, the taxpayer (alone or with a spouse) controlled (de jure) the subject
  corporation, the purchaser corporation or a relevant group entity. -/
  deJureControl : Bool := false
  /-- (2.31)(c): controlled them directly or indirectly in any manner whatever (de facto, 256(5.1)). Often a judgment
  call. -/
  deFactoControl : Answer := .fact false
  /-- (d): the highest share, in basis points, the taxpayer and spouse owned directly or indirectly (2.3)(c), at any
  time after, of a class of shares (other than non-voting preferred) of the subject or purchaser corporation, or a
  class of equity interest in a relevant group entity. -/
  highestClassBp : Nat := 0
  /-- (e): the months after which (and at all times after) the taxpayer and spouse own none of those shares or
  equity interests; `none`: they kept some. -/
  commonSharesGoneMonths : Option Nat
  /-- (2.32)(f): the final sale time, in months after the disposition time; and the value of the interests (debt or
  equity) the taxpayer and spouse owned in the subject corporation, the purchaser corporation and relevant group
  entities immediately before the disposition time, and the most they own at or after the final sale time. -/
  finalSaleMonths : Option Nat := none
  interestsBefore : Cents := 0
  interestsAfterFinalSale : Cents := 0
  /-- (2.31)(f), (2.32)(g): the months from the disposition time that (i) the children controlled the purchaser
  corporation (with a new child under (2.3)(f)), (ii) a child was actively engaged on a regular, continuous and
  substantial basis in a relevant business, and (iii) every relevant business was carried on as an active business. -/
  childControlMonths : Nat
  engagementMonths : Nat
  activeBusinessMonths : Nat
  /-- (2.31)(g), (2.32)(h): reasonable steps taken to transfer management to an engaged child and permanently cease to
  manage each relevant business; the months that took; and whether a longer period was reasonable. -/
  managementSteps : Answer := .fact true
  managementMonths : Option Nat
  longerReasonable : Answer := .fact false
  /-- (2.3)(e), (g), (h): a relieving event, and its time in months after the disposition time. -/
  relief : Option (Relief × Nat) := none
  /-- (2.31)(h), (2.32)(i): the taxpayer and each child jointly elected by the taxpayer's filing-due date. -/
  jointElection : Bool := true
  deriving Repr, Inhabited

/-- (2.3)(b): a partnership as a deemed corporation of 100 shares: a member's deemed shares, in hundredths of a share,
from its specified proportion (basis points) or, failing one, its share of the value of all interests. -/
def deemedShares (specifiedBp : Option Nat) (interestValue allValue : Cents) : Nat :=
  match specifiedBp with
  | some bp => bp
  | none => if allValue = 0 then 0 else interestValue * 10000 / allValue

/-- The continuity period: 36 months, or for (2.32) the later of 60 months and the final sale time. -/
def period (f : Facts) : Nat :=
  match f.route with
  | .immediate => 36
  | .gradual => max 60 (f.finalSaleMonths.getD 120)

/-- The management deadline: 36 or 60 months. -/
def managementLimit (f : Facts) : Nat :=
  match f.route with
  | .immediate => 36
  | .gradual => 60

/-- The time from which a relieving event deems the conditions met, if it applies to them. -/
def reliefAt (f : Facts) (business : Bool) : Option Nat :=
  match f.relief with
  | some (.armsLengthSale, m) => some m
  | some (.deathOrImpairment, m) => some m
  | some (.creditors, m) => if business then some m else none
  | none => none

/-- A continuing condition held for `months`: through the period, or until a relieving event that covers it. -/
def lasted (f : Facts) (business : Bool) (months : Nat) : Bool :=
  decide (period f ≤ months) || (match reliefAt f business with
    | some m => decide (m ≤ months)
    | none => false)

/-- (a). -/
def condA (f : Facts) : Bool := !f.priorException

/-- (b): an individual; the purchaser corporation controlled by children, each 18 or older; qualifying shares. -/
def condB (f : Facts) : Bool :=
  f.individual && !f.controllingChildren.isEmpty &&
    f.controllingChildren.all (fun c => c.relation.isChild && decide (18 ≤ c.age)) && f.subjectShares != .other

/-- (c): no control after (for (2.31), in any manner whatever). -/
def condC (f : Facts) : Bool :=
  match f.route with
  | .immediate => !f.deJureControl && !f.deFactoControl.value
  | .gradual => !f.deJureControl

/-- (d): never 50% or more of a class. -/
def condD (f : Facts) : Bool := decide (f.highestClassBp < 5000)

/-- (e): no common shares or equity within 36 months. -/
def condE (f : Facts) : Bool := match f.commonSharesGoneMonths with
  | some m => decide (m ≤ 36)
  | none => false

/-- (2.32)(f): the final sale within 10 years, keeping no more than 50% (farm or fishing) or 30% of the value. -/
def condFinalSale (f : Facts) : Bool :=
  match f.route with
  | .immediate => true
  | .gradual =>
    let pct := if f.subjectShares == .familyFarmOrFishing then 50 else 30
    match f.finalSaleMonths with
    | some m => decide (m ≤ 120) && decide (f.interestsAfterFinalSale * 100 ≤ pct * f.interestsBefore)
    | none => false

/-- (2.31)(f), (2.32)(g): the children's control, a child's engagement and the active business, over the period. -/
def condContinuity (f : Facts) : Bool :=
  lasted f false f.childControlMonths && lasted f true f.engagementMonths && lasted f true f.activeBusinessMonths

/-- (2.31)(g), (2.32)(h): management transferred in time (or a relieving event first). -/
def condManagement (f : Facts) : Bool :=
  let relieved := match reliefAt f true, f.managementMonths with
    | some r, some m => decide (r ≤ m)
    | some _, none => true
    | none, _ => false
  relieved || (f.managementSteps.value && match f.managementMonths with
    | some m => decide (m ≤ managementLimit f) || f.longerReasonable.value
    | none => false)

/-- Each condition, labelled by its paragraph, and whether it is met. -/
def conditions (f : Facts) : List (String × Bool) :=
  let p := match f.route with | .immediate => "84.1(2.31)" | .gradual => "84.1(2.32)"
  let (fs, g, h, i) := match f.route with
    | .immediate => ("(f)", "(g)", "(h)", "")
    | .gradual => ("(g)", "(h)", "(i)", "(f)")
  [(s!"{p}(a)", condA f), (s!"{p}(b)", condB f), (s!"{p}(c)", condC f), (s!"{p}(d)", condD f),
    (s!"{p}(e)", condE f)] ++
  (if i = "" then [] else [(s!"{p}{i}", condFinalSale f)]) ++
  [(s!"{p}{fs}", condContinuity f), (s!"{p}{g}", condManagement f), (s!"{p}{h}", f.jointElection)]

/-- (2.31) or (2.32) applies: every condition is met. -/
def qualifies (f : Facts) : Bool :=
  condA f && condB f && condC f && condD f && condE f && condFinalSale f && condContinuity f && condManagement f &&
    f.jointElection

/-- 84.1(2)(e): deemed to deal at arm's length. Fills `SurplusStripping.Facts.intergenerational`. -/
def deemedArmsLength (f : Facts) : Bool := qualifies f

/-- 40(1.1): property disposed of to a child resident in Canada. -/
inductive ChildProperty where
  /-- (c)(i): land or prescribed depreciable property in Canada used in a farming or fishing business in Canada by the
  taxpayer, spouse, a child or a parent. -/
  | farmOrFishingProperty
  /-- (c)(ii): a family farm or fishing corporation share or partnership interest (70(10)). -/
  | familyFarmOrFishingInterest
  /-- (c)(iii): a qualified small business corporation share. -/
  | qualifiedSmallBusinessShare
  | other
  deriving Repr, DecidableEq, Inhabited

/-- 40(1.1): the ten-year reserve on a disposition to a child (70(10)) resident in Canada. -/
def toChild (toChild70_10 residentChild : Bool) (p : ChildProperty) : Bool :=
  toChild70_10 && residentChild && p != .other

/-- 40(1.2): the ten-year reserve on a disposition of Canadian corporation shares to another corporation meeting
(2.31) or (2.32). -/
def tenYear (f : Facts) : Bool := qualifies f

/-- The disposition, with the reserve read as ⅒ over ten years where 40(1.2) applies. -/
def withReserve (f : Facts) (d : Disposition) : Disposition := { d with tenYearReserve := d.tenYearReserve || tenYear f }

/-- 152(4)(b.9): the years added to the normal reassessment period, given the election. -/
def extraReassessmentYears (f : Facts) : Nat :=
  if !f.jointElection then 0 else match f.route with
    | .immediate => 3
    | .gradual => 10

/-- 160(1.5): the joint liability of the electing taxpayer and children: the tax beyond what it would have been had
the conditions been met. -/
def jointLiability (f : Facts) (taxPayable taxIfMet : Cents) : Cents :=
  if f.jointElection then taxPayable - taxIfMet else 0

def judgments (f : Facts) : List String :=
  let dF := match f.route with | .immediate => f.deFactoControl.judgments | .gradual => []
  mergeIds dF (mergeIds f.managementSteps.judgments f.longerReasonable.judgments)

def explain (f : Facts) : Finding :=
  let unmet := (conditions f).filter (fun c => !c.2)
  ⟨qualifies f,
    (if qualifies f then
      [⟨"Every condition is met: the taxpayer is deemed to deal at arm's length with the purchaser corporation, so the " ++
        "surplus stripping rule does not apply, and the capital gains reserve runs over ten years.", "ITA 84.1(2)(e); 40(1.2)"⟩,
       ⟨s!"The reassessment period is {extraReassessmentYears f} years longer, and the children who elected are jointly " ++
        "liable for any tax if the conditions later fail.", "ITA 152(4)(b.9); 160(1.5)"⟩]
    else unmet.map fun c => ⟨s!"Not met: {c.1}.", s!"ITA {c.1}"⟩),
    judgments f⟩

/-! ## Truths -/

/-- (2.32)(c) tests only de jure control: a de facto finding never defeats a gradual transfer. -/
theorem gradual_de_jure (f : Facts) (h : f.route = .gradual) : condC f = !f.deJureControl := by
  simp [condC, h]

/-- (b)(iii): shares that are neither qualified small business corporation shares nor family farm or fishing
corporation shares never qualify. -/
theorem other_shares (f : Facts) (h : f.subjectShares = .other) : qualifies f = false := by
  simp [qualifies, condB, h]

/-- (b)(ii): a controlling child under 18 defeats the transfer. -/
theorem minor_child (f : Facts) (c : Child) (hc : c ∈ f.controllingChildren) (h : c.age < 18) : qualifies f = false := by
  have : condB f = false := by
    unfold condB
    have : f.controllingChildren.all (fun c => c.relation.isChild && decide (18 ≤ c.age)) = false := by
      rw [List.all_eq_false]; exact ⟨c, hc, by simp [Nat.not_le.mpr h]⟩
    simp [this]
  simp [qualifies, this]

/-- (e): keeping common shares beyond 36 months defeats the transfer. -/
theorem kept_common (f : Facts) (m : Nat) (h : f.commonSharesGoneMonths = some m) (hm : 36 < m) : qualifies f = false := by
  have : condE f = false := by simp [condE, h, Nat.not_le.mpr hm]
  simp [qualifies, this]

/-- A qualifying transfer takes the share sale outside 84.1(1). -/
theorem outside_84_1 (f : Facts) (s : SurplusStripping.Facts) (h : qualifies f = true)
    (hs : s.intergenerational = deemedArmsLength f) : SurplusStripping.dividend s = 0 :=
  SurplusStripping.intergenerational_outside s (by simp [hs, deemedArmsLength, h])

/-- 40(1.2): a qualifying transfer's reserve is the ten-year reserve. -/
theorem ten_year (f : Facts) (d : Disposition) (h : qualifies f = true) : (withReserve f d).tenYearReserve = true := by
  simp [withReserve, tenYear, h]

/-- 160(1.5): no more than the tax payable. -/
theorem jointLiability_le (f : Facts) (t m : Cents) : jointLiability f t m ≤ t := by
  unfold jointLiability; split
  · exact Nat.sub_le _ _
  · exact Nat.zero_le _

end Canteen.ITA.IntergenerationalTransfer
