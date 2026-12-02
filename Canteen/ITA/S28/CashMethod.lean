import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 28: the cash method for a farming or fishing business

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-28.txt`):

**28(1)** A taxpayer may elect to compute its income from a farming or fishing business by the cash method: the total
of (a) amounts received in the year in the course of the business (that would otherwise be income of some year), (b)
for farming, the amount it specifies, up to the excess of the fair market value of its inventory at the end of the year
over (c), (c) for farming, the lesser of (i) its loss from the business computed without (b) and (c) and (ii) the value
of purchased inventory it owns at the end of the year, and (d) 13(1), 80(13) and 80.3(3), (5) inclusions; less (e)
amounts paid in the year (for inventory, if deductible in any year; otherwise if deductible in the preceding, the
current or the following year), other than section 30 amounts, (e.1) amounts paid in a preceding year that are
deductible in this one only, (f) the (b) and (c) amounts of the preceding year, and (g) capital cost allowance and
20(1)(uu), 20(16), 30 and 80.3(2), (4) deductions. (b) and (c) do not apply in the year of death.

**28(1.1)** Inventory acquired at a non-arm's length value (69(1)(a), (c)) is deemed paid for at its cost then.
**(1.2)** For (c), inventory is valued at the lesser of its cash cost (the total paid for it) and its value, but a horse
(or, by election, a registered bovine animal), a *specified animal*, at an amount the taxpayer designates, no more than
its cash cost and at least 70% of (a) its cash cost in the year acquired, or (b) later, its value at the end of the
preceding year plus what was paid on it in the year. **(1.3)** In a year of less than 51 weeks, 70 is read as 100 − 30
× days ÷ 365. **(2)** A business carried on jointly may use the cash method only if every person carrying it on so
elects. **(3)** Once used, the method continues unless the Minister concurs in a change. **(4)** A non-resident that no
longer carries on the business in Canada includes the value of its receivables of the business. **(5)** Amounts
received after ceasing the business for its debts are included as if received in its course.

The amounts received and paid, as the Act sorts them, are given. Income is signed (a loss is negative). Floors are
rounded up to the cent, so the designation is never less than the percentage.
-/

namespace Canteen.ITA.CashMethod

/-! ## Valuing purchased inventory, 28(1.2), (1.3) -/

/-- The percentage in (1.2), times 365: 70% (25,550), or for a year of less than 51 weeks, 100 − 30 × days ÷ 365. -/
def pct365 (days : Nat) : Nat := if days < 357 then 36500 - 30 * days else 25550

/-- The floor: the percentage of a base, rounded up. -/
def floorOf (days : Nat) (base : Cents) : Cents := (base * pct365 days + 36499) / 36500

inductive Item where
  /-- Purchased inventory: its cash cost and its fair market value. -/
  | ordinary (cashCost value : Cents)
  /-- A specified animal: its cash cost; whether acquired in the year; (b) its value at the end of the preceding year and
  what was paid on it in the year; and the amount designated. -/
  | animal (cashCost : Cents) (acquiredThisYear : Bool) (priorValue paidThisYear designated : Cents)
  deriving Repr, DecidableEq, Inhabited

/-- (1.2)(a), (b): the floor for a specified animal. -/
def Item.floor (days : Nat) : Item → Cents
  | .ordinary _ _ => 0
  | .animal c new prior paid _ => floorOf days (if new then c else prior + paid)

/-- (1.2): the value of an item of purchased inventory (a designation outside the range is brought within it). -/
def Item.value (days : Nat) : Item → Cents
  | .ordinary c v => min c v
  | .animal c new prior paid d => min c (max d ((Item.animal c new prior paid d).floor days))

/-- The value of all the purchased inventory owned at the end of the year. -/
def purchasedValue (days : Nat) (items : List Item) : Cents := (items.map (·.value days)).sum

/-! ## The year's income, 28(1) -/

structure Year where
  /-- (b), (c) apply to farming, not fishing. -/
  farming : Bool := true
  /-- (a), (d): received in the year; 13(1), 80(13), 80.3(3), (5) inclusions. -/
  received : Cents
  inclusions : Cents := 0
  /-- (e), (e.1): paid in the year, and paid earlier but deductible only in this year. -/
  paid : Cents
  prepaidEarlier : Cents := 0
  /-- (f): the (b) and (c) amounts of the preceding year. -/
  priorAdjustments : Cents := 0
  /-- (g): capital cost allowance and the other deductions listed. -/
  deductions : Cents := 0
  /-- (b)(i): the fair market value of all inventory at the end of the year. -/
  inventoryValue : Cents := 0
  /-- (c)(ii): the value of purchased inventory at the end of the year (by (1.2): `purchasedValue`). -/
  purchasedInventory : Cents := 0
  /-- (b): the amount the taxpayer specifies. -/
  specified : Cents := 0
  /-- The year of death. -/
  dies : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- The income before (b) and (c). -/
def Year.base (y : Year) : Int :=
  (y.received + y.inclusions : Nat) - (y.paid + y.prepaidEarlier + y.priorAdjustments + y.deductions : Nat)

/-- (c)(i): the loss computed without (b) and (c). -/
def Year.loss (y : Year) : Cents := (-y.base).toNat

/-- (b) and (c) apply: farming, and not the year of death. -/
def Year.adjusts (y : Year) : Bool := y.farming && !y.dies

/-- (c): the mandatory inventory adjustment. -/
def Year.mandatory (y : Year) : Cents := if y.adjusts then min y.loss y.purchasedInventory else 0

/-- (b): the optional inventory adjustment: as specified, up to the inventory's value over (c). -/
def Year.optional (y : Year) : Cents := if y.adjusts then min y.specified (y.inventoryValue - y.mandatory) else 0

/-- 28(1): the income (negative: a loss). -/
def Year.income (y : Year) : Int := y.base + y.mandatory + y.optional

/-- Carried to the next year's (f). -/
def Year.adjustments (y : Year) : Cents := y.mandatory + y.optional

/-- 28(2): a joint business may use the cash method only if every person carrying it on elects. -/
def jointMayUse (elections : List Bool) : Bool := elections.all id

/-- 28(5): debts of the business collected after ceasing it, included as if received in its course. -/
def afterCeasing (collected : Cents) : Cents := collected

/-- 28(4): a non-resident no longer carrying on the business includes the value of the receivables not yet included. -/
def nonResidentReceivables (values : List Cents) : Cents := values.sum

def explain (y : Year) : Finding :=
  let c := formatCents
  ⟨0 < y.income, [
    ⟨s!"Received {c (y.received + y.inclusions)}; paid and deducted {c (y.paid + y.prepaidEarlier + y.priorAdjustments + y.deductions)}.",
      "ITA 28(1)(a), (d), (e) to (g)"⟩,
    ⟨s!"A mandatory inventory adjustment of {c y.mandatory} and an optional one of {c y.optional}.", "ITA 28(1)(b), (c)"⟩], []⟩

/-! ## Truths -/

private theorem nonneg (b : Int) (m p l : Nat) (hl : l = (-b).toNat) (hm : m = l) : 0 ≤ b + m + p := by omega

/-- (c): with enough purchased inventory, a farmer's loss is brought up to nil. -/
theorem no_loss (y : Year) (ha : y.adjusts = true) (h : y.loss ≤ y.purchasedInventory) : 0 ≤ y.income := by
  unfold Year.income
  exact nonneg _ _ _ y.loss rfl (by simp [Year.mandatory, ha, Nat.min_eq_left h])

/-- (c): the mandatory adjustment never exceeds the loss: it never creates income. -/
theorem mandatory_le_loss (y : Year) : y.mandatory ≤ y.loss := by
  unfold Year.mandatory; split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- (b): the optional adjustment is within what was specified and the inventory's value less (c). -/
theorem optional_le (y : Year) : y.optional ≤ y.specified ∧ y.optional ≤ y.inventoryValue - y.mandatory := by
  unfold Year.optional; split
  · exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩
  · exact ⟨Nat.zero_le _, Nat.zero_le _⟩

/-- The year of death: no inventory adjustments. -/
theorem death (y : Year) (h : y.dies = true) : y.income = y.base := by
  simp [Year.income, Year.mandatory, Year.optional, Year.adjusts, h]

/-- A fishing business: no inventory adjustments. -/
theorem fishing (y : Year) (h : y.farming = false) : y.adjustments = 0 := by
  simp [Year.adjustments, Year.mandatory, Year.optional, Year.adjusts, h]

/-- (1.2): a specified animal is never valued over its cash cost. -/
theorem animal_le_cost (days : Nat) (c : Cents) (n : Bool) (p q d : Cents) : (Item.animal c n p q d).value days ≤ c :=
  Nat.min_le_left _ _

/-- (1.2): an ordinary item is never valued over its cash cost or its value. -/
theorem ordinary_le (days : Nat) (c v : Cents) : (Item.ordinary c v).value days ≤ c ∧ (Item.ordinary c v).value days ≤ v :=
  ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

end Canteen.ITA.CashMethod
