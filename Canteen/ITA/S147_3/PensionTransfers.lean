import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Transfers out of a registered pension plan (147.3(1), (4), (5), (9) to (11), (13.1))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-147.3-1-4-5-9-11-13.1.txt`):

**147.3(1)** A single amount transferred directly on behalf of a member from a money purchase provision to a money
purchase provision of another RPP, the member's RRSP or RRIF, or an annuity provider for an advanced life deferred
annuity is transferred in accordance with this subsection. **(4)** So is a single amount, no part of it actuarial
surplus, transferred directly from a defined benefit provision to a money purchase provision of another RPP or the
member's RRSP or RRIF, not exceeding a prescribed amount (Regulation 8517). **(5)** So is a single amount, no part of it
surplus, transferred directly for a spouse or former spouse entitled to it under a court order or written agreement
dividing property on breakdown of the relationship, to an RPP, RRSP or RRIF for them. **(9)** An amount so transferred
is not income under 56(1)(a)(i) and nothing is deductible for it. **(10)** Any other transfer from an RPP to an RPP,
RRSP or RRIF is deemed paid to the individual and paid by them as a contribution or premium (to an RRIF, as an RRSP
premium). **(11)** Where only part of a transfer is in accordance, (9) applies to that part and (10) to the rest.
**(13.1)** The individual may deduct the lesser of (a) the year's RRSP and RRIF withdrawals and similar inclusions
(other than prescribed withdrawals) less the 60(l) and 146(8.2) deductions, and (b) the amounts transferred under (10)
to an RRSP or RRIF and included in income, less those deducted under this subsection or 146(5) before.

The prescribed amount, the plan's provisions and the parties' entitlements are given. Transfers under (2), (3), (4.1),
(6) to (8), the revocation rules ((12), (13)) and (14), (14.1) are not encoded.
-/

namespace Canteen.ITA.PensionTransfers

open Canteen

inductive Provision where
  | moneyPurchase | definedBenefit | spouseDivision
  deriving Repr, DecidableEq, Inhabited

inductive Dest where
  | rppMoneyPurchase | rppDefinedBenefit | rrsp | rrif | alda
  deriving Repr, DecidableEq, Inhabited

structure Transfer where
  amount : Cents
  provision : Provision
  dest : Dest
  /-- A single amount transferred directly. -/
  singleDirect : Bool := true
  /-- Any part relates to actuarial surplus. -/
  surplus : Bool := false
  /-- The prescribed amount under Regulation 8517, for a defined benefit transfer. -/
  prescribed : Cents := 0
  /-- For a division of property: entitled under an order or written agreement on breakdown. -/
  entitled : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- 147.3(1), (4), (5), (11): the part transferred in accordance. -/
def sheltered (t : Transfer) : Cents :=
  if !t.singleDirect then 0 else
  match t.provision with
  | .moneyPurchase => if t.dest = .rppDefinedBenefit then 0 else t.amount
  | .definedBenefit =>
    if t.surplus || t.dest = .rppDefinedBenefit || t.dest = .alda then 0 else min t.amount t.prescribed
  | .spouseDivision => if t.surplus || !t.entitled || t.dest = .alda then 0 else t.amount

/-- 147.3(10), (11): the rest, deemed paid to the individual and contributed by them. -/
def excess (t : Transfer) : Cents := t.amount - sheltered t

/-- 147.3(10)(c): to an RRSP or RRIF the excess is an RRSP premium. -/
def rrspPremium (t : Transfer) : Cents := if t.dest = .rrsp || t.dest = .rrif then excess t else 0

/-- 147.3(13.1): the deduction for withdrawing an excess transfer. -/
def deduction (withdrawals offsets excessIncluded deductedBefore : Cents) : Cents :=
  min (withdrawals - offsets) (excessIncluded - deductedBefore)

def explain (t : Transfer) : Finding :=
  let c := formatCents
  ⟨excess t = 0,
    [⟨s!"Transferred in accordance: {c (sheltered t)}; not income.", "ITA 147.3(1), (4), (5), (9), (11)"⟩,
      ⟨s!"The rest, {c (excess t)}, is income and a contribution or premium ({c (rrspPremium t)} as an RRSP premium).",
        "ITA 147.3(10), (11)"⟩],
    ["the plan's provisions", "the prescribed amount", "entitlement on breakdown"]⟩

/-! ## Truths -/

/-- The sheltered part never exceeds the amount. -/
theorem sheltered_le (t : Transfer) : sheltered t ≤ t.amount := by
  unfold sheltered; split
  · exact Nat.zero_le _
  · split
    · split
      · exact Nat.zero_le _
      · exact Nat.le_refl _
    · split
      · exact Nat.zero_le _
      · exact Nat.min_le_left _ _
    · split
      · exact Nat.zero_le _
      · exact Nat.le_refl _

/-- The two parts make up the transfer. -/
theorem parts (t : Transfer) : sheltered t + excess t = t.amount := by
  have key : ∀ a b : Nat, b ≤ a → b + (a - b) = a := by intro a b h; omega
  exact key _ _ (sheltered_le t)

/-- A defined benefit commutation is sheltered only up to the prescribed amount. -/
theorem db_capped (t : Transfer) (h : t.provision = .definedBenefit) : sheltered t ≤ t.prescribed := by
  unfold sheltered; split
  · exact Nat.zero_le _
  · rw [h]; simp only; split
    · exact Nat.zero_le _
    · exact Nat.min_le_right _ _

/-- A money purchase account moved directly to the member's RRSP is wholly sheltered. -/
theorem money_purchase_rrsp (a : Cents) : excess { amount := a, provision := .moneyPurchase, dest := .rrsp } = 0 := by
  simp [excess, sheltered]

/-- A transfer made other than as a single direct amount is wholly income. -/
theorem indirect (t : Transfer) (h : t.singleDirect = false) : excess t = t.amount := by
  simp [excess, sheltered, h]

/-- The 147.3(13.1) deduction never exceeds the excess not yet deducted. -/
theorem deduction_le (w o e d : Cents) : deduction w o e d ≤ e - d := Nat.min_le_right _ _

/-- `explain` concludes no excess exactly when there is none. -/
theorem explain_sound (t : Transfer) : (explain t).conclusion = decide (excess t = 0) := rfl

end Canteen.ITA.PensionTransfers
