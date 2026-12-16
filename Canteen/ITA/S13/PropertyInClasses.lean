import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# What the capital cost allowance classes leave out, leaseholds, additions and alterations, and the additional
# allowance for non-residential buildings: Regulations 1100(1)(a.1), (a.2), 1102(1) to (5.1), (19) to (20.1), (23) to
# (25), 1104(2)

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-1100-1-a.1-1102-1104-2.txt`):

**1102(1)** The classes do not include property (a) whose cost would be deductible but for 66 to 66.4, (a.1) whose cost
is a Canadian renewable and conservation expense, (b) inventory, (c) not acquired to earn income, (d) acquired by a
section 37 expenditure, (e) acquired after November 12, 1981 (other than from a non-arm's length person in 1102(14)
circumstances) that is (i) a print, etching, drawing, painting, sculpture or similar work of art costing $200 or more,
(ii) a hand-woven tapestry or carpet or handmade appliqué costing $215 or more per square metre, (iii) an engraving,
etching, lithograph, woodcut, map or chart made before 1900, or (iv) antique furniture or another antique object made
more than 100 years before its acquisition costing $1,000 or more, other than (i) and (ii) works by a Canadian, (f)
property whose use or maintenance 18(1)(l) makes non-deductible, (g) property under Part XVII, (h), (i) property under
spent 1963 to 1966 rules, (j) a life insurer's property used in its insurance business outside Canada, (k) linefill, or
(l) property referred to in 81(1)(c.3). **(1a)** A partner's interest in partnership depreciable property is not in a
class. **(2)** Land under or beneath a Schedule II property is not.

**(4)** Capital cost for 1100(1)(b) includes improvements and alterations to leased property, except that **(5)** a
leasehold interest is a building or structure to the extent acquired by (a) erecting a building on leased land, adding
to a leased building, or altering it so as to change substantially the nature of the property, or (b) acquiring (after
1975, or after November 18, 1974 for Classes 31 and 32) such an interest from a former lessee who acquired it that way;
**(5.1)** so is a property that would be one of those if a non-arm's length person had acquired it.

**(19)** An addition or alteration that would have been in the original property's class (the actual class) had it been
acquired with it, to a property that would now be in a different class (the present class), is in the present class.
**(20)** For 1100(2.2), (19), 1101(lad) and 1102(14), a non-arm's length relationship whose principal purpose is to make
them apply is disregarded; **(20.1)** for 1100(0.3), (2.02), (2.021) and 1104(2), (3.1), (4), (4.01), an arm's length
relationship whose principal purpose is to qualify property as accelerated or reaccelerated investment incentive
property, immediate expensing property or an eligible greenhouse, or to meet those conditions, is disregarded.

**1104(2) "eligible non-residential building"** is a building in Canada, in Class 1, acquired on or after March 19, 2007
for non-residential use by the taxpayer or a lessee, and not used or acquired for use by anyone before then. **1100(1)
(a.1)** For one in its own class (1101(5b.1)), an additional allowance of up to 6% of the class's undepreciated capital
cost where at least 90% of the floor space is used at the end of the year for manufacturing or processing in Canada of
goods for sale or lease; **(a.2)** otherwise 2% where at least 90% is used for non-residential use in Canada. **1102
(23), (24)** An addition or alteration to a building not in such a class is a separate building, its floor space test
applied to the separate building and the building together. **(25)** For a building under construction on March 19,
2007, the cost incurred before is deemed incurred then, unless the taxpayer elects otherwise.
-/

namespace Canteen.ITA.PropertyInClasses

open Canteen

/-! ## Exclusions, 1102(1), (1a), (2) -/

inductive Art where
  /-- (e)(i): print, etching, drawing, painting, sculpture or similar work. -/
  | work (cost : Cents) (canadianCreator : Bool)
  /-- (e)(ii): hand-woven tapestry or carpet, or handmade appliqué: cost, and area in hundredths of a square metre. -/
  | textile (cost : Cents) (area : Nat) (canadianCreator : Bool)
  /-- (e)(iii): engraving, etching, lithograph, woodcut, map or chart, and the year it was made. -/
  | engraving (yearMade : Nat)
  /-- (e)(iv): antique furniture or object: cost and its age in years when acquired. -/
  | antique (cost : Cents) (ageAtAcquisition : Nat)
  deriving Repr, DecidableEq, Inhabited

def Art.caught : Art → Bool
  | .work c canadian => !canadian && decide (200_00 ≤ c)
  | .textile c area canadian => !canadian && decide (215_00 * area ≤ c * 100)
  | .engraving y => decide (y < 1900)
  | .antique c age => decide (100 < age) && decide (1000_00 ≤ c)

inductive Reason where
  | deductible | renewableExpense | inventory | notForIncome | research | art | recreational | partXVII
  | foreignInsurance | linefill | exemptCrown | partnershipInterest | land
  deriving Repr, DecidableEq, Inhabited

structure Property where
  description : String := ""
  /-- (a) to (d), (f), (g), (j) to (l), (1a), (2). -/
  deductibleBut66 : Bool := false
  renewableExpense : Bool := false
  inventory : Bool := false
  notForIncome : Bool := false
  research : Bool := false
  recreational18_1_l : Bool := false
  partXVII : Bool := false
  lifeInsurerForeign : Bool := false
  linefill : Bool := false
  exempt81_1_c3 : Bool := false
  partnershipInterest : Bool := false
  land : Bool := false
  /-- (e): the art kind; acquisition date; acquired from a non-arm's length person in 1102(14) circumstances. -/
  art : Option Art := none
  acquired : Date := ⟨2026, 1, 1⟩
  rolledOver : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Property.reasons (p : Property) : List Reason :=
  let artCaught := (p.art.map Art.caught).getD false &&
    !(p.acquired.toDays ≤ (⟨1981, 11, 12⟩ : Date).toDays) && !p.rolledOver
  ([(p.deductibleBut66, Reason.deductible), (p.renewableExpense, .renewableExpense), (p.inventory, .inventory),
    (p.notForIncome, .notForIncome), (p.research, .research), (artCaught, .art), (p.recreational18_1_l, .recreational),
    (p.partXVII, .partXVII), (p.lifeInsurerForeign, .foreignInsurance), (p.linefill, .linefill),
    (p.exempt81_1_c3, .exemptCrown), (p.partnershipInterest, .partnershipInterest), (p.land, .land)].filter
    (·.1)).map (·.2)

def Property.inClass (p : Property) : Bool := p.reasons.isEmpty

/-! ## Leaseholds, (4), (5), (5.1) -/

inductive LeaseholdOrigin where
  /-- (5)(a): erecting a building on leased land, adding to it, or altering it substantially. -/
  | built
  /-- Other improvements or alterations. -/
  | improved
  /-- (5)(b): acquired from a former lessee who (or an earlier lessee) built it, and when. -/
  | fromFormerLessee (acquired : Date) (class31or32 : Bool)
  /-- (5.1): acquired from anyone, where it would be (5)(a) or (b) had a non-arm's length person acquired it. -/
  | wouldBeForNonArmsLength
  deriving Repr, DecidableEq, Inhabited

inductive LeaseholdTreatment where
  /-- A building or structure under Schedule II. -/
  | building
  /-- A leasehold interest, written off under 1100(1)(b) (Class 13). -/
  | leaseholdInterest
  deriving Repr, DecidableEq, Inhabited

def leasehold : LeaseholdOrigin → LeaseholdTreatment
  | .built | .wouldBeForNonArmsLength => .building
  | .improved => .leaseholdInterest
  | .fromFormerLessee d c31 =>
    if (if c31 then (⟨1974, 11, 18⟩ : Date).toDays < d.toDays else 1976 ≤ d.year) then .building
    else .leaseholdInterest

/-! ## Additions and alterations, (19); arm's length, (20), (20.1) -/

/-- (19): the class of an addition or alteration: the present class where it would have been in the actual class with
the original property, and the original would now be in another class; otherwise its own class. -/
def additionClass (own actual present : String) (wouldHaveBeenActual : Bool) : String :=
  if wouldHaveBeenActual && present != actual then present else own

/-- (20): a non-arm's length relationship engineered to apply 1100(2.2), (19), 1101(lad) or 1102(14) is disregarded. -/
def nonArmsLengthFor1102_14 (nonArmsLength principalPurpose : Bool) : Bool := nonArmsLength && !principalPurpose

/-- (20.1): an arm's length relationship engineered to qualify property as accelerated, reaccelerated, immediate
expensing or greenhouse property is disregarded. -/
def nonArmsLengthForIncentives (nonArmsLength principalPurpose : Bool) : Bool := nonArmsLength || principalPurpose

/-! ## Non-residential buildings, 1104(2), 1100(1)(a.1), (a.2), 1102(23) to (25) -/

structure Building where
  inCanada : Bool := true
  class1 : Bool := true
  acquired : Date
  /-- Used, or acquired for use, by anyone before March 19, 2007. -/
  usedBefore : Bool := false
  nonResidentialUse : Bool := true
  /-- 1101(5b.1): in a class of its own by election. -/
  separateClass : Bool
  /-- Floor space at the end of the year: total, in manufacturing or processing for sale or lease, and
  non-residential. -/
  floorSpace : Nat
  manufacturingSpace : Nat := 0
  nonResidentialSpace : Nat := 0
  deriving Repr, DecidableEq, Inhabited

def Building.eligible (b : Building) : Bool :=
  b.inCanada && b.class1 && !(b.acquired.toDays < (⟨2007, 3, 19⟩ : Date).toDays) && !b.usedBefore &&
    b.nonResidentialUse

/-- (a.1): 6%; (a.2): 2%; in percent. -/
def ratePct (total manufacturing nonResidential : Nat) : Nat :=
  if 10 * manufacturing ≥ 9 * total then 6 else if 10 * nonResidential ≥ 9 * total then 2 else 0

def Building.additionalAllowance (b : Building) (ucc : Cents) : Cents :=
  if b.eligible && b.separateClass then
    ucc * ratePct b.floorSpace b.manufacturingSpace b.nonResidentialSpace / 100
  else 0

/-- (23), (24): an addition or alteration to a building not in a separate class, as a separate building whose floor
space test is applied to it and the building together. -/
structure Addition where
  building : Building
  floorSpace : Nat
  manufacturingSpace : Nat := 0
  nonResidentialSpace : Nat := 0
  deriving Repr, DecidableEq, Inhabited

def Addition.separateBuilding (a : Addition) : Bool := !a.building.separateClass

def Addition.additionalAllowance (a : Addition) (ucc : Cents) : Cents :=
  if a.separateBuilding && a.building.eligible then
    ucc * ratePct (a.floorSpace + a.building.floorSpace) (a.manufacturingSpace + a.building.manufacturingSpace)
      (a.nonResidentialSpace + a.building.nonResidentialSpace) / 100
  else 0

/-- (25): the cost of a building under construction on March 19, 2007 incurred before then, deemed incurred on it. -/
def costDate (incurred : Date) (elected : Bool) : Date :=
  if !elected && incurred.toDays < (⟨2007, 3, 19⟩ : Date).toDays then ⟨2007, 3, 19⟩ else incurred

/-! ## Truths -/

theorem land_out (p : Property) (h : p.land = true) : p.inClass = false := by
  simp [Property.inClass, Property.reasons, h]

theorem canadian_work_in (c : Cents) : (Art.work c true).caught = false := by simp [Art.caught]

theorem built_is_building : leasehold .built = .building := rfl

theorem no_allowance_shared (b : Building) (u : Cents) (h : b.separateClass = false) :
    b.additionalAllowance u = 0 := by
  simp [Building.additionalAllowance, h]

theorem rate_le (t m n : Nat) : ratePct t m n ≤ 6 := by
  unfold ratePct; split
  · exact Nat.le_refl _
  · split <;> decide

def explain (p : Property) : Finding :=
  let what := if p.inClass then "in a class" else s!"not in any class ({p.reasons.length} reasons)"
  ⟨p.inClass, [⟨s!"{p.description}: {what}.", "ITR 1102(1), (1a), (2)"⟩], []⟩

end Canteen.ITA.PropertyInClasses
