import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# The mineral exploration tax credits and the pre-production mining credit: 127(9) "investment tax credit" (a.2),
# (a.21), (a.3)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127-9-mining-expenditures.txt`;
"investment tax credit" in `statute/ITA-127-5-9-itc.txt` and "specified percentage" in
`statute/ITA-127-9-atlantic-apprenticeship.txt`):

**127(9) "investment tax credit"** includes (a.2) for an individual (other than a trust), 15% of its flow-through
mining expenditures for the year; (a.21) for such an individual, 30% of its flow-through critical mineral mining
expenditures; and (a.3) for a taxable Canadian corporation, the specified percentage of each part of its pre-production
mining expenditure.

**"flow-through mining expenditure"** An expense deemed by 66(12.61) (or 66(18)) incurred by the taxpayer in the year
that (a) is a Canadian exploration expense a corporation incurred after March 2025 and before 2028 (including one
deemed by 66(12.66) incurred before 2028) in mining exploration from or above the surface for a mineral resource in (a)
or (d) of the 248(1) definition; (b) falls in 66.1(6)(f) but is not for trenching for, digging test pits for, or
preliminary sampling (other than specified sampling); (c) is renounced under 66(12.6) to it (or its partnership) under
an agreement made after March 2025 and before April 2027; (d) was not renounced to the corporation, unless under such an
agreement; and (e) was not counted for (a.21) with a 127(5) deduction sought. **"flow-through critical mineral mining
expenditure"** The same for exploration primarily targeting critical minerals, incurred after April 7, 2022, under an
agreement made from April 8, 2022 to March 31, 2027, certified by a qualified professional engineer or geoscientist
(acting reasonably, within 12 months before the agreement) to follow a plan primarily targeting critical minerals, and
not counted for (a.2). **"critical mineral"** bismuth, cesium, chromium, cobalt, copper, fluorspar, gallium, germanium,
graphite, indium, lithium, magnesium, manganese, molybdenum, nickel, niobium, phosphate, platinum group metals, rare
earth elements, scandium, tantalum, tellurium, tin, titanium, tungsten, uranium, vanadium and zinc.

**"pre-production mining expenditure"** A taxable Canadian corporation's expenditures after 2002 that are Canadian
exploration expenses (a)(i) under 66.1(6)(f), or (ii) under (g), (g.3) or (g.4) and not (f), for a diamond, base or
precious metal deposit (or an industrial mineral refined into one), (b) not renounced to it (unless it was a
principal-business corporation, read without the oil, gas, pipeline and clean energy paragraphs, and the renouncer's
sole shareholder) and not a partnership share (unless every member would be such a corporation and it is not a
specified member). **"specified percentage"** (j) for (a)(i): 10% before 2013, 5% in 2013, nil after; (k) for (a)(ii):
10% before 2014, and before 2016 if under a written agreement, or for a mine whose construction or engineering and
design began, before March 29, 2012; otherwise 7% in 2014, 5% (for (g.4) expenses) or 4% in 2015, and nil after.

The expense's facts, dates and the renunciation agreement are given. Percentages are rounded down to the cent.
-/

namespace Canteen.ITA.MiningExplorationCredits

open Canteen

def onOrBefore (d cutoff : Date) : Bool := decide (d.toDays ≤ cutoff.toDays)
def between (d first last : Date) : Bool := decide (first.toDays ≤ d.toDays) && onOrBefore d last

inductive Mineral where
  | bismuth | cesium | chromium | cobalt | copper | fluorspar | gallium | germanium | graphite | indium | lithium
  | magnesium | manganese | molybdenum | nickel | niobium | phosphate | platinumGroup | rareEarth | scandium
  | tantalum | tellurium | tin | titanium | tungsten | uranium | vanadium | zinc
  | gold | silver | iron | diamond | potash | other
  deriving Repr, DecidableEq, Inhabited

def Mineral.critical : Mineral → Bool
  | .gold | .silver | .iron | .diamond | .potash | .other => false
  | _ => true

/-! ## Flow-through expenditures, for individuals -/

structure FlowThrough where
  amount : Cents
  /-- When the corporation incurred it (or 66(12.66) deems it incurred). -/
  incurred : Date
  /-- (a): mining exploration from or above the surface, for a mineral resource in (a) or (d) of 248(1). -/
  surfaceExploration : Bool := true
  qualifyingResource : Bool := true
  /-- (b): a 66.1(6)(f) expense, and not for trenching for, digging test pits for, or preliminary sampling (other than
  specified sampling). -/
  paragraphF : Bool := true
  excludedSampling : Bool := false
  /-- (c): the date of the agreement under which it is renounced to the individual (or its partnership). -/
  agreement : Date
  /-- (d): the date of the agreement under which it was renounced to the corporation, if it was. -/
  renouncedToCorporation : Option Date := none
  /-- Critical minerals: the exploration primarily targets them, and the engineer's or geoscientist's certification
  was made within the 12 months before the agreement, reasonably. -/
  primarilyCritical : Bool := false
  certified : Bool := false
  /-- An individual other than a trust. -/
  individual : Bool := true
  deriving Repr, DecidableEq, Inhabited

def FlowThrough.base (f : FlowThrough) : Bool :=
  f.individual && f.surfaceExploration && f.paragraphF && !f.excludedSampling

/-- "flow-through mining expenditure", (a) to (d). -/
def FlowThrough.mining (f : FlowThrough) : Bool :=
  let window := fun d => between d ⟨2025, 4, 1⟩ ⟨2027, 3, 31⟩
  f.base && f.qualifyingResource && between f.incurred ⟨2025, 4, 1⟩ ⟨2027, 12, 31⟩ && window f.agreement &&
    (f.renouncedToCorporation.map window).getD true

/-- "flow-through critical mineral mining expenditure", (a) to (e). -/
def FlowThrough.critical (f : FlowThrough) : Bool :=
  let window := fun d => between d ⟨2022, 4, 8⟩ ⟨2027, 3, 31⟩
  f.base && f.primarilyCritical && f.certified && between f.incurred ⟨2022, 4, 8⟩ ⟨9999, 12, 31⟩ &&
    window f.agreement && (f.renouncedToCorporation.map window).getD true

/-- (a.2), (a.21): the credit on one expense: 30% if it qualifies for the critical mineral credit, otherwise 15%
(an expense counts for only one). -/
def FlowThrough.credit (f : FlowThrough) : Cents :=
  if f.critical then f.amount * 30 / 100 else if f.mining then f.amount * 15 / 100 else 0

def individualCredit (fs : List FlowThrough) : Cents := (fs.map FlowThrough.credit).sum

/-! ## Pre-production mining expenditures, for corporations -/

inductive Part where
  /-- (a)(i): exploration (66.1(6)(f)). -/
  | exploration
  /-- (a)(ii): bringing a new mine into production ((g), (g.3), (g.4)); `g4` if under (g.4). -/
  | development (g4 : Bool)
  deriving Repr, DecidableEq, Inhabited

structure PreProduction where
  amount : Cents
  incurred : Date
  part : Part
  /-- A diamond, base or precious metal deposit, or an industrial mineral refined into one. -/
  qualifyingDeposit : Bool := true
  /-- (b)(i): renounced to it, and whether it was then a principal-business corporation (narrowly read) and the
  renouncer's sole shareholder. -/
  renounced : Bool := false
  soleShareholderPbc : Bool := false
  /-- (b)(ii): a partnership share, and whether every member would be such a corporation and it is not a specified
  member. -/
  partnershipShare : Bool := false
  partnershipQualifies : Bool := false
  /-- (k)(ii): under a written agreement, or for a mine whose construction or engineering began, before March 29,
  2012. -/
  grandfathered : Bool := false
  deriving Repr, DecidableEq, Inhabited

def PreProduction.qualifies (p : PreProduction) : Bool :=
  decide ((⟨2002, 12, 31⟩ : Date).toDays < p.incurred.toDays) && p.qualifyingDeposit &&
    (!p.renounced || p.soleShareholderPbc) && (!p.partnershipShare || p.partnershipQualifies)

/-- (j), (k): the specified percentage. -/
def PreProduction.percent (p : PreProduction) : Nat :=
  let y := p.incurred.year
  match p.part with
  | .exploration => if y < 2013 then 10 else if y = 2013 then 5 else 0
  | .development g4 =>
    if y < 2014 then 10
    else if y < 2016 && p.grandfathered then 10
    else if y = 2014 then 7
    else if y = 2015 then (if g4 then 5 else 4)
    else 0

def PreProduction.credit (p : PreProduction) : Cents := if p.qualifies then p.amount * p.percent / 100 else 0

def corporateCredit (ps : List PreProduction) : Cents := (ps.map PreProduction.credit).sum

/-! ## Truths -/

theorem credit_le (f : FlowThrough) : f.credit ≤ f.amount * 30 / 100 := by
  unfold FlowThrough.credit; split
  · exact Nat.le_refl _
  · split
    · exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (by decide))
    · exact Nat.zero_le _

theorem trust_nothing (f : FlowThrough) (h : f.individual = false) : f.credit = 0 := by
  simp [FlowThrough.credit, FlowThrough.critical, FlowThrough.mining, FlowThrough.base, h]

theorem late_nothing (p : PreProduction) (h : 2016 ≤ p.incurred.year) : p.percent = 0 := by
  have a : ¬ p.incurred.year < 2013 := by omega
  have b : p.incurred.year ≠ 2013 := by omega
  have c : ¬ p.incurred.year < 2014 := by omega
  have d : ¬ p.incurred.year < 2016 := by omega
  have e : p.incurred.year ≠ 2014 := by omega
  have f : p.incurred.year ≠ 2015 := by omega
  unfold PreProduction.percent
  rcases hpart : p.part with _ | g4
  · simp [a, b]
  · simp [c, d, e, f]

def explain (fs : List FlowThrough) : Finding :=
  ⟨decide (0 < individualCredit fs),
    [⟨s!"Mineral exploration tax credits: {formatCents (individualCredit fs)}.", "ITA 127(9) (a.2), (a.21)"⟩], []⟩

end Canteen.ITA.MiningExplorationCredits
