import Canteen.ITA.S127_48.CleanHydrogen

/-!
# Section 127.48, the rest: filing, carbon intensity modelling, revised plans, capital cost, partnerships, the
tolerance, recapture on disposition and project transfers

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127.48-4-32.txt`):

**127.48(4)** No credit unless the form is filed by the later of December 31, 2026 and one year after the filing-due
date (and none until filed). **(5)** Property is acquired when it becomes available for use. **(6)** Carbon intensity
uses the Fuel LCA Model at the latest plan (or a later version elected): electricity from the taxpayer's own eligible
generation, on-site or backup equipment, an eligible power purchase agreement (prorated by its years in the first 20)
or the provincial grid (net of electricity sent back); own generation and power purchase agreements are consumed first,
in that order; any other generation source, any other heat source, or disposing of the environmental attributes of the
electricity or renewable hydrocarbons deems the intensity above 4.5. **(7), (8)** A material design change, a missed
engineering filing, a pathway change, an expected increase over 0.5, or a power purchase agreement not executed, changed
or ended before the compliance period requires a revised plan within 180 days: confirmed, the credit is redetermined on
its intensity (and (18) applies as if the period ended then); not confirmed within a year, or not filed in time (until
filed), the project is disqualified with intensity above 4.5 and (18) applies. **(9)** Project groupings, plans and
engineering designs.

**(10)** Capital cost excludes amounts already credited under this or another clean economy credit, section 21
interest, and preliminary work; is reduced by assistance received or expected; for shared equipment is the share of
energy, transmission, distribution or water expected to serve the project over its first 20 years; and is split between
hydrogen and ammonia by expected use. **(11)** Assistance repaid or no longer expected is the cost of a new property
then. **(13)** Cost unpaid 180 days after year-end counts only when paid. **(12)** A member adds its share of a
partnership's credit. **(13.1)** Property acquired before plans were accepted counts once the project qualifies.
**(14)** No credit for tax shelter investments. **(15), (16.1)** Annual forms; one filer's full filing counts for all.

**(19), (20)** No (18) recovery where the average actual intensity is within 0.5 of expected. **(21), (22)** Property
acquired in the last 20 calendar years and converted, exported or disposed of: add (A − B) × C / D to tax: A the credit,
B (18) amounts already paid on it, C the proceeds (arm's length) or fair market value, up to D, its capital cost.
**(23)** On a joint election on a sale of all or substantially all of a project to another taxable Canadian corporation,
the purchaser steps into the vendor's shoes and the vendor has no recapture. **(24)** Recapture is reported.
**(25) to (28.1)** A partnership's recapture is computed as a corporation's; members add their shares (or a corporate
member elects to take it all); the rest is joint and several, limited for a former member to the credits it received
through the partnership. **(29)** Interest on (18) amounts runs from the credit year's balance-due day. **(30)** For
property acquired after the compliance period, the expected intensity is at least the average actual.

Intensities are in hundredths (4.5 = 450); energy quantities, days and amounts are given.
-/

namespace Canteen.ITA.HydrogenRules

open CleanHydrogen

/-! ## Filing and acquisition, (4), (5) -/

/-- (4): the form is on time (days numbered alike). -/
def formTimely (filed filingDue dec2026 : Nat) : Bool := decide (filed ≤ max dec2026 (filingDue + 365))

/-- (5): the deemed acquisition time. -/
def acquiredAt (acquired available : Nat) : Nat := max acquired available

/-! ## Carbon intensity, (6) -/

/-- (6)(e)(i)(D), (h), (i)(iii): the triggers that deem the intensity above 4.5. -/
structure Triggers where
  otherGeneration : Bool := false
  attributesDisposed : Bool := false
  otherHeat : Bool := false
  deriving Repr, DecidableEq

/-- The intensity used: the modelled one, or 4.51 where a trigger applies. -/
def intensity (modelled : Nat) (t : Triggers) : Nat :=
  if t.otherGeneration || t.attributesDisposed || t.otherHeat then max modelled 451 else modelled

/-- (6)(f): electricity consumed, sourced first from own generation, then power purchase agreements, then the grid. -/
def electricityMix (consumed own ppa : Nat) : Nat × Nat × Nat :=
  let o := min consumed own
  let p := min (consumed - o) ppa
  (o, p, consumed - o - p)

/-- (6)(e)(ii)(B), (g)(i)(B): a contribution counted for its years in the first 20. -/
def prorated20 (contribution years : Nat) : Nat := contribution * min years 20 / 20

private theorem mix_sum (c o p : Nat) : min c o + min (c - min c o) p + (c - min c o - min (c - min c o) p) = c := by
  omega

theorem mix_total (c o p : Nat) :
    (electricityMix c o p).1 + (electricityMix c o p).2.1 + (electricityMix c o p).2.2 = c := mix_sum c o p

/-! ## Revised plans, (7), (8) -/

inductive Revision where
  | confirmed (newIntensity : Nat)
  /-- Filed, not confirmed within a year. -/
  | unconfirmed
  /-- Not filed within 180 days (and not since). -/
  | notFiled
  deriving Repr, DecidableEq

/-- (8): the expected intensity afterwards, and whether the project still qualifies. -/
def revised (r : Revision) : Nat × Bool :=
  match r with
  | .confirmed i => (i, true)
  | .unconfirmed | .notFiled => (451, false)

/-! ## Capital cost, (10), (11), (13) -/

structure Cost where
  cost : Cents
  /-- (10)(a): already credited under this or another clean economy credit, or section 21 interest. -/
  excluded : Cents := 0
  /-- (10)(c): assistance received or expected. -/
  assistance : Cents := 0
  /-- (10)(e): preliminary work. -/
  preliminary : Cents := 0
  /-- (13): unpaid 180 days after year-end. -/
  unpaid : Cents := 0
  /-- (10)(f): the project's share of the equipment's expected output over 20 years (out of `totalUse`). -/
  projectUse : Nat := 1
  totalUse : Nat := 1
  /-- (10)(g): the hydrogen share of expected use, in percent (the rest is ammonia). -/
  hydrogenPct : Nat := 100
  deriving Repr, DecidableEq

def Cost.net (c : Cost) : Cents := c.cost - c.excluded - c.assistance - c.preliminary - c.unpaid

def Cost.shared (c : Cost) : Cents :=
  if c.totalUse = 0 then 0 else c.net * min c.projectUse c.totalUse / c.totalUse

/-- (10)(g): the hydrogen and ammonia capital cost amounts. -/
def Cost.split (c : Cost) : Cents × Cents :=
  let h := c.shared * min c.hydrogenPct 100 / 100
  (h, c.shared - h)

private theorem frac_le (c u t : Nat) : c * min u t / t ≤ c :=
  Nat.div_le_of_le_mul (by rw [Nat.mul_comm t c]; exact Nat.mul_le_mul_left c (Nat.min_le_right u t))

theorem shared_le (c : Cost) : c.shared ≤ c.cost := by
  unfold Cost.shared; split
  · exact Nat.zero_le _
  · exact Nat.le_trans (frac_le _ _ _) (by unfold Cost.net; omega)

/-- (11), (13): a later amount (assistance repaid, cost paid) is the cost of a new property, unless the original has
been converted, exported or disposed of. -/
def laterCost (amount : Cents) (originalGone : Bool) : Cents := if originalGone then 0 else amount

/-! ## Partnerships and shelters, (12), (14) -/

def memberShare (partnershipCredit share total : Cents) : Cents :=
  if total = 0 then 0 else partnershipCredit * min share total / total

def creditAllowed (taxShelter : Bool) (credit : Cents) : Cents := if taxShelter then 0 else credit

/-! ## The tolerance and the expected intensity, (20), (30) -/

/-- (20): the (18) recovery, nil within 0.5. -/
def recovery (p : Property) (actual : Nat) : Cents := if actual ≤ p.intensity + 50 then 0 else p.recovery actual

theorem within_tolerance (p : Property) (a : Nat) (h : a ≤ p.intensity + 50) : recovery p a = 0 := by
  simp [recovery, h]

/-- (30): the expected intensity for property acquired after the compliance period. -/
def laterExpected (expected averageActual : Nat) : Nat := max expected averageActual

/-! ## Recapture, (21) to (23) -/

structure Disposal where
  /-- A: the credit on the property. -/
  credit : Cents
  /-- B: (18) amounts already paid on it. -/
  recovered : Cents := 0
  /-- D: the capital cost on which the credit was deducted. -/
  capitalCost : Cents
  armsLength : Bool
  proceeds : Cents
  fairMarketValue : Cents
  /-- (21)(a): acquired in the year or the 20 preceding calendar years. -/
  within20 : Bool := true
  /-- (23): a joint election on a sale of the project. -/
  projectElection : Bool := false
  deriving Repr, DecidableEq

def Disposal.c (d : Disposal) : Cents := min (if d.armsLength then d.proceeds else d.fairMarketValue) d.capitalCost

/-- (22): the recapture. -/
def Disposal.recapture (d : Disposal) : Cents :=
  if !d.within20 || d.projectElection || d.capitalCost = 0 then 0 else (d.credit - d.recovered) * d.c / d.capitalCost

private theorem prop_le (a c d : Nat) (h : c ≤ d) : a * c / d ≤ a := by
  rcases Nat.eq_zero_or_pos d with hd | hd
  · simp [hd]
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm d a]; exact Nat.mul_le_mul_left a h)

theorem recapture_le (d : Disposal) : d.recapture ≤ d.credit - d.recovered := by
  unfold Disposal.recapture; split
  · exact Nat.zero_le _
  · exact prop_le _ _ _ (Nat.min_le_right _ _)

/-- A sale for at least the capital cost recaptures all of the unrecovered credit. -/
theorem full_recapture (d : Disposal) (h1 : d.within20 = true) (h2 : d.projectElection = false)
    (hd : d.capitalCost ≠ 0) (hc : d.c = d.capitalCost) : d.recapture = d.credit - d.recovered := by
  simp [Disposal.recapture, h1, h2, hd, hc, Nat.mul_div_cancel _ (Nat.pos_of_ne_zero hd)]

/-! ## Partnership recapture, (25) to (28.1) -/

/-- (28.1): a former member's joint liability is limited to the credits it received through the partnership. -/
def formerMemberLimit (unpaid creditsReceived : Cents) : Cents := min unpaid creditsReceived

def explain (d : Disposal) : Finding :=
  ⟨decide (0 < d.recapture),
    [⟨s!"A − B: {formatCents (d.credit - d.recovered)}; C {formatCents d.c} of D {formatCents d.capitalCost}.", "ITA 127.48(22)"⟩,
     ⟨s!"Within 20 years: {d.within20}; project election: {d.projectElection}.", "ITA 127.48(21), (23)"⟩], []⟩

end Canteen.ITA.HydrogenRules
