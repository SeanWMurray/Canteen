import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Regulations 1100(1.1), (1.11), (1.12) and (15) to (17): leasing property and specified leasing property

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-1100-1.1-1.12-15-17.txt`):

**1100(15)** Capital cost allowance on leasing property (depreciable property other than rental property, used
principally to earn rent, royalties or leasing revenue) may not exceed the net income from leasing it; **(16)** except for
a corporation whose principal business (at least 90% of its gross revenue) is leasing such property, alone or with
selling and servicing it. **(17)** "leasing property".

**1100(1.11)** *Specified leasing property* is depreciable property leased for more than a year to an arm's length person,
the leased tangible property worth more than $25,000 (not exempt property, not intangibles). **(1.1)** Its capital cost
allowance is the lesser of the allowance otherwise and the principal that would have been repaid, by the end of the year,
on a notional loan of the property's value when it became specified leasing property, bearing interest at the
prescribed rate (section 4302) compounded semi-annually, repaid by the lease payments received: so the lessor's
deductions follow a loan's amortization. **(1.12)** None in the year it is acquired if not used before being so leased.

Amounts and the rate are given. Interest is rounded down to the cent each half-year. What is leasing property in
full (1100(17) to (20)), and computer tax shelter property, are in `LeasingPropertyRules`.

Exempt property and the rest of the rules, 1100(1.13) to (1.2), are in `ExemptLeasingProperty`.
-/

namespace Canteen.ITA.LeasingPropertyCca

/-! ## Leasing property, 1100(15) to (17) -/

/-- 1100(15), (16): the capital cost allowance allowed on leasing property. -/
def leasingAllowed (ccaOtherwise leasingIncome leasingLosses : Cents) (leasingCorporation : Bool) : Cents :=
  if leasingCorporation then ccaOtherwise else min ccaOtherwise (leasingIncome - leasingLosses)

/-- 1100(16)(a): a leasing corporation, by its share (basis points) of gross revenue from the leasing business. -/
def leasingCorporation (leasingRevenueBp : Nat) : Bool := decide (9000 ≤ leasingRevenueBp)

/-! ## Specified leasing property, 1100(1.1) to (1.12) -/

/-- 1100(1.11): specified leasing property. -/
def specified (leasedForRent armsLength : Bool) (termMonths : Nat) (tangibleValue : Cents) (exempt : Bool := false) : Bool :=
  leasedForRent && armsLength && decide (12 < termMonths) && decide (2500000 < tangibleValue) && !exempt

/-- The notional loan: principal repaid by the payments of each half-year, interest at the annual rate (basis points)
compounded semi-annually. Returns the principal repaid in total and the balance left. -/
def amortize (rateBp : Nat) : Cents → List Cents → Cents × Cents
  | balance, [] => (0, balance)
  | balance, p :: ps =>
    let interest := balance * rateBp / 20000
    let principal := min (p - interest) balance
    let (rest, left) := amortize rateBp (balance - principal) ps
    (principal + rest, left)

/-- 1100(1.1): the allowance for the year: the lesser of the allowance otherwise, and the principal repaid by the end of
the year less the allowance claimed in earlier years. -/
def specifiedAllowed (ccaOtherwise value : Cents) (rateBp : Nat) (paymentsToDate : List Cents) (claimedBefore : Cents)
    (firstYearUnused : Bool := false) : Cents :=
  if firstYearUnused then 0 else min ccaOtherwise ((amortize rateBp value paymentsToDate).1 - claimedBefore)

def explain (ccaOtherwise value : Cents) (rateBp : Nat) (payments : List Cents) (before : Cents) : Finding :=
  let c := formatCents
  ⟨true, [⟨s!"A notional loan of {c value}: principal repaid {c (amortize rateBp value payments).1}; the allowance is " ++
    s!"{c (specifiedAllowed ccaOtherwise value rateBp payments before)}.", "ITR 1100(1.1)"⟩], []⟩

/-! ## Truths -/

private theorem step (b p r : Nat) (hp : p ≤ b) (hr : r ≤ b - p) : p + r ≤ b := by omega

/-- The principal repaid never exceeds the loan. -/
theorem amortize_le (rate : Nat) : ∀ (balance : Cents) (ps : List Cents), (amortize rate balance ps).1 ≤ balance
  | _, [] => Nat.zero_le _
  | b, p :: ps => by
    simp only [amortize]
    exact step _ _ _ (Nat.min_le_right _ _) (amortize_le rate _ ps)

/-- 1100(1.1): never more than the property's value over its life. -/
theorem specified_le (c v : Cents) (r : Nat) (ps : List Cents) (b : Cents) : specifiedAllowed c v r ps b ≤ v := by
  unfold specifiedAllowed; split
  · exact Nat.zero_le _
  · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.le_trans (Nat.sub_le _ _) (amortize_le _ _ _))

/-- 1100(16): a leasing corporation is not limited. -/
theorem leasing_corp (c i l : Cents) : leasingAllowed c i l true = c := rfl

end Canteen.ITA.LeasingPropertyCca
