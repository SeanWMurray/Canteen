import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S20.LendingReserves

/-!
# Regulations 8000, 8002, 8003, 8005 and 8006: a bank's prescribed reserve for designated-country exposures

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-8000-8006.txt`):

20(1)(l)(ii)(C) lets a lender deduct the percentage it claims of its *prescribed reserve amount* (`LendingReserves`).
Part LXXX prescribes it, for banks, for loans to countries the Superintendent's guidelines designate.

**8000(a)** For a bank, the lesser of (i) the general or specific provisions for designated-country exposures in its
annual report accepted by the Superintendent (or in its financial statements, if it is supervised but files no report),
and (ii) for its ordinary-course loans and lending assets reported as part of its total designated-country exposure for
those provisions, or acquired after 16 August 1990 and reported as such an exposure, the positive or negative amount
**45% (A + B) − (B + C)**: A their amortized cost (248(1), without its paragraphs (e) and (i)); B their discounts on
acquisition (principal then outstanding less amortized cost just after); C the 20(1)(l)(ii)(B) deductions for the year,
plus each loan's 20(1)(p) write-offs to date less its 12(1)(i) recoveries to date, if more. **(a.1)** Plus the same
formula for the Mexican Collateralized Par and Discount Bonds due 2019 (*specified loans*), with no cap.

**8002** (a) A share's principal amount is the part of its issue consideration still outstanding. (b) A loan taken in
exchange for another on whose disposition a loss was realized (included, for a loan that is not a specified loan, in the
provisionable assets reported) has the former loan's principal amount. (c) A specified loan that was in inventory at the
end of the previous year has as amortized cost its section 10 value then.

**8003** A bank that elected within 90 days of publication excludes loans it acquired before November 1988 from arm's
length persons.

**8005** A related person's loan that the bank reported as a designated-country exposure, that was acquired after 16
August 1990 in a series in which the bank or a related person disposed of a reported exposure at a deductible loss, and
whose amortized cost just after acquisition was less than 55% of its principal, is deemed the bank's, acquired when the
holder acquired it, at the holder's amortized cost; the holder's 20(1)(p) and 12(1)(i) amounts are deemed the bank's.

**8006** *Designated country*, *exposure*, *general* and *specific provisions* and *provisionable assets* are as in the
Superintendent's guidelines; they are given.

45% is rounded down.
-/

namespace Canteen.ITA.DesignatedCountryReserve

/-! ## Loans -/

/-- 8002(a): a loan, or a share that is a lending asset with its issue consideration still outstanding. -/
inductive Form where
  | loan
  | share (considerationOutstanding : Cents)
  deriving Repr, DecidableEq

/-- A loan or lending asset made or acquired in the ordinary course of the bank's business. -/
structure Loan where
  form : Form
  /-- The principal amount outstanding when the bank acquired it. -/
  principal : Cents
  /-- 8002(b): the former loan's principal immediately before, if this one was taken in exchange for one disposed of at
  a loss (included in the provisionable assets reported, unless a specified loan). -/
  exchangedFor : Option Cents
  /-- The amortized cost just after acquisition. -/
  costOnAcquisition : Cents
  /-- A: the amortized cost at the end of the year (248(1), without (e) and (i)). -/
  amortizedCost : Cents
  /-- 8002(c): a specified loan in inventory at the end of the previous year: its section 10 value then. -/
  inventoryValue : Option Cents
  /-- C(A): the 20(1)(l)(ii)(B) deduction for the year. -/
  specificReserve : Cents
  /-- C(B): the 20(1)(p) deductions and the 12(1)(i) inclusions for it, this year and before. -/
  writeOffs : Cents
  recoveries : Cents
  /-- 8000(a)(ii): reported as part of the total exposure for the provisions; or acquired after 16 August 1990 and
  reported as an exposure. -/
  inTotalExposure : Bool
  afterAugust1990 : Bool
  reportedExposure : Bool
  /-- 8006: a Mexican Collateralized Par or Discount Bond due 2019. -/
  specified : Bool
  /-- 8003: acquired before November 1988 from an arm's length person. -/
  preNovember1988ArmsLength : Bool
  deriving Repr, DecidableEq

/-- 8002(a), (b): the principal amount when acquired. -/
def Loan.principalOnAcquisition (l : Loan) : Cents :=
  match l.exchangedFor with
  | some p => p
  | none =>
    match l.form with
    | .share c => c
    | .loan => l.principal

/-- 8002(c): A, the amortized cost at the end of the year. -/
def Loan.cost (l : Loan) : Cents :=
  match l.inventoryValue with
  | some v => if l.specified then v else l.amortizedCost
  | none => l.amortizedCost

/-- B: the discount on acquisition. -/
def Loan.discount (l : Loan) : Cents := l.principalOnAcquisition - l.costOnAcquisition

/-- C: the year's specific reserve, plus write-offs to date less recoveries to date. -/
def Loan.charged (l : Loan) : Cents := l.specificReserve + (l.writeOffs - l.recoveries)

/-- 8000(a)(ii), 8003: the loan counts in the formula for exposures. -/
def Loan.exposure (elected : Bool) (l : Loan) : Bool :=
  !l.specified && (l.inTotalExposure || (l.afterAugust1990 && l.reportedExposure)) &&
    !(elected && l.preNovember1988ArmsLength)

/-- 8000(a)(ii): 45% (A + B) − (B + C) over some loans. -/
def formula (ls : List Loan) : Int :=
  let a := (ls.map Loan.cost).sum
  let b := (ls.map Loan.discount).sum
  let c := (ls.map Loan.charged).sum
  ((45 * (a + b) / 100 : Nat) : Int) - (b + c)

/-! ## Related holders, 8005 -/

/-- 8005: a loan held by a person related to the bank. -/
structure RelatedLoan where
  loan : Loan
  /-- (a): reported by the bank as a designated-country exposure for the year. -/
  reportedByBank : Bool
  /-- (b): acquired after 16 August 1990 in a series in which the bank or a related person disposed of a loan reported
  as an exposure for the preceding year, a loss on which would be deductible. -/
  replacementSeries : Bool
  deriving Repr, DecidableEq

/-- 8005(c): the amortized cost just after acquisition was less than 55% of the principal. -/
def RelatedLoan.deepDiscount (r : RelatedLoan) : Bool :=
  decide (100 * r.loan.costOnAcquisition < 55 * r.loan.principalOnAcquisition)

/-- 8005: the loan is deemed the bank's. -/
def RelatedLoan.deemed (r : RelatedLoan) : Bool := r.reportedByBank && r.replacementSeries && r.deepDiscount

/-- 8005(d): as the bank's: acquired when the holder acquired it, at the holder's amortized cost, reported as an
exposure. -/
def RelatedLoan.asBanks (r : RelatedLoan) : Loan := { r.loan with afterAugust1990 := true, reportedExposure := true }

/-! ## The prescribed reserve amount, 8000 -/

/-- A bank's year. -/
structure Bank where
  /-- 8000(a): a bank (the amount is nil for other lenders). -/
  isBank : Bool
  /-- (a)(i): the provisions for designated-country exposures in the annual report accepted by the Superintendent or,
  if supervised and not required to file one, the financial statements. -/
  reportedProvisions : Cents
  /-- 8003: the election. -/
  elected : Bool
  loans : List Loan
  related : List RelatedLoan
  deriving Repr, DecidableEq

/-- Its loans, with the related holders' loans 8005 deems its own. -/
def Bank.allLoans (b : Bank) : List Loan := b.loans ++ (b.related.filter RelatedLoan.deemed).map RelatedLoan.asBanks

/-- (a)(ii): the formula for the exposures. -/
def Bank.exposureAmount (b : Bank) : Int := formula (b.allLoans.filter (Loan.exposure b.elected))

/-- (a.1): the formula for the specified loans. -/
def Bank.specifiedAmount (b : Bank) : Int := formula (b.allLoans.filter (·.specified))

/-- 8000: the prescribed reserve amount, positive or negative. -/
def Bank.prescribedReserve (b : Bank) : Int :=
  if b.isBank then min (b.reportedProvisions : Int) b.exposureAmount + b.specifiedAmount else 0

/-- For 20(1)(l)(ii)(C) (`LendingReserves.Year.prescribedReserve`): the amount, if positive. -/
def Bank.forLendingReserves (b : Bank) : Option Cents :=
  if 0 < b.prescribedReserve then some b.prescribedReserve.toNat else none

def explain (b : Bank) : Finding :=
  ⟨true, [⟨s!"Prescribed reserve amount {b.prescribedReserve} (cents): the lesser of the reported provisions and " ++
      s!"{b.exposureAmount}, plus {b.specifiedAmount} for the specified loans.", "ITR 8000; ITA 20(1)(l)(ii)(C)"⟩], []⟩

/-! ## Properties -/

/-- 8000(a): the exposure part never exceeds the reported provisions. -/
theorem capped (b : Bank) (h : b.isBank = true) (hs : b.specifiedAmount = 0) :
    b.prescribedReserve ≤ b.reportedProvisions := by
  simp only [Bank.prescribedReserve, h, ite_true, hs]; omega

/-- Only banks have one. -/
theorem banks_only (b : Bank) (h : b.isBank = false) : b.prescribedReserve = 0 := by
  simp [Bank.prescribedReserve, h]

/-- 8000(a)(ii): a loan bought at par and not written down or reserved contributes 45% of its cost, less nothing
more. -/
theorem par_loan (l : Loan) (hd : l.discount = 0) (hc : l.charged = 0) :
    formula [l] = ((45 * l.cost / 100 : Nat) : Int) := by
  simp [formula, hd, hc]

/-- 8003: an elected-out pre-1988 arm's length loan never counts. -/
theorem elected_out (l : Loan) (h : l.preNovember1988ArmsLength = true) : l.exposure true = false := by
  simp [Loan.exposure, h]

end Canteen.ITA.DesignatedCountryReserve
