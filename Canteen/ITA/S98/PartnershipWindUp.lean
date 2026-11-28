import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Date

/-!
# Subsections 98(2) to (7): a partnership that ceases to exist

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-98-1-7.txt`):

**98(3)** Where a Canadian partnership has ceased to exist and all its property has been distributed to
its members so that each has the same percentage of undivided interest in each property, and they
jointly elect (in the time in 96(4)): (a) each member's proceeds for the partnership interest are the
greater of (i) its adjusted cost base and (ii) the money received plus its percentage of the cost
amount of all the property; (b) the cost of its undivided interest in each property is its percentage
of the cost amount, plus (ii) where (a)(i) exceeds (a)(ii), the amount under (c); (c) for a capital
property other than depreciable property, the portion of the excess the member designates, but (i)
never more than its percentage of the value immediately after over its percentage of the cost
amount ((i.1) for an interest in another partnership, the value reduced by the part of that excess
attributable to the other partnership's depreciable, resource and non-capital property's gains),
and (ii) in all never more than the excess; (e) for depreciable property of a prescribed class whose
capital cost (by percentage) exceeds the cost under (b), the capital cost is the partnership's, and
the difference is deemed already allowed as capital cost allowance; (f) the partnership disposes of
each property at its cost amount.

**98(4)** Not where 98(5) or 85(3) applies. **98(2)** Otherwise (subject to 98(3), (5) and 85(3)), property a
partnership disposes of to a member is disposed of at its fair market value, and the member acquires
it at that value. **98(7)** For (3)(c) and (5)(c), a leasehold interest in, or an option to acquire,
depreciable property is depreciable property. **98(6)** Where a Canadian partnership has ceased to
exist and, at or before then, all its property was transferred to another Canadian partnership whose only
members were members of the first, the new partnership is a continuation of the first, and each
member's interest in it a continuation of its interest in the first.

**98(5)** The same where, within 3 months, one member (the proprietor) carries on the partnership's
business alone and uses property it received for its interest: (a) the proceeds are the greater of
(i) the adjusted cost base of its interest (and of the interests (g) deems it to acquire) and (ii) the
cost amount of the property received plus other proceeds; (b), (c), (e) and (f) as in 98(3), at 100%;
(g) where all the other members disposed of their interests to it, it acquired their interests and
not partnership property.

Percentages are given as a fraction (the same for each property, which 98(3) requires; a member's
percentage that is not the same across properties is outside 98(3)). For (c)(i.1), the part of the
excess attributable to the other partnership's property is given, as an amount for the whole property.
Designations are applied in the order the properties are listed, each capped by (c)(i), and then by
what remains of the excess ((c)(ii)). Values in cents are shared by the percentage rounded down.
Whether the partnership is a Canadian partnership, has ceased to exist, and whether 85(3) applies are
facts; the 3 months end on the same day three months later (or the last day of a shorter month). Under 98(2), the value immediately after the distribution is taken as the value at the time. 98(1)
is in `Partnership`. For 98(6), members are named, and the same name is the same person.
-/

namespace Canteen.ITA.PartnershipWindUp

inductive Kind where
  /-- Capital property other than depreciable property: can take a (c) designation. -/
  | capital
  /-- (e) depreciable property of a prescribed class. -/
  | depreciable
  /-- Anything else (inventory, say). -/
  | other
  deriving Repr, DecidableEq, Inhabited

structure Property where
  description : String
  kind : Kind
  /-- The partnership's cost amount immediately before the distribution. -/
  costAmount : Cents
  /-- (c)(i): the property's fair market value immediately after the distribution. -/
  valueAfter : Cents := 0
  /-- (c)(i.1): for an interest in another partnership, the part of its excess of value over cost amount that is
  attributable to that partnership's depreciable, resource and non-capital property. -/
  lookThrough : Cents := 0
  /-- (e): the partnership's capital cost. -/
  capitalCost : Cents := 0
  /-- 98(7): a leasehold interest in, or an option to acquire, depreciable property (no (c) designation). -/
  leaseholdOrOption : Bool := false
  deriving Repr, DecidableEq, Inhabited

inductive Provision where
  /-- 98(3): undivided interests, by joint election. -/
  | undividedInterests
  /-- 98(5): one member carries on the business alone. -/
  | proprietorship
  deriving Repr, DecidableEq, Inhabited

structure Member where
  name : String
  /-- (a)(i): the adjusted cost base of its partnership interest immediately before (for 98(5), with the other
  members' interests (g) deems it to acquire). -/
  acb : Cents
  /-- (a)(ii): money received on the cessation (for 98(5), other proceeds). -/
  money : Cents := 0
  /-- Its percentage, as a fraction (for 98(5), the whole). -/
  shareNum : Nat := 1
  shareDen : Nat := 1
  /-- (c): the designation it makes for each capital property, in order. -/
  designations : List Cents := []
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  provision : Provision
  properties : List Property
  members : List Member
  /-- A Canadian partnership that ceased to exist after 1971, all its property distributed. -/
  ceased : Bool := true
  /-- 98(3): the joint election, in the time in 96(4). -/
  elected : Bool := false
  /-- 98(5): the date it ceased, and when the proprietor began carrying on the business alone. -/
  ceasedOn : Date := ⟨2025, 1, 1⟩
  proprietorFrom : Date := ⟨2025, 1, 1⟩
  /-- 98(5): it continues to use partnership property received for its interest. -/
  usesProperty : Bool := true
  /-- 98(4): 85(3) applies. -/
  section85_3 : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- Three months after a date: the same day, or the last day of a shorter month. -/
def threeMonthsAfter (d : Date) : Date :=
  let y := d.year + (d.month + 2) / 12
  let m := (d.month + 2) % 12 + 1
  ⟨y, m, min d.day (Date.daysInMonth y m)⟩

/-- 98(5): within 3 months, one member alone. -/
def proprietorship (f : Facts) : Bool :=
  f.ceased && f.provision == .proprietorship && f.members.length == 1 && f.usesProperty &&
    !(threeMonthsAfter f.ceasedOn).before f.proprietorFrom

/-- 98(3), with 98(4). -/
def undividedInterests (f : Facts) : Bool :=
  f.ceased && f.provision == .undividedInterests && f.elected && !f.section85_3 && !proprietorship f

def applies (f : Facts) : Bool := proprietorship f || undividedInterests f

def Member.share (m : Member) (x : Cents) : Cents := if m.shareDen = 0 then 0 else x * m.shareNum / m.shareDen

/-- (a)(ii), (b)(i): its percentage of the cost amount of all the property. -/
def Member.costShare (m : Member) (ps : List Property) : Cents := (ps.map (m.share ·.costAmount)).sum

/-- (a). -/
def Member.proceeds (m : Member) (ps : List Property) : Cents := max m.acb (m.money + m.costShare ps)

/-- (b)(ii): the excess of (a)(i) over (a)(ii). -/
def Member.excess (m : Member) (ps : List Property) : Cents := m.acb - (m.money + m.costShare ps)

/-- (c)(i), with (i.1): the room in a capital property. -/
def Member.room (m : Member) (p : Property) : Cents := m.share (p.valueAfter - p.lookThrough) - m.share p.costAmount

/-- (c): the bumps for the properties, in order, each within its room and in all within the excess. -/
def allocate (m : Member) : List Property → List Cents → Cents → List Cents
  | [], _, _ => []
  | p :: ps, ds, left =>
    if p.kind == .capital && !p.leaseholdOrOption then
      let b := min (min (ds.headD 0) (m.room p)) left
      b :: allocate m ps ds.tail (left - b)
    else 0 :: allocate m ps ds left

def Member.bumps (m : Member) (ps : List Property) : List Cents := allocate m ps m.designations (m.excess ps)

/-- (b): the cost of its interest in each property. -/
def Member.costs (m : Member) (ps : List Property) : List Cents :=
  (ps.zip (m.bumps ps)).map fun (p, b) => m.share p.costAmount + b

/-- The gain on its partnership interest: proceeds over adjusted cost base. -/
def Member.gain (m : Member) (ps : List Property) : Cents := m.proceeds ps - m.acb

/-- (e): the capital cost and the capital cost allowance deemed taken, for a depreciable property. -/
def Member.capitalCost (m : Member) (p : Property) (cost : Cents) : Cents × Cents :=
  if p.kind == .depreciable && cost < m.share p.capitalCost then (m.share p.capitalCost, m.share p.capitalCost - cost) else (cost, 0)

/-- (f): the partnership's proceeds for each property. -/
def partnershipProceeds (p : Property) : Cents := p.costAmount

/-- 98(2): without 98(3) or (5), the partnership disposes of each property at its value, and the member's share
of each costs its share of that value. -/
def Member.costs98_2 (m : Member) (ps : List Property) : List Cents := ps.map (m.share ·.valueAfter)

/-- 98(2): the partnership's gain (or income) on each property, value over cost amount. -/
def gain98_2 (p : Property) : Cents := p.valueAfter - p.costAmount

def cite (f : Facts) : String := match f.provision with
  | .undividedInterests => "ITA 98(3)"
  | .proprietorship => "ITA 98(5)"

def explain (f : Facts) : Finding :=
  let c := formatCents
  let ps := f.properties
  if !applies f then
    ⟨false, [⟨(match f.provision with
      | .undividedInterests => "The members did not jointly elect, or 98(5) or 85(3) applies: 98(3) does not apply."
      | .proprietorship => "No one member carried on the business alone within 3 months using the property: 98(5) does not apply."),
      cite f ++ "; 98(4)"⟩], []⟩
  else
    let steps : List Step := f.members.flatMap fun m =>
      [⟨s!"{m.name}: proceeds for the partnership interest are the greater of its adjusted cost base of {c m.acb} and " ++
          s!"{c m.money} plus its share of the cost amount, {c (m.costShare ps)}: {c (m.proceeds ps)}, a gain of {c (m.gain ps)}.",
          cite f ++ "(a)"⟩,
       ⟨s!"The {c (m.excess ps)} of adjusted cost base over that is added, as designated, to its capital properties: " ++
          s!"{c (m.bumps ps).sum} in all.", cite f ++ "(b), (c)"⟩] ++
      ((ps.zip (m.costs ps)).map fun (p, k) =>
        let (cc, cca) := m.capitalCost p k
        ⟨s!"{p.description}: cost {c k}" ++ (if cca > 0 then s!", capital cost {c cc} with {c cca} deemed allowed" else "") ++ ".",
          if cca > 0 then cite f ++ "(b), (e)" else cite f ++ "(b)"⟩)
    ⟨true, steps ++ [⟨"The partnership disposes of each property at its cost amount.", cite f ++ "(f)"⟩], []⟩

/-! ## 98(6): a new partnership continuing the old -/

structure Continuation where
  /-- The predecessor is a Canadian partnership that ceased to exist after 1971. -/
  predecessorCeased : Bool
  /-- At or before then, all its property was transferred to the new partnership. -/
  allPropertyTransferred : Bool
  /-- The new partnership is a Canadian partnership. -/
  newCanadian : Bool
  predecessorMembers : List String
  newMembers : List String
  deriving Repr, DecidableEq, Inhabited

/-- 98(6): the new partnership, and each interest in it, continue the predecessor's. -/
def Continuation.continues (c : Continuation) : Bool :=
  c.predecessorCeased && c.allPropertyTransferred && c.newCanadian && c.newMembers.all c.predecessorMembers.contains

/-! ## Truths -/

/-- (a): never a loss on the partnership interest. -/
theorem acb_le_proceeds (m : Member) (ps : List Property) : m.acb ≤ m.proceeds ps := Nat.le_max_left _ _

private theorem add_le' (a b l : Nat) (ih : b ≤ l - a) (h : a ≤ l) : a + b ≤ l := by omega

private theorem allocate_le (m : Member) : ∀ (ps : List Property) (ds : List Cents) (left : Cents), (allocate m ps ds left).sum ≤ left
  | [], _, _ => by simp [allocate]
  | p :: ps, ds, left => by
    unfold allocate
    split
    · have ih := allocate_le m ps ds.tail (left - min (min (ds.headD 0) (m.room p)) left)
      have hb : min (min (ds.headD 0) (m.room p)) left ≤ left := Nat.min_le_right _ _
      simp only [List.sum_cons]; exact add_le' _ _ _ ih hb
    · have ih := allocate_le m ps ds left
      simpa using ih

/-- (c)(ii): the bumps never exceed the excess. -/
theorem bumps_le_excess (m : Member) (ps : List Property) : (m.bumps ps).sum ≤ m.excess ps := allocate_le m _ _ _

private theorem allocate_noncapital (m : Member) : ∀ (ps : List Property) (ds : List Cents) (left : Cents),
    (∀ p ∈ ps, p.kind ≠ .capital) → (allocate m ps ds left).sum = 0
  | [], _, _, _ => by simp [allocate]
  | p :: ps, ds, left, h => by
    have hp : (p.kind == .capital) = false := by simpa using h p (List.mem_cons_self ..)
    simp only [allocate, hp, Bool.false_and, Bool.false_eq_true, ite_false, List.sum_cons]
    simpa using allocate_noncapital m ps ds left (fun q hq => h q (List.mem_cons_of_mem _ hq))

/-- Without capital property, no bump: the cost is the share of the cost amount. -/
theorem no_capital_no_bump (m : Member) (ps : List Property) (h : ∀ p ∈ ps, p.kind ≠ .capital) : (m.bumps ps).sum = 0 :=
  allocate_noncapital m _ _ _ h

/-- (a), (b): where money and the share of cost amount cover the adjusted cost base, there is no excess. -/
theorem no_excess (m : Member) (ps : List Property) (h : m.acb ≤ m.money + m.costShare ps) : m.excess ps = 0 :=
  Nat.sub_eq_zero_of_le h

/-- (f): the partnership has no gain. -/
theorem partnership_no_gain (p : Property) : partnershipProceeds p - p.costAmount = 0 := Nat.sub_self _

/-- 98(7): a leasehold interest or option on depreciable property takes no bump. -/
theorem leasehold_no_bump (m : Member) (p : Property) (ds : List Cents) (left : Cents) (h : p.leaseholdOrOption = true) :
    (allocate m [p] ds left).sum = 0 := by
  simp [allocate, h]

/-- 98(2): at value, the members' costs are their shares of the value, and the partnership's gain is the
value over cost amount. -/
theorem at_value (m : Member) (p : Property) : m.costs98_2 [p] = [m.share p.valueAfter] := rfl

/-- 98(6): a newcomer among the members means no continuation. -/
theorem newcomer (c : Continuation) (x : String) (hx : x ∈ c.newMembers) (h : c.predecessorMembers.contains x = false) :
    c.continues = false := by
  unfold Continuation.continues
  have : c.newMembers.all c.predecessorMembers.contains = false := by
    rw [List.all_eq_false]; exact ⟨x, hx, by rw [h]; decide⟩
  simp [this]

/-- 98(4): never 98(3) where 85(3) applies. -/
theorem not_with_85_3 (f : Facts) (h : f.section85_3 = true) : undividedInterests f = false := by
  simp [undividedInterests, h]

end Canteen.ITA.PartnershipWindUp
