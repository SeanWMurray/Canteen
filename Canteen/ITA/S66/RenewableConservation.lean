import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Regulations 1219 and 8200.1, paragraph (g.1) of "Canadian exploration expense": Canadian renewable and conservation
# expense

*Income Tax Regulations* and *Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-1219-8200.1.txt`,
and the definition in `statute/ITA-66-15-66.1-6-66.2-5-66.4-5-kinds.txt`):

**66.1(6) "Canadian exploration expense" (g.1)** includes any Canadian renewable and conservation expense (CRCE) the
taxpayer incurs, so it goes into the cumulative CEE pool, is deductible in full (66.1(3)) and can be renounced to
flow-through shareholders.

**Regulation 1219(1)** CRCE is an expense incurred and payable to an arm's length person or partnership in developing a
project for which at least 50% of the capital cost of the depreciable property to be used can reasonably be expected to
be in Class 43.1 or 43.2 (Regulation 8200.1: prescribed energy conservation property), including (a) a service
connection for transmitting electricity to a purchaser (not to acquire the taxpayer's property), (b) a temporary access
road, (c) a right of access before the first Class 43.1 or 43.2 property is used, (d) clearing land, (e) process
engineering, (f) drilling or completing a well (not for underground piping, and not one under (h)), (g) a test wind
turbine, and (h) for a project at least half geothermal ((d)(vii) of Class 43.1), drilling a well or determining the
resource. **(2)** It excludes interest and financing (20(1)(c) to (e.1)), land (except under (1)(b) to (d)), grading and
landscaping (except (1)(b)), amounts payable to non-residents (except (1)(g)), amounts in the cost of depreciable
property or Class 14.1 property (except as (1) allows), inventory, SR&ED, Canadian development or oil and gas property
expense, anything for a project after its first Class 43.1 or 43.2 property is used, administration, and
construction-period soft costs (except as (1) allows). **(3)** A test wind turbine is one the Minister (consulting
Natural Resources Canada) determines is installed in the taxpayer's wind farm, with test turbines producing no more
than one third of planned capacity (where capacity is limited and no more than 6 MW) or 20%, with its own
interconnection, mainly to test the wind, and with no other turbine within 1,500 metres (until tested for 120 days).
**(4)** A wind turbine is CRCE only as a test turbine. **(5)** A geothermal expense under (1)(h) is excluded while the
taxpayer is not complying with environmental laws.

The project's expected Class 43.1 or 43.2 share, the kind of expense, the exclusions, the turbine facts and the
Minister's determinations are given.
-/

namespace Canteen.ITA.RenewableConservation

/-- The project. -/
structure Project where
  /-- Capital cost of the depreciable property expected to be used, and the part expected in Class 43.1 or 43.2. -/
  expectedCost : Cents
  expectedClean : Cents
  /-- The part described in subparagraph (d)(vii) of Class 43.1 (geothermal). -/
  expectedGeothermal : Cents := 0
  /-- (5)(b): in compliance with all Canadian environmental laws. -/
  environmentalCompliance : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- (1): at least 50% of the expected capital cost is Class 43.1 or 43.2 property. -/
def Project.qualifies (p : Project) : Bool := p.expectedCost > 0 && 2 * p.expectedClean ≥ p.expectedCost

/-- (1)(h): at least 50% is geothermal. -/
def Project.geothermal (p : Project) : Bool := p.expectedCost > 0 && 2 * p.expectedGeothermal ≥ p.expectedCost

/-- (3): a test wind turbine. -/
structure Turbine where
  /-- Output of all the project's test turbines, and the planned nameplate capacity, in kilowatts. -/
  testOutputKw : Nat
  plannedKw : Nat
  /-- (a)(i)(A): Natural Resources Canada finds the capacity limited for engineering or scientific reasons. -/
  limitedCapacity : Bool := false
  /-- (b), (c): it shares no interconnection with another project (or has the off-grid connection (c) describes). -/
  ownInterconnection : Bool := true
  /-- (d): installed mainly to test the wind at the place. -/
  testPurpose : Bool := true
  /-- (e), (f): no other turbine within 1,500 metres (before 120 days of testing). -/
  spacing : Bool := true
  /-- The Minister's determination, consulting the Minister of Natural Resources. -/
  determined : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- (3)(a): one third of planned capacity where it is limited and no more than 6 MW, otherwise 20%. -/
def Turbine.capacityOk (t : Turbine) : Bool :=
  if t.limitedCapacity && t.plannedKw ≤ 6000 then 3 * t.testOutputKw ≤ t.plannedKw else 5 * t.testOutputKw ≤ t.plannedKw

def Turbine.isTest (t : Turbine) : Bool :=
  t.capacityOk && t.ownInterconnection && t.testPurpose && t.spacing && t.determined

/-- The kinds of expense (1) lists, and the general development expense. -/
inductive Kind where
  | development
  /-- (a): not to acquire the taxpayer's property. -/
  | serviceConnection
  | accessRoad
  /-- (c): before the first Class 43.1 or 43.2 property is used. -/
  | accessRight
  | clearing
  | processEngineering
  /-- (f): not a well for underground piping. -/
  | well (forPiping : Bool)
  | windTurbine (t : Turbine)
  /-- (h): a well, or determining the geothermal resource. -/
  | geothermal
  deriving Repr, DecidableEq, Inhabited

/-- (2): the reasons an expense is excluded. -/
inductive Exclusion where
  | financing | land | grading | nonResidentPayee | depreciableCost | class14_1Cost | inventory | research
  | developmentOrOilGas | afterFirstUse | administration | constructionSoftCost
  deriving Repr, DecidableEq, Inhabited

/-- Which exclusions a kind of expense overrides ((2)(b)(i), (ii), (iii), (iv), (v), (xi)). -/
def Kind.overrides : Kind → Exclusion → Bool
  | .accessRoad, e => e ∈ [.land, .grading, .depreciableCost, .class14_1Cost, .constructionSoftCost]
  | .accessRight, e => e ∈ [.land, .class14_1Cost]
  | .clearing, e => e ∈ [.land, .depreciableCost, .class14_1Cost]
  | .serviceConnection, e => e ∈ [.class14_1Cost]
  | .processEngineering, e => e ∈ [.depreciableCost, .class14_1Cost]
  | .well _, e => e ∈ [.depreciableCost, .constructionSoftCost]
  | .windTurbine _, e => e ∈ [.nonResidentPayee, .depreciableCost, .constructionSoftCost]
  | .geothermal, e => e ∈ [.depreciableCost, .class14_1Cost, .constructionSoftCost]
  | .development, _ => false

structure Expense where
  amount : Cents
  kind : Kind
  /-- Payable to an arm's length person or partnership. -/
  armsLength : Bool := true
  exclusions : List Exclusion := []
  deriving Repr, DecidableEq, Inhabited

/-- (1), (4): the kind of expense is one (1) describes, for this project. -/
def kindOk (p : Project) : Kind → Bool
  | .well forPiping => !forPiping
  | .windTurbine t => t.isTest
  | .geothermal => p.geothermal && p.environmentalCompliance
  | _ => true

/-- (2): an exclusion that applies (one the kind does not override). -/
def excluded (x : Expense) : Bool := x.exclusions.any (fun e => !x.kind.overrides e)

/-- Regulation 1219: the expense is a Canadian renewable and conservation expense. -/
def isCrce (p : Project) (x : Expense) : Bool := p.qualifies && x.armsLength && kindOk p x.kind && !excluded x

/-- 66.1(6) CEE (g.1): the CRCE added to Canadian exploration expense. -/
def ceeAddition (p : Project) (xs : List Expense) : Cents := ((xs.filter (isCrce p)).map (·.amount)).sum

def explain (p : Project) (x : Expense) : Finding :=
  let c := formatCents
  ⟨isCrce p x, [
    ⟨s!"{c p.expectedClean} of the {c p.expectedCost} expected capital cost is Class 43.1 or 43.2 property: " ++
      (if p.qualifies then "at least half." else "less than half."), "ITR 1219(1); 8200.1"⟩,
    if isCrce p x then ⟨s!"The {c x.amount} expense is CRCE, and so Canadian exploration expense.", "ITR 1219(1); ITA 66.1(6) CEE (g.1)"⟩
    else ⟨s!"The {c x.amount} expense is not CRCE.", "ITR 1219(1), (2), (4), (5)"⟩], []⟩

/-! ## Truths -/

/-- (1): nothing is CRCE for a project less than half Class 43.1 or 43.2. -/
theorem needs_clean (p : Project) (x : Expense) (h : p.qualifies = false) : isCrce p x = false := by
  simp [isCrce, h]

/-- (1): an expense payable to a non-arm's length person is not CRCE. -/
theorem needs_arms_length (p : Project) (x : Expense) (h : x.armsLength = false) : isCrce p x = false := by
  simp [isCrce, h]

/-- (2)(a): financing is never overridden. -/
theorem financing_excluded (p : Project) (x : Expense) (h : Exclusion.financing ∈ x.exclusions) : isCrce p x = false := by
  have : excluded x = true := by
    unfold excluded; rw [List.any_eq_true]; exact ⟨_, h, by cases x.kind <;> simp [Kind.overrides]⟩
  simp [isCrce, this]

/-- (5): a geothermal expense while out of environmental compliance is not CRCE. -/
theorem geothermal_compliance (p : Project) (x : Expense) (hk : x.kind = .geothermal)
    (h : p.environmentalCompliance = false) : isCrce p x = false := by
  simp [isCrce, kindOk, hk, h]

/-- The CEE addition never exceeds the expenses. -/
theorem addition_le (p : Project) : ∀ xs : List Expense, ceeAddition p xs ≤ (xs.map (·.amount)).sum
  | [] => Nat.le_refl _
  | x :: xs => by
    have ih := addition_le p xs
    unfold ceeAddition at *
    by_cases h : isCrce p x = true
    · rw [List.filter_cons_of_pos h]; simp only [List.map_cons, List.sum_cons]; exact Nat.add_le_add_left ih _
    · rw [List.filter_cons_of_neg h]; simp only [List.map_cons, List.sum_cons]; exact Nat.le_trans ih (Nat.le_add_left _ _)

end Canteen.ITA.RenewableConservation
