import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 94.1: offshore investment fund property

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-94.1.txt`):

**94.1(1)** A taxpayer holding a share of, interest in or debt of a non-resident entity (not its controlled foreign
affiliate or a prescribed entity), or a right to acquire one, that derives its value primarily from portfolio investments
(shares, debt, annuities, interests in entities, commodities, real estate, resource properties, foreign currency, or
options on them), where one of the main reasons for holding it, having regard to the entity's nature, the tax on its
income compared with Canadian tax, and how much it distributes, was to benefit from those investments with significantly
less tax than if earned directly, includes in income for the year the excess of (f) the total, for each month end, of the
property's designated cost times 1/12 of the prescribed rate plus 2%, over (g) its income from the property for the year
(other than capital gains).

**94.1(2) "designated cost"** A + B + C + D: the property's cost amount (A); amounts made available to increase its
value beyond the cost increase (B); amounts included under this section in earlier years (C); and the excess of its value
over its cost when acquired (or at the end of 1984) (D).

**94.1(3)** For property held on February 15, 1984 (or a stock dividend on it, or a substitute under an arrangement
then existing), "1984" in B and D reads "1985". B and D are given amounts here, so (3) only changes how they are found.
-/

namespace Canteen.ITA.OffshoreInvestmentFunds

structure Property where
  /-- (1)(a): a share, interest, debt or option of a non-resident entity, not a controlled foreign affiliate and not
  prescribed. -/
  nonResidentEntity : Bool
  controlledForeignAffiliate : Bool := false
  prescribed : Bool := false
  /-- (1)(b): its value derived primarily from portfolio investments. -/
  portfolioValue : Bool
  /-- (1)(c) to (e): one of the main reasons was the tax benefit. -/
  mainReason : Bool
  deriving Repr

def Property.applies (p : Property) : Bool :=
  p.nonResidentEntity && !p.controlledForeignAffiliate && !p.prescribed && p.portfolioValue && p.mainReason

structure Month where
  /-- A + B + D at the end of the month (C comes from earlier inclusions). -/
  baseCost : Cents
  /-- The prescribed rate for the period, in basis points a year. -/
  rateBp : Nat
  deriving Repr

structure Year where
  months : List Month
  /-- (g): income from the property for the year, other than capital gains. -/
  income : Cents := 0
  deriving Repr

/-- (f): the month-end designated costs times 1/12 of the prescribed rate plus 2%. -/
def imputed (prior : Cents) (ms : List Month) : Cents :=
  (ms.map (fun m => (m.baseCost + prior) * (m.rateBp + 200) / 120000)).sum

/-- (1): the inclusion, given the earlier inclusions (C). -/
def inclusion (p : Property) (prior : Cents) (y : Year) : Cents :=
  if p.applies then imputed prior y.months - y.income else 0

/-- The inclusions year by year, each raising the designated cost for later years. -/
def run (p : Property) (prior : Cents) : List Year → List Cents
  | [] => []
  | y :: ys => inclusion p prior y :: run p (prior + inclusion p prior y) ys

/-! ## Results -/

theorem inclusion_le (p : Property) (c : Cents) (y : Year) : inclusion p c y ≤ imputed c y.months := by
  unfold inclusion
  split
  · exact Nat.sub_le _ _
  · exact Nat.zero_le _

/-- Distributing at least the imputed return: nothing is included. -/
theorem distributed (p : Property) (c : Cents) (y : Year) (h : imputed c y.months ≤ y.income) :
    inclusion p c y = 0 := by
  unfold inclusion
  split
  · exact Nat.sub_eq_zero_of_le h
  · rfl

theorem not_applies (p : Property) (c : Cents) (y : Year) (h : p.applies = false) : inclusion p c y = 0 := by
  simp [inclusion, h]

/-- A controlled foreign affiliate is outside the section (FAPI applies instead). -/
theorem cfa (p : Property) (c : Cents) (y : Year) (h : p.controlledForeignAffiliate = true) : inclusion p c y = 0 :=
  not_applies p c y (by simp [Property.applies, h])

/-- (2) C: earlier inclusions only raise the imputed amount. -/
theorem imputed_mono (c c' : Cents) (h : c ≤ c') (ms : List Month) : imputed c ms ≤ imputed c' ms := by
  induction ms with
  | nil => exact Nat.le_refl _
  | cons m ms ih =>
    simp only [imputed, List.map_cons, List.sum_cons] at ih ⊢
    exact Nat.add_le_add (Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.add_le_add_left h _))) ih

def explain (p : Property) (c : Cents) (y : Year) : Finding :=
  ⟨inclusion p c y > 0, [⟨s!"Offshore investment fund property: {formatCents (inclusion p c y)} included.", "ITA 94.1(1)"⟩], []⟩

end Canteen.ITA.OffshoreInvestmentFunds
