import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 142.6(1.3) to (1.6), (2), (3) and (7), with 142.5(1), (2): property moving in and out of mark-to-market

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-142.6-1.3-1.6-2-3-7.txt`):

**142.5(1), (2)** A financial institution's profit or loss on mark-to-market property is on income account, and at each
year end it is deemed to dispose of the property at fair market value and reacquire it at that cost.

**142.6(1.4), (1.5)** Property that becomes mark-to-market property in the year because it ceased to be a prescribed
payment card corporation share or a prescribed securities exchange investment is deemed disposed of at fair market
value immediately before, and reacquired at that cost; 142.5(1) does not apply to that disposition. **(1.6)** A share held
at the end of a year in which the institution had a significant interest in the corporation, that is mark-to-market
property for the next year, is deemed disposed of at fair market value at the year end and reacquired. **(1.3)** For
(1.1), the definition is applied as if the year ended at the change.

**(2)** These deemed dispositions and reacquisitions do not change when a share was acquired. **(3)** A financial
institution's inventory excludes specified debt obligations and mark-to-market property. **(7)** 18(13) (superficial losses
of financial businesses) does not apply to its dispositions of specified debt obligations or mark-to-market property.

The property's history is a list of years. Gains and losses are signed; each year's amount is split into income
account (142.5) and the property's own account (capital, for capital property).
-/

namespace Canteen.ITA.MarkToMarketChanges

structure Year where
  /-- Mark-to-market property of the institution for the year. -/
  markToMarket : Bool
  /-- The fair market value at the end of the year (in the last year, the proceeds of disposition). -/
  endValue : Int
  /-- (1.4), (1.5): it became mark-to-market property in the year, with its fair market value at that time. -/
  became : Option Int := none
  /-- (1.6): a share of a corporation in which the institution had a significant interest at any time in the year. -/
  significantInterest : Bool := false
  deriving Repr

/-- The amounts for one year: on income account, and on the property's own account. -/
structure Amounts where
  income : Int
  own : Int
  deriving Repr, DecidableEq

/-- One year, from the cost at its start; `nextMarked` says whether the property is mark-to-market property next year
(`none`: it is disposed of in this year). The amounts and the cost at the end. -/
def step (cost : Int) (y : Year) (nextMarked : Option Bool) : Amounts × Int :=
  if y.markToMarket then
    match y.became with
    | some v => (⟨y.endValue - v, v - cost⟩, y.endValue)
    | none => (⟨y.endValue - cost, 0⟩, y.endValue)
  else
    match nextMarked with
    | some true => if y.significantInterest then (⟨0, y.endValue - cost⟩, y.endValue) else (⟨0, 0⟩, cost)
    | some false => (⟨0, 0⟩, cost)
    | none => (⟨0, y.endValue - cost⟩, y.endValue)

/-- The amounts for each year of the property's history, from its original cost. -/
def history : Int → List Year → List Amounts
  | _, [] => []
  | cost, [y] => [(step cost y none).1]
  | cost, y :: y' :: ys =>
    let r := step cost y (some y'.markToMarket)
    r.1 :: history r.2 (y' :: ys)

def total : List Amounts → Int
  | [] => 0
  | a :: as => a.income + a.own + total as

def lastValue : Int → List Year → Int
  | c, [] => c
  | _, [y] => y.endValue
  | _, _ :: y' :: ys => lastValue 0 (y' :: ys)

/-- (3): a financial institution's inventory excludes specified debt obligations and mark-to-market property. -/
def inventory (specifiedDebt markToMarket : Bool) : Bool := !(specifiedDebt || markToMarket)

/-- (7): whether 18(13) can apply to a disposition. -/
def superficialLossRule (financialInstitution specifiedDebtOrMarked deemedBy142_6_1b : Bool) : Bool :=
  !(financialInstitution && specifiedDebtOrMarked) && !deemedBy142_6_1b

/-! ## Results -/

private theorem step_total (c : Int) (y : Year) (n : Option Bool) :
    (step c y n).1.income + (step c y n).1.own = (step c y n).2 - c ∨ n = none := by
  unfold step
  split
  · split <;> simp <;> omega
  · rcases n with _ | ⟨_ | _⟩
    · exact Or.inr rfl
    · left; simp
    · left; simp only; split <;> simp <;> omega

private theorem last_step (c : Int) (y : Year) : (step c y none).1.income + (step c y none).1.own = y.endValue - c := by
  unfold step
  split
  · split <;> simp <;> omega
  · simp

/-- Nothing is lost or counted twice: over the property's history, the amounts on both accounts add up to the final
proceeds less the original cost. -/
theorem conserved : ∀ (c : Int) (ys : List Year), ys ≠ [] → total (history c ys) = lastValue c ys - c
  | _, [], h => absurd rfl h
  | c, [y], _ => by simp only [history, total, lastValue]; have := last_step c y; omega
  | c, y :: y' :: ys, _ => by
    simp only [history, total, lastValue]
    have ih := conserved (step c y (some y'.markToMarket)).2 (y' :: ys) (List.cons_ne_nil _ _)
    have hs := step_total c y (some y'.markToMarket)
    have hl : lastValue 0 (y' :: ys) = lastValue (step c y (some y'.markToMarket)).2 (y' :: ys) := by
      cases ys <;> rfl
    rcases hs with hs | hs
    · rw [ih, ← hl]; omega
    · exact absurd hs (by simp)

/-- A mark-to-market year is all income account, unless it became so in the year ((1.4), (1.5)): then the gain to the
change is on the property's own account. -/
theorem marked_income (c : Int) (y : Year) (n : Option Bool) (hm : y.markToMarket = true) (hb : y.became = none) :
    (step c y n).1 = ⟨y.endValue - c, 0⟩ := by
  simp [step, hm, hb]

/-- (1.6): a share leaving a significant interest year for mark-to-market crystallizes its gain on its own account at
the year end. -/
theorem significant_crystallizes (c : Int) (y : Year) (hm : y.markToMarket = false) (hs : y.significantInterest = true) :
    step c y (some true) = (⟨0, y.endValue - c⟩, y.endValue) := by
  simp [step, hm, hs]

/-- Leaving mark-to-market: the last year end's value is the cost; nothing more is recognized until disposition. -/
theorem leaving (c : Int) (y : Year) (hm : y.markToMarket = false) :
    step c y (some false) = (⟨0, 0⟩, c) := by
  simp [step, hm]

def explain (c : Int) (ys : List Year) : Finding :=
  let h := history c ys
  ⟨true, [⟨s!"Income account: {(h.map (·.income)).sum}; own account: {(h.map (·.own)).sum} (cents).",
    "ITA 142.5(1), (2); 142.6(1.4)-(1.6)"⟩], []⟩

end Canteen.ITA.MarkToMarketChanges
