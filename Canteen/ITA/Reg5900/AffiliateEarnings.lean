import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.Reg5900.SurplusAccounts

/-!
# A foreign affiliate's active business earnings and their adjustment: Regulation 5907(1) "earnings" (a) and 5907(2)

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-5907-1-earnings-2.txt`):

**5907(1) "earnings"** from an active business carried on in a country are (a)(i) its income or profit computed under
the income tax law of the affiliate's country of residence, if that law requires it to compute it, (ii) otherwise under
the law of the country where the business is carried on, if that law requires it, and (iii) otherwise its income under
Part I as if it were resident and carried on the business in Canada (without the debt forgiveness and certain other
rules), adjusted in each case under (2), (2.1), (2.2) and (2.9).

**5907(2)** To that earnings amount is added the part deducted in computing it of (a) income or profits tax, (b) if the
taxpayer establishes it, the excess of a deduction for an expenditure over the expenditure less earlier deductions for
it, (c) foreign accrual property losses, (d) capital losses and (e) losses of other years; and (f) revenue, income or
profit from the business in the country not required to be included by the relevant law (other than (f.1), (h) and (i)
amounts, and not from a disposition to a designated person or partnership under a rollover), and (f.1) government
assistance not otherwise included and not reducing an expenditure. Deducted is the part included of (g) income or
profits tax refunded, (h) capital gains and (i) foreign accrual property income; and (j) losses, outlays and expenses to
earn it that the relevant law does not let it deduct, or that relate to revenue added under (f), unless from a
disposition to a designated person under a loss deferral rule, a FAPI or capital loss, a capital expenditure (other
than interest), or income or profits tax; (k) repayments of (f.1) assistance; and (l) amounts reasonably considered
added under (f) for property acquired from a designated person and now disposed of.

Which law requires a computation, what was deducted or included in the earnings amount, and each item's character are
given. The designated person exceptions (5907(2.01), (2.011)) are in `DesignatedPersonExceptions`, (2.02), (2.03) in
`AffiliateEarningsRules`, (2.1) to (2.4) in `BookDepreciation` and (2.9) in `FreshStartEarnings`.
-/

namespace Canteen.ITA.AffiliateEarnings

open Canteen

/-- 5907(1) "earnings" (a)(i) to (iii): the law the earnings amount is computed under. -/
inductive Basis where
  | residenceLaw
  | businessCountryLaw
  | partI
  deriving Repr, DecidableEq, Inhabited

def basis (requiredByResidence requiredByBusinessCountry : Bool) : Basis :=
  if requiredByResidence then .residenceLaw else if requiredByBusinessCountry then .businessCountryLaw else .partI

/-- (2)(b): a deduction for an expenditure, the expenditure, and earlier deductions for it. -/
structure Depreciation where
  deducted : Cents
  expenditure : Cents
  earlier : Cents := 0
  established : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- (2)(b): the part of the deduction beyond the unclaimed expenditure. -/
def Depreciation.excess (d : Depreciation) : Cents := if d.established then d.deducted - (d.expenditure - d.earlier) else 0

/-- (2)(f): revenue from the business. -/
structure Revenue where
  amount : Cents
  /-- Required by the relevant law to be included for some year. -/
  includedUnderLaw : Bool := true
  /-- From a disposition to a designated person or partnership under a rollover. -/
  designatedRollover : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Revenue.added (r : Revenue) : Cents := if !r.includedUnderLaw && !r.designatedRollover then r.amount else 0

inductive ExpenseKind where
  | current
  | interest
  | capital
  | incomeTax
  /-- A foreign accrual property loss or capital loss ((c), (d)). -/
  | fapiOrCapitalLoss
  deriving Repr, DecidableEq, Inhabited

/-- (2)(j): a loss, outlay or expense incurred to earn the earnings amount. -/
structure Expense where
  amount : Cents
  kind : ExpenseKind := .current
  deductibleUnderLaw : Bool := true
  /-- Applicable to revenue added under (f). -/
  forAddedRevenue : Bool := false
  /-- From a disposition to a designated person or partnership under a loss deferral rule. -/
  designatedDeferral : Bool := false
  deriving Repr, DecidableEq, Inhabited

def ExpenseKind.allowed : ExpenseKind → Bool
  | .current | .interest => true
  | _ => false

def Expense.deducted (e : Expense) : Cents :=
  if (!e.deductibleUnderLaw || e.forAddedRevenue) && !e.designatedDeferral && e.kind.allowed then e.amount else 0

structure Year where
  /-- The earnings amount computed under the relevant law (a loss negative). -/
  amount : Int
  /-- Deducted in computing it: (a) to (e). -/
  taxDeducted : Cents := 0
  depreciation : List Depreciation := []
  fapiLossesDeducted : Cents := 0
  capitalLossesDeducted : Cents := 0
  otherYearLossesDeducted : Cents := 0
  /-- (f), (f.1). -/
  revenues : List Revenue := []
  assistance : Cents := 0
  /-- Included in computing it: (g) to (i). -/
  taxRefundsIncluded : Cents := 0
  capitalGainsIncluded : Cents := 0
  fapiIncluded : Cents := 0
  /-- (j), (k), (l). -/
  expenses : List Expense := []
  assistanceRepaid : Cents := 0
  designatedReversal : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 5907(2)(a) to (f.1). -/
def Year.additions (y : Year) : Cents :=
  y.taxDeducted + (y.depreciation.map (·.excess)).sum + y.fapiLossesDeducted + y.capitalLossesDeducted +
    y.otherYearLossesDeducted + (y.revenues.map (·.added)).sum + y.assistance

/-- 5907(2)(g) to (l). -/
def Year.deductions (y : Year) : Cents :=
  y.taxRefundsIncluded + y.capitalGainsIncluded + y.fapiIncluded + (y.expenses.map (·.deducted)).sum +
    y.assistanceRepaid + y.designatedReversal

/-- The earnings (or, negative, the loss) from the active business. -/
def Year.earnings (y : Year) : Int := y.amount + y.additions - y.deductions

/-- Feed into the surplus accounts as active business earnings carried on in a designated treaty country (or
elsewhere). -/
def toSurplus (y : Year) (treatyCountry resident : Bool) (tax : Cents) : SurplusAccounts.Year :=
  if treatyCountry then { residentInTreatyCountry := resident, activeInTreatyCountries := y.earnings, exemptTax := tax }
  else { residentInTreatyCountry := resident, activeElsewhere := y.earnings, taxableTax := tax }

def explain (y : Year) : Finding :=
  let c := formatCents
  ⟨decide (0 < y.earnings), [
    ⟨s!"Earnings amount {y.amount}¢, plus {c y.additions} added back, less {c y.deductions} taken out: earnings {y.earnings}¢.",
      "ITR 5907(1) \"earnings\" (a), 5907(2)"⟩], []⟩

/-! ## Truths -/

/-- Where the residence country requires the computation, its law governs. -/
theorem residence_first (b : Bool) : basis true b = .residenceLaw := rfl

private theorem cap_arith (a r : Nat) : a - (a - r) ≤ r := by omega

/-- A deduction for an expenditure, after (b), never exceeds the part of the expenditure not deducted before. -/
theorem depreciation_capped (d : Depreciation) (h : d.established = true) :
    d.deducted - d.excess ≤ d.expenditure - d.earlier := by
  simp only [Depreciation.excess, h, ite_true]; exact cap_arith _ _

/-- A capital expenditure (other than interest) and income tax are never taken out under (j). -/
theorem capital_ignored (e : Expense) (h : e.kind = .capital ∨ e.kind = .incomeTax) : e.deducted = 0 := by
  rcases h with h | h <;> simp [Expense.deducted, h, ExpenseKind.allowed]

/-- Revenue rolled over to a designated person is never added under (f). -/
theorem rollover_ignored (r : Revenue) (h : r.designatedRollover = true) : r.added = 0 := by
  simp [Revenue.added, h]

private theorem shift (a t x d : Int) : (a - t) + (x + t) - d = a + x - d := by omega

/-- Income tax deducted in the earnings amount is added back: earnings do not depend on whether the foreign law lets the
tax be deducted. -/
theorem tax_neutral (y : Year) (t : Cents) :
    ({ y with amount := y.amount - t, taxDeducted := y.taxDeducted + t } : Year).earnings = y.earnings := by
  simp only [Year.earnings, Year.additions, Year.deductions]
  push_cast
  omega

/-- `explain` concludes whether there are positive earnings. -/
theorem explain_sound (y : Year) : (explain y).conclusion = decide (0 < y.earnings) := rfl

end Canteen.ITA.AffiliateEarnings
