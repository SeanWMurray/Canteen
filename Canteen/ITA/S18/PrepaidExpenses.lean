import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Date

/-!
# Subsection 18(9): prepaid expenses

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-18-9.txt`, `statute/ITA-18-9.02.txt` and
`statute/ITA-20-1-c-20-3.txt`):

**18(9)(a)** In computing income from a business or property (other than on the 28(1) cash method), no
deduction for an outlay or expense to the extent it can reasonably be regarded as made (i) for services
to be rendered after the end of the year, (ii) for interest, taxes, rent or royalties for a period after
the end of the year, (iii) for insurance for a period after the end of the year, or (iv) for a designated
employee benefit to be provided after the end of the year. **(b)** The part that would otherwise have
been deductible is deductible in the later year to which it can reasonably be considered to relate,
except interest prepaid by a corporation, partnership or trust.

**(a)(ii)** does not reach an insurer's taxes on the premiums of non-cancellable or guaranteed renewable accident and
sickness policies, or of life policies other than group term life for 12 months or less; **(iii)** does not reach (A)
an insurer's reinsurance, or (B) group term life insurance on an individual where part of the consideration is for a
period ending more than 13 months after it is paid ((iv) yields to (B) too). **(9.02)** An insurer's outlay to acquire
a policy before it is issued is for services rendered in the year it is issued. **20(1)(c)** Interest of a
corporation, partnership or trust, which (b) does not carry forward, is deductible in the year it is payable in respect
of, for a taxpayer that deducts interest as it accrues.

An outlay is allocated to the days of the period it covers, and each taxation year deducts the share of its days,
rounded down. An excepted outlay is deducted in the year paid (if otherwise deductible). The 144.1(4) to (7) limits on
designated employee benefits are in `EmployeeHealthTrusts`; (c) is for the repealed section 37.1, (9.01) for premiums
paid from 1994 to 1996; (d) and (e) are in `PrepaidResearch`. Whether interest is deducted as it accrues is given.
-/

namespace Canteen.ITA.PrepaidExpenses

inductive Kind where
  | services
  | interest
  | taxes
  | rent
  | royalties
  | insurance
  /-- (a)(iv): a designated employee benefit (144.1(1)). -/
  | employeeBenefit
  deriving Repr, DecidableEq, Inhabited

structure Outlay where
  description : String
  kind : Kind
  amount : Cents
  /-- The period it is for, first and last days. -/
  periodStart : Date
  periodEnd : Date
  /-- (a)(ii): an insurer's tax on premiums of non-cancellable or guaranteed renewable accident and sickness policies,
  or of life policies other than group term life for 12 months or less. -/
  insurerPremiumTax : Bool := false
  /-- (a)(iii)(A): an insurer's consideration for reinsurance. -/
  reinsurance : Bool := false
  /-- (a)(iii)(B): group term life insurance, part of it for a period ending more than 13 months after payment. -/
  longGroupTermLife : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (a)(ii), (iii)(A), (B): outside 18(9)(a). -/
def Outlay.excepted (o : Outlay) : Bool :=
  (o.kind == .taxes && o.insurerPremiumTax) ||
  ((o.kind == .insurance || o.kind == .employeeBenefit) && o.longGroupTermLife) ||
  (o.kind == .insurance && o.reinsurance)

/-- A taxation year, first and last days. -/
structure TaxYear where
  start : Date
  finish : Date
  deriving Repr, DecidableEq, Inhabited

def Outlay.days (o : Outlay) : Nat := o.periodEnd.toDays + 1 - o.periodStart.toDays

/-- The days of the outlay's period within the taxation year. -/
def Outlay.overlap (o : Outlay) (y : TaxYear) : Nat :=
  min o.periodEnd.toDays y.finish.toDays + 1 - max o.periodStart.toDays y.start.toDays

/-- The part that relates to the taxation year. -/
def Outlay.share (o : Outlay) (y : TaxYear) : Cents := if o.days = 0 then 0 else o.amount * min (o.overlap y) o.days / o.days

/-- The part for the days of the period up to the end of the taxation year. -/
def Outlay.upTo (o : Outlay) (y : TaxYear) : Cents :=
  if o.days = 0 then 0 else o.amount * min (min o.periodEnd.toDays y.finish.toDays + 1 - o.periodStart.toDays) o.days / o.days

/-- 18(9)(a), (b): deductible in the year, for an outlay made in `paidIn`. In the year paid, the share of
that year and of any earlier days of the period; later, the year's share (for interest of a
corporation, partnership or trust, nothing under (b)). -/
def Outlay.deduction (o : Outlay) (paidIn y : TaxYear) (entity : Bool) (accrual : Bool := false) : Cents :=
  if o.excepted then (if y == paidIn then o.amount else 0)
  else if y == paidIn then o.upTo y
  else if y.start.toDays > paidIn.finish.toDays then
    (if entity && o.kind == .interest && !accrual then 0 else o.share y)
  else 0

/-- (9.02): an insurer's outlay to acquire a policy, as services rendered on the day it is issued. -/
def acquisitionOutlay (description : String) (amount : Cents) (issued : Date) : Outlay :=
  { description, kind := .services, amount, periodStart := issued, periodEnd := issued }

structure Facts where
  year : TaxYear
  /-- The taxpayer is a corporation, partnership or trust (for prepaid interest under (b)). -/
  entity : Bool := true
  /-- Outlays, each with the taxation year it was paid in. -/
  outlays : List (Outlay × TaxYear) := []
  /-- 20(1)(c): interest is deducted as it accrues (payable in respect of the year). -/
  accrualInterest : Bool := false
  deriving Repr, DecidableEq, Inhabited

def deduction (f : Facts) : Cents :=
  (f.outlays.map fun (o, p) => o.deduction p f.year f.entity f.accrualInterest).sum

def explain (f : Facts) : Finding :=
  let c := formatCents
  let steps : List Step := f.outlays.map fun (o, p) =>
    ⟨s!"{o.description}: {c o.amount} for {o.days} days from {o.periodStart}; {min (o.overlap f.year) o.days} of them in the year: " ++
      s!"{c (o.deduction p f.year f.entity f.accrualInterest)} deducted now.",
      if f.year == p then "ITA 18(9)(a)" else "ITA 18(9)(b)"⟩
  ⟨deduction f > 0, steps ++ [⟨s!"Prepaid expenses deducted in the year: {c (deduction f)}.", "ITA 18(9)"⟩], []⟩

/-! ## Truths -/

theorem Outlay.share_le (o : Outlay) (y : TaxYear) : o.share y ≤ o.amount := by
  unfold Outlay.share; split
  · exact Nat.zero_le _
  · rename_i h
    calc o.amount * min (o.overlap y) o.days / o.days ≤ o.amount * o.days / o.days :=
          Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.min_le_right _ _))
      _ = o.amount := Nat.mul_div_cancel _ (Nat.pos_of_ne_zero h)

/-- A period entirely within the year: all of it. -/
theorem Outlay.within (o : Outlay) (y : TaxYear) (h1 : y.start.toDays ≤ o.periodStart.toDays) (h2 : o.periodEnd.toDays ≤ y.finish.toDays)
    (h3 : o.periodStart.toDays ≤ o.periodEnd.toDays) : o.share y = o.amount := by
  have hd : o.days ≠ 0 := by unfold Outlay.days; omega
  have ho : o.overlap y = o.days := by
    unfold Outlay.overlap Outlay.days
    rw [Nat.min_eq_left h2, Nat.max_eq_left h1]
  simp only [Outlay.share, hd, ite_false, ho, Nat.min_self]
  exact Nat.mul_div_cancel _ (Nat.pos_of_ne_zero hd)

/-- An excepted outlay is deducted only in the year paid, in full. -/
theorem excepted_all_at_once (o : Outlay) (p y : TaxYear) (e : Bool) (h : o.excepted = true) :
    o.deduction p y e = if y == p then o.amount else 0 := by
  simp [Outlay.deduction, h]

end Canteen.ITA.PrepaidExpenses
