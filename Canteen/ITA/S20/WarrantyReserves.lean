import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Reserves for extended warranties, food, drink and transportation, and reserves not allowed: 20(1)(m.1), 20(6), (7)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-20-1-m.1-6-7.txt`):

**20(1)(m.1)** Where 12(1)(a) amounts were included in business income, a reasonable reserve for goods or services
reasonably anticipated to be delivered after the year under an extended warranty agreement (i) with an arm's length
person (ii) whose only obligation is to provide them for property the taxpayer (or a related corporation)
manufactured, not exceeding the part of what it paid a Canadian insurer to insure its liability under the agreement
for the period after the year.

**20(6)** A 20(1)(m) reserve for (a) food or drink to be delivered, or (b) transportation to be provided, after the
year is replaced by one of up to the amounts included in income for the year that were received or receivable in the
year for (c) food or drink not delivered, or (d) transportation not provided, before its end.

**20(7)** 20(1)(m) allows no reserve (a) for guarantees, indemnities or warranties; (b) from a business whose income
is computed on the 28(1) cash method; (c) for insurance, except a non-life insurer's policy reserve of up to the
prescribed amount; or (d) for a reclamation obligation.

The reasonable reserve, the insurance premium for the later period, the year's receipts and the prescribed amount are
given. 12(1)(e) brings each reserve back into the next year's income (`AdvancePayments`).
-/

namespace Canteen.ITA.WarrantyReserves

open Canteen

/-! ## Extended warranties, 20(1)(m.1) -/

structure Warranty where
  armsLength : Bool
  /-- The only obligation is to provide goods or services for property the taxpayer or a related corporation made. -/
  ownManufacture : Bool
  /-- A reasonable reserve for goods and services anticipated after the year. -/
  reasonableReserve : Cents
  /-- The part of the premium paid to a Canadian insurer for the liability after the year. -/
  insuredPortion : Cents
  deriving Repr, DecidableEq, Inhabited

def Warranty.reserve (w : Warranty) : Cents :=
  if w.armsLength && w.ownManufacture then min w.reasonableReserve w.insuredPortion else 0

/-! ## Food, drink and transportation, 20(6) -/

/-- 20(6): the reserve is capped at the year's receipts for what is still undelivered. -/
def foodOrTransportReserve (claimed receivedForUndelivered : Cents) : Cents := min claimed receivedForUndelivered

/-! ## Reserves not allowed, 20(7) -/

inductive Purpose where
  | goodsOrServices
  | warranty
  | cashMethodFarm
  | insurance (nonLifeInsurer : Bool)
  | reclamation
  deriving Repr, DecidableEq, Inhabited

/-- 20(7): the most 20(1)(m) allows for the purpose; prescribed is the non-life insurer's prescribed policy reserve. -/
def allowed (p : Purpose) (reasonable prescribed : Cents) : Cents :=
  match p with
  | .goodsOrServices => reasonable
  | .insurance true => min reasonable prescribed
  | _ => 0

theorem reserve_le_premium (w : Warranty) : w.reserve ≤ w.insuredPortion := by
  unfold Warranty.reserve
  split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

theorem no_warranty_reserve (r p : Cents) : allowed .warranty r p = 0 := rfl

theorem food_le (c r : Cents) : foodOrTransportReserve c r ≤ r := Nat.min_le_right _ _

def explain (w : Warranty) : Finding :=
  ⟨decide (0 < w.reserve),
    [⟨s!"Extended warranty reserve: {formatCents w.reserve}.", "ITA 20(1)(m.1)"⟩], []⟩

end Canteen.ITA.WarrantyReserves
