import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Employee benefit plans, employee trusts and top-up disability payments (6(1)(g), (h), 6(17), (18))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-6-1-g-h-17-18.txt`):

**6(1)(g)** Employment income includes amounts received out of an employee benefit plan, or on disposing of an interest
in one, other than (i) a death benefit (or what would be one but for the $10,000 exemption), (ii) a return of the
taxpayer's (or a deceased employee's) contributions not deducted, (iii) a pension for services while non-resident
throughout, and (iv) a designated employee benefit (144.1(1)). **(h)** It includes amounts allocated by the trustee of
an employee trust. **6(17)** A top-up disability payment is an employer's (including a former employer's) payment,
because an insurer under a group disability policy became insolvent, (a) to an insurer so that the periodic payments
are not reduced (or are reduced less), or (b) to the individual to replace payments lost, under an arrangement to repay
it to the extent the insurer later pays. A replacement policy continues the old one. **6(18)** A top-up disability
payment (a) is not a 6(1)(a) benefit, (b) is not an employer contribution to the plan for 6(1)(f), and (c) if paid to
the individual, is a 6(1)(f) amount payable under the plan.

The parts of each receipt and the nature of each payment are given.
-/

namespace Canteen.ITA.EmployeeBenefitPlans

open Canteen

structure Receipt where
  amount : Cents
  /-- (g)(i): death benefit, including the exempt part. -/
  deathBenefit : Cents := 0
  /-- (g)(ii): return of contributions not deducted. -/
  ownContributions : Cents := 0
  /-- (g)(iii): pension for services while non-resident throughout. -/
  foreignService : Cents := 0
  /-- (g)(iv): designated employee benefit. -/
  designated : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 6(1)(g): the amount included. -/
def included (r : Receipt) : Cents :=
  r.amount - (r.deathBenefit + r.ownContributions + r.foreignService + r.designated)

structure TopUp where
  amount : Cents
  /-- (17)(b): paid to the individual rather than to an insurer. -/
  toIndividual : Bool
  deriving Repr, DecidableEq, Inhabited

/-- 6(18)(a): a top-up is never a 6(1)(a) benefit. -/
def topUpBenefit (_ : TopUp) : Cents := 0

/-- 6(18)(b): whether the employer has contributed to the plan, ignoring top-ups. -/
def employerFunded (otherContributions : Bool) (_ : List TopUp) : Bool := otherContributions

/-- 6(18)(c): top-ups paid to the individual, which join the 6(1)(f) receipts under the plan. -/
def planReceipts (ts : List TopUp) : Cents := ((ts.filter TopUp.toIndividual).map TopUp.amount).sum

/-- 6(1)(f) as modified: the inclusion from the plan, `received` from the insurer and `contributions` the employee's. -/
def wageLoss (otherContributions : Bool) (ts : List TopUp) (received contributions : Cents) : Cents :=
  if employerFunded otherContributions ts then received + planReceipts ts - contributions else 0

def explain (r : Receipt) : Finding :=
  let f := formatCents
  ⟨included r > 0,
    [⟨s!"Received {f r.amount} from an employee benefit plan; included {f (included r)}.", "ITA 6(1)(g)"⟩],
    ["the parts that are death benefits, returned contributions, foreign service pensions or designated benefits"]⟩

/-! ## Truths -/

/-- Never more than received. -/
theorem included_le (r : Receipt) : included r ≤ r.amount := Nat.sub_le _ _

/-- A top-up never makes an employee-pay-all plan taxable. -/
theorem pay_all_stays (ts : List TopUp) (r c : Cents) : wageLoss false ts r c = 0 := rfl

/-- Under an employer-funded plan, a top-up paid to the individual is taxed like the insurer's payments. -/
theorem funded_top_up (r : Cents) (a : Cents) : wageLoss true [⟨a, true⟩] r 0 = r + a := by
  simp [wageLoss, employerFunded, planReceipts]

/-- `explain` concludes an inclusion exactly when there is one. -/
theorem explain_sound (r : Receipt) : (explain r).conclusion = decide (included r > 0) := rfl

end Canteen.ITA.EmployeeBenefitPlans
