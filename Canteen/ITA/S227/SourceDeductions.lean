import Canteen.Core.Answer
import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 227(8), (9) and section 227.1: failing to withhold or remit, and directors' liability

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-227-8-9-227.1.txt`):

**227(8)** Failing to withhold under 153(1) or 215: a penalty of 10% of the amount, or 20% for a knowing or grossly
negligent failure when a penalty under this subsection was already payable for the year. **227(9)** Failing to remit
what was withheld: 3% if received on time in the wrong manner or up to three days late, 5% up to five days, 7% up to
seven, 10% after that; 20% for a repeated knowing or grossly negligent failure.

**227.1(1)** The directors at the time are jointly and severally liable with the corporation for unwithheld or
unremitted source deductions (and Part VII and VIII taxes), with interest and penalties; **(2)** but only once (a) a
certificate is registered and execution returned unsatisfied, or (b) the corporation is liquidating or dissolved and the
claim proved within six months, or (c) it is bankrupt and the claim proved within six months; **(3)** not if the director
exercised the care, diligence and skill of a reasonably prudent person to prevent the failure; **(4)** not after two years
from ceasing to be a director; **(5)** only for what execution left unsatisfied; **(7)** with contribution from the other
directors liable.

Dates are (year, month, day). Penalties are rounded down to the cent.
-/

namespace Canteen.ITA.SourceDeductions

/-! ## Penalties, 227(8), (9) -/

/-- 227(8): failing to withhold. -/
def failureToWithhold (amount : Cents) (repeatedKnowing : Bool := false) : Cents :=
  amount * (if repeatedKnowing then 20 else 10) / 100

/-- When the amount withheld reached the Receiver General. -/
inductive Remittance where
  /-- On time, but not in the manner required (e.g. not through a financial institution). -/
  | wrongManner
  | daysLate (n : Nat)
  | notRemitted
  deriving Repr, DecidableEq, Inhabited

/-- 227(9): the rate, in percent. -/
def Remittance.rate : Remittance → Nat
  | .wrongManner => 3
  | .daysLate n => if n = 0 then 0 else if n ≤ 3 then 3 else if n ≤ 5 then 5 else if n ≤ 7 then 7 else 10
  | .notRemitted => 10

/-- 227(9): failing to remit. -/
def failureToRemit (amount : Cents) (r : Remittance) (repeatedKnowing : Bool := false) : Cents :=
  if r.rate = 0 then 0 else amount * (if repeatedKnowing then 20 else r.rate) / 100

/-! ## Directors' liability, 227.1 -/

/-- 227.1(2): how the Crown has pursued the corporation. -/
inductive Pursuit where
  /-- (a): a certificate registered and execution returned unsatisfied by this amount. -/
  | execution (unsatisfied : Cents)
  /-- (b): liquidation or dissolution, the claim proved within six months. -/
  | dissolution (provedWithinSixMonths : Bool)
  /-- (c): bankruptcy, the claim proved within six months. -/
  | bankruptcy (provedWithinSixMonths : Bool)
  | none
  deriving Repr, DecidableEq, Inhabited

structure Claim where
  /-- The corporation's liability: the amounts with interest and penalties. -/
  amount : Cents
  /-- (1): the person was a director when the corporation was required to withhold or remit. -/
  directorAtFailure : Bool
  pursuit : Pursuit
  /-- (3): the due diligence defence. -/
  dueDiligence : Answer := .fact false
  /-- (4): the day the director ceased to be one (if so) and the day proceedings began. -/
  ceased : Option (Nat × Nat × Nat) := none
  proceedings : Nat × Nat × Nat
  deriving Repr, Inhabited

/-- (4): proceedings within two years of ceasing to be a director. -/
def withinTwoYears (ceased proceedings : Nat × Nat × Nat) : Bool :=
  let (y, m, d) := ceased
  let (py, pm, pd) := proceedings
  decide (py < y + 2) || (py == y + 2 && (decide (pm < m) || (pm == m && decide (pd ≤ d))))

def Claim.timely (c : Claim) : Bool :=
  match c.ceased with
  | some day => withinTwoYears day c.proceedings
  | none => true

/-- (2), (5): what may be recovered once the preconditions are met. -/
def Pursuit.recoverable (p : Pursuit) (amount : Cents) : Cents :=
  match p with
  | .execution unsatisfied => min unsatisfied amount
  | .dissolution proved => if proved then amount else 0
  | .bankruptcy proved => if proved then amount else 0
  | .none => 0

/-- 227.1: the director's liability. -/
def Claim.liability (c : Claim) : Cents :=
  if !c.directorAtFailure || c.dueDiligence.value || !c.timely then 0 else c.pursuit.recoverable c.amount

/-- (7): a paying director's contribution from each of the others, sharing equally among those liable. -/
def contribution (paid : Cents) (directorsLiable : Nat) : Cents :=
  if directorsLiable = 0 then 0 else paid / directorsLiable

def explain (c : Claim) : Finding :=
  let a := formatCents
  ⟨c.liability > 0, [⟨if c.liability > 0 then s!"The director is liable for {a c.liability}."
      else "No liability: not a director then, duly diligent, out of time, or the Crown has not exhausted its remedies.",
    "ITA 227.1(1)-(5)"⟩], c.dueDiligence.judgments⟩

/-! ## Truths -/

theorem rate_le (r : Remittance) : r.rate ≤ 10 := by
  cases r with
  | daysLate n => simp only [Remittance.rate]; split <;> (try split) <;> (try split) <;> (try split) <;> omega
  | _ => simp [Remittance.rate]

/-- 227(9): never more than 20%. -/
theorem remit_le (a : Cents) (r : Remittance) (k : Bool) : failureToRemit a r k ≤ a * 20 / 100 := by
  unfold failureToRemit; split
  · exact Nat.zero_le _
  · split
    · exact Nat.le_refl _
    · exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.le_trans (rate_le r) (by decide)))

/-- 227.1(3): a duly diligent director is never liable. -/
theorem diligent (c : Claim) (h : c.dueDiligence.value = true) : c.liability = 0 := by
  simp [Claim.liability, h]

/-- 227.1(2): until the Crown has pursued the corporation, no director is liable. -/
theorem first_the_corporation (c : Claim) (h : c.pursuit = .none) : c.liability = 0 := by
  unfold Claim.liability; split
  · rfl
  · simp [h, Pursuit.recoverable]

/-- Never more than the corporation's liability. -/
theorem liability_le (c : Claim) : c.liability ≤ c.amount := by
  unfold Claim.liability; split
  · exact Nat.zero_le _
  · unfold Pursuit.recoverable
    split
    · exact Nat.min_le_right _ _
    · split <;> first | exact Nat.le_refl _ | exact Nat.zero_le _
    · split <;> first | exact Nat.le_refl _ | exact Nat.zero_le _
    · exact Nat.zero_le _

end Canteen.ITA.SourceDeductions
