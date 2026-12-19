import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Pensions, benefits, retiring allowances and death benefits (56(1)(a), 60(j.1), 248(1))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-56-1-a-60-j.1-248-1-death-benefit.txt`):

**56(1)(a)** Income includes amounts received as (i) a superannuation or pension benefit, including Old Age Security
and provincial equivalents, Canada and provincial pension plan benefits, specified pension plan payments and foreign
retirement arrangement payments (except as they would not be taxed in that country), but not the part of an employee
benefit plan or RCA benefit taxed under 6(1)(g) or 56(1)(x) or (z), a CPP death benefit under section 71 (taxed to the
estate), or a return of contributions under 147.1(19) not deducted; (ii) a retiring allowance (other than from an
employee benefit plan, RCA or salary deferral arrangement); (iii) a death benefit; (iv) Employment Insurance benefits;
(vii) Quebec parental insurance benefits; and (viii) certain Veterans Well-being Act income replacement benefits.
**248(1) "death benefit"** is the total received after an employee's death in recognition of their service, less (a)
for the only surviving spouse or common-law partner who receives one, the lesser of the amount and $10,000 less what
they received in earlier years; or (b) for anyone else, the lesser of the amount and the share of $10,000 (less what
the spouse received) that the amount is of all amounts received by people other than the spouse. **"retiring
allowance"** is an amount received on retirement in recognition of long service, or for loss of an office or
employment (including damages), other than a pension or death benefit. **60(j.1)** A taxpayer deducts the designated
part of a retiring allowance from an employer, or from an RCA the employer funded, up to (ii) $2,000 for each year
before 1996 of employment with the employer or a related person, plus $1,500 for each year before 1989 in which
employer pension or DPSP contributions had not vested, less amounts so deducted before; and (iii) what was paid to an
RPP or to the taxpayer's own RRSP in the year or within 60 days after it.

Each receipt's kind, the excluded parts, the years of service and vesting, and the contributions are given.
-/

namespace Canteen.ITA.PensionIncome

open Canteen

inductive Kind where
  /-- (a)(i): a superannuation or pension benefit, OAS, CPP or QPP, or a specified pension plan payment;
  `excluded` the parts in (D) to (G). -/
  | pension (excluded : Cents := 0)
  /-- (a)(i)(C.1): a foreign retirement arrangement payment; `taxedThere` if a resident there would be taxed on it. -/
  | foreignArrangement (taxedThere : Bool)
  /-- (a)(ii): a retiring allowance; `fromPlan` if out of an EBP, RCA or SDA (taxed under other rules). -/
  | retiringAllowance (fromPlan : Bool := false)
  /-- (a)(iii): a death benefit, after its 248(1) exemption. -/
  | deathBenefit
  /-- (a)(iv), (vii), (viii): Employment Insurance, Quebec parental insurance or veterans' income replacement. -/
  | benefit
  deriving Repr, DecidableEq, Inhabited

structure Receipt where
  kind : Kind
  amount : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 56(1)(a): the amount included. -/
def included (r : Receipt) : Cents :=
  match r.kind with
  | .pension e => r.amount - e
  | .foreignArrangement t => if t then r.amount else 0
  | .retiringAllowance p => if p then 0 else r.amount
  | .deathBenefit | .benefit => r.amount

/-- 248(1) "death benefit", (a): the surviving spouse's exemption. -/
def spouseExemption (received earlier : Cents) : Cents := min received (1000000 - earlier)

/-- 248(1) "death benefit", (b): another recipient's exemption; `spouseTotal` is all the spouse received, `othersTotal`
all that people other than the spouse received. -/
def otherExemption (received spouseTotal othersTotal : Cents) : Cents :=
  if othersTotal = 0 then 0 else min received ((1000000 - spouseTotal) * received / othersTotal)

/-- The death benefit included, after the exemption. -/
def deathBenefit (received exemption : Cents) : Cents := received - exemption

structure Transfer where
  /-- The retiring allowance included under 56(1)(a)(ii) or (x), and designated. -/
  designated : Cents
  /-- (ii)(A): years before 1996 employed by the employer or a related person. -/
  yearsBefore1996 : Nat
  /-- (ii)(B): years before 1989 among them. -/
  yearsBefore1989 : Nat
  /-- (ii)(B): the equivalent years before 1989 in which employer pension or DPSP contributions vested. -/
  vestedYears : Nat
  /-- (ii)(C): amounts deducted before for this retiree. -/
  deductedBefore : Cents := 0
  /-- (iii): paid to an RPP or the taxpayer's RRSP in the year or within 60 days after. -/
  contributed : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 60(j.1)(ii): the eligible part. -/
def eligible (t : Transfer) : Cents :=
  200000 * t.yearsBefore1996 + 150000 * (t.yearsBefore1989 - t.vestedYears) - t.deductedBefore

/-- 60(j.1): the deduction. -/
def transferDeduction (t : Transfer) : Cents := min t.designated (min (eligible t) t.contributed)

def explain (t : Transfer) : Finding :=
  let f := formatCents
  ⟨transferDeduction t > 0,
    [⟨s!"Eligible retiring allowance {f (eligible t)}: $2,000 for each of {t.yearsBefore1996} years before 1996 and $1,500 for each of {t.yearsBefore1989 - t.vestedYears} unvested years before 1989.",
      "ITA 60(j.1)(ii)"⟩,
     ⟨s!"Deducted {f (transferDeduction t)}, limited to {f t.contributed} contributed to an RPP or RRSP.",
      "ITA 60(j.1)(iii)"⟩],
    ["the years of service and vesting", "the contributions"]⟩

/-! ## Truths -/

/-- No receipt is included at more than its amount. -/
theorem included_le (r : Receipt) : included r ≤ r.amount := by
  unfold included; split
  · exact Nat.sub_le _ _
  · split <;> first | exact Nat.le_refl _ | exact Nat.zero_le _
  · split <;> first | exact Nat.le_refl _ | exact Nat.zero_le _
  · exact Nat.le_refl _
  · exact Nat.le_refl _

/-- The surviving spouse never shelters more than $10,000. -/
theorem spouse_le (received earlier : Cents) : spouseExemption received earlier ≤ 1000000 :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.sub_le _ _)

/-- A death benefit of $10,000 or less to the only spouse, as the first received, is tax-free. -/
theorem small_spouse (received : Cents) (h : received ≤ 1000000) : deathBenefit received (spouseExemption received 0) = 0 := by
  have key : ∀ r : Nat, r ≤ 1000000 → r - min r (1000000 - 0) = 0 := by intro r h; omega
  exact key _ h

/-- The transfer never exceeds what went into an RPP or RRSP. -/
theorem transfer_le (t : Transfer) : transferDeduction t ≤ t.contributed :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_right _ _)

/-- No service before 1996 means no transfer. -/
theorem no_service (t : Transfer) (h : t.yearsBefore1996 = 0) (h2 : t.yearsBefore1989 = 0) : transferDeduction t = 0 := by
  simp [transferDeduction, eligible, h, h2]

/-- `explain` concludes a deduction exactly when there is one. -/
theorem explain_sound (t : Transfer) : (explain t).conclusion = decide (transferDeduction t > 0) := rfl

end Canteen.ITA.PensionIncome
