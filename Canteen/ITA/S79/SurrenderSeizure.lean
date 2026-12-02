import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Sections 79 and 79.1: property surrendered to, and seized by, a creditor

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-79-79.1.txt`):

**79(2)** A property is surrendered when a creditor acquires it because the debtor failed to pay a debt. **79(3)** The
debtor's proceeds of each surrendered property are (A + B + C + D + E − F) × G/H: A the specified amounts of the debts to
the creditor in respect of the properties surrendered; B other persons' debts that cease to be owing because of the
surrender; C senior debts the surrendered properties secured (ahead of the creditor's); D for other debts that cease to
be secured, the lesser of their unpaid amount and the excess of the properties' cost amount over A + B + C; E where
69(1)(b) would apply, the excess of the properties' value over A + B + C + D; F unpaid interest and the like included; G
the property's value and H all the properties'. **(4)** Later payment of a debt counted in A, C or D is a repayment of
assistance.

**79.1(6)** The creditor's cost of each seized property is its share, by value, of the specified cost of the debts,
plus outlays to protect its interest (not otherwise counted or deducted), less reserves claimed for the property under
20(1)(n), 40(1)(a)(iii) or 44(1)(e)(iii) (and any (5) reduction). **(7)** The creditor disposes of the debt for its
adjusted cost base (capital property) or cost amount; any part still owing is reacquired at nil (capital property) or at
its cost amount less the specified cost, deductible as a bad debt if nothing remains owing; **(8)** and no bad debt
deduction is otherwise allowed for it.

The specified amounts and costs, values, cost amounts and reserves are given. Proportions are rounded down to the cent.
-/

namespace Canteen.ITA.SurrenderSeizure

/-! ## The debtor, 79(3) -/

structure Surrender where
  /-- A, B, C. -/
  creditorDebts : Cents
  otherDebtsExtinguished : Cents := 0
  seniorDebts : Cents := 0
  /-- D: other debts that cease to be secured (beyond B and C), and the total cost amount of the properties surrendered. -/
  unsecuredDebts : Cents := 0
  costAmount : Cents := 0
  /-- E: 69(1)(b) would apply (not at arm's length, below value), and the properties' total value (H). -/
  nonArmsLength : Bool := false
  totalValue : Cents
  /-- F. -/
  interestEtc : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Surrender.abc (s : Surrender) : Cents := s.creditorDebts + s.otherDebtsExtinguished + s.seniorDebts

/-- D. -/
def Surrender.d (s : Surrender) : Cents := min s.unsecuredDebts (s.costAmount - s.abc)

/-- E. -/
def Surrender.e (s : Surrender) : Cents := if s.nonArmsLength then s.totalValue - (s.abc + s.d) else 0

/-- The total proceeds, before G/H. -/
def Surrender.total (s : Surrender) : Cents := (s.abc + s.d + s.e) - s.interestEtc

/-- 79(3): the proceeds of a property worth `value` (G). -/
def Surrender.proceeds (s : Surrender) (value : Cents) : Cents :=
  if s.totalValue = 0 then 0 else s.total * value / s.totalValue

/-! ## The creditor, 79.1(6) to (8) -/

structure Seizure where
  /-- (6)(a): the specified cost of the debts; the value of all properties seized. -/
  specifiedCost : Cents
  totalValue : Cents
  /-- (6)(b): outlays to protect the creditor's interest, not otherwise counted. -/
  protection : Cents := 0
  /-- (6)(c): reserves claimed for the property in the preceding year (or a (5) reduction). -/
  reserves : Cents := 0
  /-- (7): the debt is capital property; its adjusted cost base or cost amount; whether any of it remains owing. -/
  capitalDebt : Bool := true
  debtCost : Cents
  remainsOwing : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 79.1(6): the cost of a seized property worth `value`. -/
def Seizure.cost (s : Seizure) (value : Cents) : Cents :=
  ((if s.totalValue = 0 then 0 else s.specifiedCost * value / s.totalValue) + s.protection) - s.reserves

/-- 79.1(7)(b): the proceeds of the debt. -/
def Seizure.debtProceeds (s : Seizure) : Cents := s.debtCost

/-- 79.1(7)(c): the cost of the part still owing. -/
def Seizure.remainingCost (s : Seizure) : Cents :=
  if s.remainsOwing then (if s.capitalDebt then 0 else s.debtCost - s.specifiedCost) else 0

/-- 79.1(7)(d): the bad debt deduction where nothing remains owing on a non-capital debt. -/
def Seizure.badDebt (s : Seizure) : Cents :=
  if !s.remainsOwing && !s.capitalDebt then s.debtCost - s.specifiedCost else 0

def explain (s : Surrender) : Finding :=
  let c := formatCents
  ⟨s.total > 0, [⟨s!"Debts settled {c s.abc}; D {c s.d}; E {c s.e}; less F {c s.interestEtc}: proceeds of {c s.total} in all, " ++
    "shared by value.", "ITA 79(3)"⟩], []⟩

/-! ## Truths -/

/-- 79(3): a single property surrendered to settle a debt to the creditor alone is disposed of for that debt. -/
theorem single (s : Surrender) (v : Cents) (hv : s.totalValue = v) (hp : 0 < v) (hb : s.otherDebtsExtinguished = 0)
    (hc : s.seniorDebts = 0) (hd : s.unsecuredDebts = 0) (he : s.nonArmsLength = false) (hf : s.interestEtc = 0) :
    s.proceeds v = s.creditorDebts := by
  simp [Surrender.proceeds, Surrender.total, Surrender.abc, Surrender.d, Surrender.e, hv, Nat.pos_iff_ne_zero.mp hp, hb, hc, hd,
    he, hf, Nat.mul_div_cancel _ hp]

/-- 79(3): the properties' proceeds never exceed the total. -/
theorem proceeds_le (s : Surrender) (v : Cents) (h : v ≤ s.totalValue) : s.proceeds v ≤ s.total := by
  unfold Surrender.proceeds; split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (Nat.le_trans (Nat.mul_le_mul_left _ h) (Nat.le_of_eq (Nat.mul_comm _ _)))

/-- 79.1(7): a capital debt's remaining part has no cost. -/
theorem capital_nil (s : Seizure) (h : s.capitalDebt = true) : s.remainingCost = 0 ∧ s.badDebt = 0 := by
  simp [Seizure.remainingCost, Seizure.badDebt, h]

/-- 79.1(6): one property seized for its debts, with no outlays or reserves, costs their specified cost. -/
theorem single_cost (s : Seizure) (v : Cents) (hv : s.totalValue = v) (hp : 0 < v) (ho : s.protection = 0)
    (hr : s.reserves = 0) : s.cost v = s.specifiedCost := by
  simp [Seizure.cost, hv, Nat.pos_iff_ne_zero.mp hp, ho, hr, Nat.mul_div_cancel _ hp]

end Canteen.ITA.SurrenderSeizure
