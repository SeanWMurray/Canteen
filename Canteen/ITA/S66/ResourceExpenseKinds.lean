import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Which resource expense an expense is: Canadian exploration, development and oil and gas property expenses, Canadian
# resource property and principal-business corporations: 66.1(6), 66.2(5), 66.4(5), 66(15)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-66-15-66.1-6-66.2-5-66.4-5-kinds.txt`):

**66.1(6) "Canadian exploration expense"** (a) Expenses (other than drilling or completing an oil or gas well, its
access road or site) to determine the existence, location, extent or quality of an accumulation of petroleum or natural
gas in Canada, including geological, geophysical, geochemical and environmental studies and community consultations;
(b) such expenses after March 1985 to bring an accumulation into production before production in reasonable commercial
quantities, including clearing, stripping and sinking a shaft; (d) after March 1987, the year's expenses of drilling or
completing an oil or gas well (with its road and site) where (i) it discovered a new reservoir (before 2019, or 2021
under a written commitment before March 22, 2017), (ii) it is abandoned within the year or six months after without
producing (other than for specified purposes: testing, burning gas to protect the environment), (iii) its 24 months from
completion end in the year without production, the expense being in that period and year, or (iv) the Minister of
Natural Resources certified, within six months of the year drilling began, that it will cost over $5,000,000 and not
produce within 24 months; (f) expenses (other than well drilling) to determine the existence, location, extent or
quality of a mineral resource in Canada, including prospecting, surveys, drilling, trenching, test pits, sampling,
environmental studies and community consultations, but not (v) development expenses, (v.1) prospecting, drilling and
trenching expenses before a new mine produces, up to the revenue they bring before then, or (vi) expenses related to a
producing mine or its extension; (g) from November 17, 1978 to March 20, 2013, expenses to bring a new mine (other than
bituminous sands or oil shale) into production, before it produces in reasonable commercial quantities, less (as for
(v.1)) pre-production revenue, (g.3) until 2017 under a written agreement, or for a mine whose construction or
engineering and design began, before March 21, 2013, and (g.4) otherwise 100% before 2015, 80% in 2015, 60% in 2016 and
30% in 2017; (g.1) Canadian renewable and conservation expenses; (g.2) after March 21, 2011, specified (completion
projects, before 2015) and eligible (100% before 2013, 80% in 2013, 60% in 2014, 30% in 2015) oil sands mine development
expenses; and (h) a member's share of a partnership's. Not (j) consideration for shares, (k.1), (l) the capital cost of
depreciable property, or (m), (n) enhanced recovery expenditures.

**66.2(5) "Canadian development expense"** (a) Drilling or converting a well for disposing of waste liquids, for
injection or for monitoring, drilling for water or gas for injection, and drilling or completing an oil or gas well
(with its road and site) that was not a Canadian exploration expense; (b) drilling or recompleting a well after it
began producing; (c.1) bringing a bituminous sands or oil shale mine into production, and (c.2) after March 20, 2013 a
new mine of another kind (including a lithium brine well), so far as not a Canadian exploration expense; (d) after 1987
sinking, excavating or extending a mine shaft, main haulage way or similar underground work, or drilling a lithium brine
well, after the mine came into production (not depreciable property); (e) the cost of a Canadian resource property in
(b), (e) or (f) of that definition; and (f) a member's share of a partnership's, unless it elects within six months.
**66.4(5) "Canadian oil and gas property expense"** (a) the cost of a Canadian resource property in (a), (c) or (d) of
that definition (or a Saskatchewan net royalty payment), and (b) a member's share of a partnership's, unless it elects.

**66(15) "Canadian resource property"** (a) a right to explore for, drill for or take petroleum or natural gas in
Canada; (b) a right to store them underground, or to prospect, explore, drill or mine for minerals (other than in
bituminous sands or oil shale); (c) an oil or gas well, or land whose principal value depends on its hydrocarbon
content (not depreciable property); (d), (e) a royalty on production from a well, accumulation or mineral resource whose
payer has an interest in it, 90% or more being payable out of production; (f) land whose principal value depends on its
mineral content (not bituminous sands or oil shale); and (g), (h) rights and interests in those (not as a beneficiary or
partner). **"foreign resource property"** The same outside Canada. **"principal-business corporation"** One whose
principal business is any combination of producing, refining or marketing oil and gas, exploring or drilling for them,
mining or exploring for minerals, processing ores, processing or marketing the metals and minerals (including its own),
fabricating metals, operating an oil or gas pipeline, producing, marketing or manufacturing with calcium chloride,
gypsum, kaolin, lithium, salt or potash, and generating energy or producing fuel with Class 43.1 or 43.2 property or
developing projects at least half of whose property would be; or one with all or substantially all of its assets in
shares and debts of related principal-business corporations.

The activity, its dates, its revenue, and the business lines (in parts per million) are given.
-/

namespace Canteen.ITA.ResourceExpenseKinds

open Canteen

def onOrBefore (d cutoff : Date) : Bool := decide (d.toDays ≤ cutoff.toDays)

/-! ## Canadian resource property -/

inductive Right where
  /-- (a): to explore for, drill for or take petroleum or natural gas. -/
  | oilGas
  /-- (b)(i): to store them underground. -/
  | storage
  /-- (b)(ii): to prospect, explore, drill or mine for minerals. -/
  | minerals
  deriving Repr, DecidableEq, Inhabited

inductive Property where
  | right (r : Right)
  /-- (c): an oil or gas well. -/
  | well
  /-- (c), (f): land whose principal value depends on its hydrocarbon or its mineral content. -/
  | land (hydrocarbon : Bool)
  /-- (d), (e): a royalty on production from a well or accumulation, or a mineral resource. -/
  | royalty (hydrocarbon : Bool)
  deriving Repr, DecidableEq, Inhabited

structure Holding where
  property : Property
  inCanada : Bool := true
  /-- A bituminous sands or oil shale deposit (taking it out of (b)(ii), (e) and (f)). -/
  bituminous : Bool := false
  depreciable : Bool := false
  /-- (d), (e): the payer has an interest in the source, and 90% or more is payable out of its production. -/
  payerInterest : Bool := true
  payableFromProduction : Bool := true
  /-- (g), (h): held only because the taxpayer is a beneficiary or partner. -/
  throughTrustOrPartnership : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- The paragraph of "Canadian resource property" (or "foreign resource property") it falls in. -/
inductive Paragraph where
  | a | b | c | d | e | f
  deriving Repr, DecidableEq, Inhabited

def Holding.paragraph (h : Holding) : Option Paragraph :=
  if h.throughTrustOrPartnership then none
  else match h.property with
    | .right .oilGas => some .a
    | .right .storage => some .b
    | .right .minerals => if h.bituminous then none else some .b
    | .well => if h.depreciable then none else some .c
    | .land true => if h.depreciable then none else some .c
    | .land false => if h.depreciable || h.bituminous then none else some .f
    | .royalty hc =>
      if !(h.payerInterest && h.payableFromProduction) then none
      else if hc then some .d else if h.bituminous then none else some .e

def Holding.canadian (h : Holding) : Bool := h.inCanada && h.paragraph.isSome
def Holding.foreign (h : Holding) : Bool := !h.inCanada && h.paragraph.isSome

/-! ## The expense -/

/-- 66.1(6)(d): what happened to a well drilled after March 1987. -/
structure Well where
  /-- (i): it discovered a reservoir no one had found, before six months after the year end; and whether under a written
  commitment made before March 22, 2017. -/
  discovery : Bool := false
  commitmentBefore2017 : Bool := false
  /-- (ii): abandoned in the year or six months after without producing other than for specified purposes. -/
  abandoned : Bool := false
  /-- (iii): its 24 months from completion end in the year, the expense falls in that period and year, and it has not
  produced other than for specified purposes. -/
  twentyFourMonths : Bool := false
  /-- (iv): the Minister of Natural Resources' certificate (over $5,000,000, no production within 24 months). -/
  certified : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- How the new mine stood for (g.3). -/
structure MineStart where
  writtenAgreement : Bool := false
  constructionStarted : Bool := false
  engineeringStarted : Bool := false
  deriving Repr, DecidableEq, Inhabited

def MineStart.grandfathered (m : MineStart) : Bool :=
  m.writtenAgreement || m.constructionStarted || m.engineeringStarted

inductive Activity where
  /-- (a): determining an oil and gas accumulation's existence, location, extent or quality. -/
  | oilGasExploration
  /-- (b): bringing an oil or gas accumulation into production (not by wells), before commercial production. -/
  | oilGasPreProduction
  /-- (d), 66.2(5)(a)(ii): drilling or completing an oil or gas well, its road and site. -/
  | wellDrilling (w : Well)
  /-- 66.2(5)(a)(i), (iii) to (v): a disposal, injection, injection-source or monitoring well. -/
  | serviceWell
  /-- 66.2(5)(b): drilling or recompleting a producing well. -/
  | recompletion
  /-- (f): determining a mineral resource's existence, location, extent or quality; `revenueGenerating` for prospecting,
  drilling and trenching before a new mine produces ((v.1)); `producingMine` for work related to a producing mine or
  its extension ((vi)). -/
  | mineralExploration (revenueGenerating producingMine : Bool)
  /-- (g), (g.3), (g.4), 66.2(5)(c.2): bringing a new mine (not bituminous sands or oil shale) into production. -/
  | newMine (start : MineStart)
  /-- (g.2), 66.2(5)(c.1): bringing a bituminous sands or oil shale mine into production; `specified` for completion of
  a specified oil sands mine development project. -/
  | oilSandsMine (specified : Bool)
  /-- 66.2(5)(d): shafts, haulage ways, similar underground works and lithium brine wells, after production began. -/
  | mineShaft
  /-- (g.1). -/
  | renewable
  /-- 66.2(5)(e), 66.4(5)(a): the cost of a resource property. -/
  | property (h : Holding)
  /-- (j), (k.1), (l), (m), (n): share consideration, depreciable property, enhanced recovery: none of the three. -/
  | excluded
  deriving Repr, DecidableEq, Inhabited

structure Expense where
  activity : Activity
  amount : Cents
  incurred : Date
  /-- (v.1), (g): the revenue it brings (or is expected to bring) before the new mine produces. -/
  preProductionRevenue : Cents := 0
  /-- 66.2(5)(f), 66.4(5)(b): a partner's share, and its election out. -/
  partnershipShare : Bool := false
  electedOut : Bool := false
  deriving Repr, DecidableEq, Inhabited

structure Split where
  exploration : Cents := 0
  development : Cents := 0
  oilGasProperty : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Split.total (s : Split) : Cents := s.exploration + s.development + s.oilGasProperty

/-- The phase-out percentage, by year, in hundredths. -/
def phaseOut (pcts : List (Nat × Nat)) (year : Nat) : Nat :=
  match pcts.find? (fun p => year ≤ p.1) with
  | some p => p.2
  | none => 0

/-- (g.4) B: 100% before 2015, 80%, 60%, 30%; eligible oil sands B: 100% before 2013, 80%, 60%, 30%. -/
def g4Pct (year : Nat) : Nat := phaseOut [(2014, 100), (2015, 80), (2016, 60), (2017, 30)] year
def oilSandsPct (year : Nat) : Nat := phaseOut [(2012, 100), (2013, 80), (2014, 60), (2015, 30)] year

/-- An amount split between exploration (the given percentage) and development. -/
def splitPct (amount : Cents) (pct : Nat) : Split :=
  let e := amount * pct / 100
  { exploration := e, development := amount - e }

/-- (d): whether the well's expense is a Canadian exploration expense. -/
def Well.exploration (w : Well) (d : Date) : Bool :=
  let discoveryOk := w.discovery &&
    (if w.commitmentBefore2017 then onOrBefore d ⟨2020, 12, 31⟩ else onOrBefore d ⟨2018, 12, 31⟩)
  discoveryOk || w.abandoned || w.twentyFourMonths || w.certified

def Expense.classify (e : Expense) : Split :=
  let net := e.amount - min e.amount e.preProductionRevenue
  match e.activity with
  | .oilGasExploration | .renewable => { exploration := e.amount }
  | .oilGasPreProduction => if onOrBefore e.incurred ⟨1985, 3, 31⟩ then {} else { exploration := e.amount }
  | .wellDrilling w =>
    if onOrBefore e.incurred ⟨1987, 3, 31⟩ then {}
    else if w.exploration e.incurred then { exploration := e.amount } else { development := e.amount }
  | .serviceWell | .recompletion => { development := e.amount }
  | .mineralExploration revenue producing =>
    if producing then {} else { exploration := if revenue then net else e.amount }
  | .newMine start =>
    if onOrBefore e.incurred ⟨2013, 3, 20⟩ then { exploration := net }
    else if start.grandfathered && onOrBefore e.incurred ⟨2016, 12, 31⟩ then { exploration := net }
    else splitPct net (g4Pct e.incurred.year)
  | .oilSandsMine specified =>
    if onOrBefore e.incurred ⟨2011, 3, 21⟩ then { development := e.amount }
    else if specified && onOrBefore e.incurred ⟨2014, 12, 31⟩ then { exploration := e.amount }
    else splitPct e.amount (oilSandsPct e.incurred.year)
  | .mineShaft => if onOrBefore e.incurred ⟨1987, 12, 31⟩ then {} else { development := e.amount }
  | .property h =>
    if !h.canadian then {}
    else match h.paragraph with
      | some .a | some .c | some .d => { oilGasProperty := e.amount }
      | some _ => { development := e.amount }
      | none => {}
  | .excluded => {}

/-- 66.2(5)(f), 66.4(5)(b): a partner's share of development or oil and gas property expense it elects out of. -/
def Expense.kinds (e : Expense) : Split :=
  let s := e.classify
  if e.partnershipShare && e.electedOut then { s with development := 0, oilGasProperty := 0 } else s

/-! ## Principal-business corporations -/

inductive Line where
  | oilGasProduction | oilGasExploration | mining | oreProcessing | metalsProcessing | fabrication | pipeline
  | industrialMinerals | industrialMineralManufacturing | cleanEnergy | cleanProjects
  | other
  deriving Repr, DecidableEq, Inhabited

def Line.listed : Line → Bool
  | .other => false
  | _ => true

/-- The business lines and their shares (ppm); or a holding corporation's share of assets in shares and debts of
related principal-business corporations. -/
def principalBusiness (lines : List (Line × Nat)) (relatedPbcAssetsPpm : Nat := 0) : Bool :=
  decide (((lines.filter (·.1.listed)).map (·.2)).sum > 500000) || decide (relatedPbcAssetsPpm ≥ 900000)

/-! ## Truths -/

theorem total_split (a p : Nat) (h : p ≤ 100) : (splitPct a p).total = a := by
  simp only [splitPct, Split.total, Nat.add_zero]
  exact Nat.add_sub_of_le (Nat.div_le_of_le_mul (by rw [Nat.mul_comm 100 a]; exact Nat.mul_le_mul_left _ h))

theorem trust_interest_not_property (h : Holding) (ht : h.throughTrustOrPartnership = true) : h.canadian = false := by
  simp [Holding.canadian, Holding.paragraph, ht]

theorem excluded_nothing (a : Cents) (d : Date) : (Expense.mk .excluded a d 0 false false).classify = {} := rfl

def explain (e : Expense) : Finding :=
  let s := e.kinds
  let c := formatCents
  ⟨decide (0 < s.total),
    [⟨s!"Exploration {c s.exploration}, development {c s.development}, oil and gas property {c s.oilGasProperty}.",
      "ITA 66.1(6); 66.2(5); 66.4(5)"⟩], []⟩

end Canteen.ITA.ResourceExpenseKinds
