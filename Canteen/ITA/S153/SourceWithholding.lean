import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Withholding at source: what is withheld from, stock option bonuses, hardship and elections, overpayments, unknown
# owners and qualifying non-resident employers: 153(1), (1.01), (1.1) to (1.4), (3), (3.1), (4) to (9)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-153.txt`):

**153(1)** A payer of salary, wages and other remuneration (other than 212(5.1) actor amounts and a qualifying
non-resident employer's payments to qualifying non-resident employees), pensions, retiring allowances, death benefits,
fees for services (other than 115(2.3) and 212(5.1) amounts), registered plan payments, RCA contributions and
distributions, and the other listed amounts, withholds the prescribed amount and remits it at the prescribed time (a
prescribed person through a designated financial institution). **(1.01)** A 7(1) stock option benefit is a bonus,
except the part deductible under 110(1)(d) or 110(2.1)(b) and a deferred 7(1.1) benefit. **(1.1), (1.3), (1.31)** The
Minister may reduce withholding for undue hardship (but not because of pension splitting or a non-cash option benefit);
**(1.2)** a payee may elect more. **(1.4)** A remittance at least a day early counts as made through a financial
institution. **(3)** Amounts withheld are received by the payee. **(3.1)** Withholding on a salary overpayment made by
clerical, administrative or system error is undone if, within three years after the year, the payer elects and the
employee repays (or arranges to repay) the overpayment net of the withholding, before a corrected slip. **(4), (5)** A
taxpayer holding dividends, interest or proceeds for an unknown owner remits, within 60 days after the year, 33 1/3% of
the dividends, 50% of the interest and 50% of the proceeds net of disposal costs (unless already in its income),
deemed received by and withheld from the owner. **(6), (7)** A *qualifying non-resident employee* is treaty-resident,
treaty-exempt on the pay, and works in Canada under 45 days in the year or is present under 90 days in any 12 months; a
*qualifying non-resident employer* is treaty-resident (or would be if a body corporate), or a partnership with at least
90% of its income to such members ($1,000,000 assumed for nil income), and is certified. **(8), (9)** The Minister may
waive withholding on fees for treaty-protected business or business not in Canada. 153(1.02) to (1.05) (the 2020
wage subsidy) and (2) (pension splitting) are not encoded.

Amounts, days and the facts are given.
-/

namespace Canteen.ITA.SourceWithholding

open Canteen

/-! ## What is withheld from, 153(1), (8) -/

inductive Payment where
  | remuneration | pension | retiringAllowance | deathBenefit | servicesFee | registeredPlan | rcaContribution
  | other
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  payment : Payment
  /-- (1)(a)(i), (g): a 212(5.1) actor amount (or a 115(2.3) amount for fees). -/
  actorAmount : Bool := false
  /-- (1)(a)(ii): a qualifying non-resident employer paying a qualifying non-resident employee. -/
  qualifyingNonResidents : Bool := false
  /-- (8): a waiver for fees to a non-resident. -/
  waived : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Facts.withholds (f : Facts) : Bool :=
  match f.payment with
  | .remuneration => !f.actorAmount && !f.qualifyingNonResidents
  | .servicesFee => !f.actorAmount && !f.waived
  | .other => false
  | _ => true

/-! ## Stock option bonuses, 153(1.01) -/

/-- (1.01): the part of a 7(1) benefit withheld on as a bonus. -/
def optionBonus (benefit deduction110_1d deferred7_1_1 deduction110_2_1b : Cents) : Cents :=
  benefit - deduction110_1d - deferred7_1_1 - deduction110_2_1b

/-! ## Adjustments, 153(1.1) to (1.4) -/

/-- (1.1), (1.2): the amount withheld: the prescribed amount, or a lesser amount the Minister allows for hardship, plus
any amount the payee elects. -/
def withheld (prescribed : Cents) (hardshipAmount : Option Cents) (elected : Cents) : Cents :=
  (match hardshipAmount with
    | some h => min h prescribed
    | none => prescribed) + elected

/-- (1.4): a remittance a day early counts as made through a designated financial institution. -/
def throughInstitution (viaInstitution : Bool) (remittedDay dueDay : Nat) : Bool := viaInstitution || remittedDay + 1 ≤ dueDay

/-! ## Overpayments, 153(3.1) -/

/-- (3.1): the withholding on an error overpayment is undone if elected within three years and the employee repaid the
net overpayment, before a corrected slip. Returns what the employee owes back. -/
def overpaymentRepayable (overpayment withheldOnIt : Cents) (electedWithin3Years correctedSlipIssued : Bool) : Cents :=
  if electedWithin3Years && !correctedSlipIssued then overpayment - withheldOnIt else overpayment

/-! ## Unknown owners, 153(4) -/

/-- (4): the remittance for an unknown beneficial owner, due 60 days after the year. The amounts given exclude those
already included in the taxpayer's income or already remitted on. -/
def unknownOwner (dividends interest proceeds disposalCosts : Cents) : Cents :=
  dividends / 3 + interest / 2 + (proceeds - disposalCosts) / 2

/-! ## Qualifying non-residents, 153(6), (7) -/

/-- "qualifying non-resident employee". -/
def qualifyingEmployee (treatyResident treatyExempt : Bool) (workDaysInYear presenceDaysIn12Months : Nat) : Bool :=
  treatyResident && treatyExempt && (decide (workDaysInYear < 45) || decide (presenceDaysIn12Months < 90))

/-- "qualifying non-resident employer": treaty-resident (or would be), or a partnership with at least 90% of its income
to such members (nil income counting as $1,000,000, the members' shares given), and certified. -/
def qualifyingEmployer (treatyResident : Bool) (partnership : Option (Cents × Cents)) (certified : Bool) : Bool :=
  certified && match partnership with
    | some (treatyShare, total) => decide (10 * treatyShare ≥ 9 * (if total = 0 then 1000000_00 else total))
    | none => treatyResident

theorem withheld_hardship_le (p h : Cents) : withheld p (some h) 0 ≤ p := by
  simp [withheld, Nat.min_le_right]

theorem actor_not_withheld : ({ payment := .remuneration, actorAmount := true } : Facts).withholds = false := rfl

theorem qualifying_needs_cert (t : Bool) (p : Option (Cents × Cents)) : qualifyingEmployer t p false = false := by
  simp [qualifyingEmployer]

def explain (f : Facts) : Finding :=
  ⟨f.withholds,
    [⟨if f.withholds then "The payer must withhold and remit." else "No withholding is required.", "ITA 153(1)"⟩], []⟩

end Canteen.ITA.SourceWithholding
