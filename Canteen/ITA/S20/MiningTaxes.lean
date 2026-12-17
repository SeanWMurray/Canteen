import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S152.Reassessment

/-!
# Provincial mining taxes: 20(1)(v) and Regulation 3900

*Income Tax Act* and *Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in
`statute/ITA-20-1-v-ITR-3900.txt`):

**20(1)(v)** A taxpayer deducts in computing income from a business or property the amount allowed by regulation for
taxes on income from mining operations.

**Regulation 3900(1)** *Mining operations* are (a) extracting or producing mineral ore (including an unprocessed
mineral or mineral-bearing substance) from a mine (including a quarry); (b) transporting it to the point of egress from
the mine; and (c) processing it (including beneficiation, smelting and refining) to the prime metal stage or its
equivalent, or, for iron ore, no further than the pellet stage or its equivalent. Income from mining operations in a
province is that income as computed under the provincial law imposing the eligible tax. A *non-Crown royalty* is a
royalty contingent on, or computed by reference to, a mine's production or the value of production from mining
operations in a province, other than one payable to the Crown in right of Canada or a province. **(2)** The amount
allowed for a year is the total of (a) eligible tax paid or payable on the taxpayer's income for the year from mining
operations, or on a non-Crown royalty included in its income for the year; (b) eligible tax paid in the year on such
income or royalty of an earlier year, if it was deductible for that year, has not been deducted for any year before
this one, and a reassessment of that year to allow it is barred by 152(4) to (5); and (c) interest on eligible tax in
(a) or (b) paid in the year to the province imposing the tax. **(3)** An eligible tax is (a) a tax on income from mining
operations in a province, levied under a provincial law, imposed only on persons engaged in mining operations in the
province, and paid or payable to the province, its agent, or a municipality in the province in lieu of taxes on
property (other than residential property); or (b) a tax on non-Crown royalties, levied under a provincial law, imposed
specifically on holders of non-Crown royalties on mining operations in the province, and paid or payable to the
province or its agent.

Amounts are in cents.
-/

namespace Canteen.ITA.MiningTaxes

open Canteen Canteen.ITA

/-! ## Mining operations and non-Crown royalties, 3900(1) -/

inductive Activity where
  /-- (a): extracting or producing mineral ore from or in a mine or quarry. -/
  | extraction
  /-- (b): transporting it to the point of egress from the mine (`toEgress := false`: beyond it). -/
  | transport (toEgress : Bool)
  /-- (c): processing; `beyondLimit`: past the prime metal stage (iron ore: past the pellet stage) or its equivalent. -/
  | processing (ironOre beyondLimit : Bool)
  /-- Anything else: fabrication, marketing, or transport off the mine. -/
  | other
  deriving Repr, DecidableEq, Inhabited

def Activity.mining : Activity → Bool
  | .extraction => true
  | .transport e => e
  | .processing _ beyond => !beyond
  | .other => false

inductive RoyaltyPayee where
  | crownCanada
  | crownProvince
  | other
  deriving Repr, DecidableEq, Inhabited

structure Royalty where
  /-- Contingent on, or computed by reference to, production or its value. -/
  productionBased : Bool
  payee : RoyaltyPayee
  deriving Repr, Inhabited

def Royalty.nonCrown (r : Royalty) : Bool := r.productionBased && r.payee == .other

/-! ## Eligible taxes, 3900(3) -/

inductive Basis where
  /-- (a): on income from mining operations in the province. -/
  | miningIncome
  /-- (b): on amounts received or receivable as a non-Crown royalty. -/
  | royalty
  deriving Repr, DecidableEq, Inhabited

inductive Payee where
  | province
  | provincialAgent
  /-- A municipality in the province, in lieu of taxes on property (`residential`: on residential property). -/
  | municipalityInLieu (residential : Bool)
  | other
  deriving Repr, DecidableEq, Inhabited

structure Tax where
  basis : Basis
  /-- (i): levied under a law of a province. -/
  provincialLaw : Bool := true
  /-- (a)(ii): imposed only on persons engaged in mining operations in the province; (b)(ii): imposed specifically on
  holders of non-Crown royalties on mining operations there. -/
  targeted : Bool := true
  payee : Payee := .province
  deriving Repr, Inhabited

/-- (iii): to whom an eligible tax may be paid. -/
def Payee.allowed (b : Basis) : Payee → Bool
  | .province | .provincialAgent => true
  | .municipalityInLieu residential => b == .miningIncome && !residential
  | .other => false

def Tax.eligible (t : Tax) : Bool := t.provincialLaw && t.targeted && t.payee.allowed t.basis

/-! ## The amount allowed, 3900(2) -/

/-- An eligible-tax liability on a year's income or royalty. -/
structure Liability where
  tax : Tax
  /-- The year whose mining income or non-Crown royalty it is on. -/
  incomeYear : Nat
  amount : Cents
  /-- The year it was paid, if it has been. -/
  paidYear : Option Nat := none
  /-- (b)(i): deductible for the earlier year (it was payable then). -/
  deductibleThen : Bool := true
  /-- (b)(ii): already deducted for a year before the current one. -/
  deductedBefore : Bool := false
  deriving Repr, Inhabited

/-- (b)(iii): the earlier year as assessed, for asking whether 152(4) to (5) bar a reassessment on the given day. -/
structure EarlierYear where
  four : Bool := false
  originalNotice : Date
  deriving Repr, Inhabited

/-- (b)(iii): no reassessment of the earlier year could take the deduction into account on that day. -/
def EarlierYear.barred (e : EarlierYear) (day : Date) : Bool :=
  !Reassessment.allowed e.four e.originalNotice day none false

/-- (a): eligible tax paid or payable on the year's own income or royalty. -/
def current (year : Nat) (ls : List Liability) : Cents :=
  ((ls.filter fun l => l.tax.eligible && l.incomeYear == year).map (·.amount)).sum

/-- (b): eligible tax on an earlier year's income or royalty, paid in the year, deductible then but not yet deducted,
and which a reassessment can no longer reach (`barred` says, for each earlier year, whether it is statute-barred). -/
def lateEligible (year : Nat) (barred : Nat → Bool) (l : Liability) : Bool :=
  l.tax.eligible && decide (l.incomeYear < year) && l.paidYear == some year && l.deductibleThen && !l.deductedBefore &&
    barred l.incomeYear

def late (year : Nat) (barred : Nat → Bool) (ls : List Liability) : Cents :=
  ((ls.filter (lateEligible year barred)).map (·.amount)).sum

structure InterestPayment where
  /-- On a tax in (a) or (b). -/
  onEligibleTax : Bool
  /-- Paid to the province imposing the tax (not, say, a municipality or a lender). -/
  toImposingProvince : Bool
  paidYear : Nat
  amount : Cents
  deriving Repr, Inhabited

/-- (c). -/
def interest (year : Nat) (is : List InterestPayment) : Cents :=
  ((is.filter fun i => i.onEligibleTax && i.toImposingProvince && i.paidYear == year).map (·.amount)).sum

/-- 3900(2), the 20(1)(v) deduction. -/
def allowed (year : Nat) (barred : Nat → Bool) (ls : List Liability) (is : List InterestPayment) : Cents :=
  current year ls + late year barred ls + interest year is

/-! ## Properties -/

/-- An ineligible tax adds nothing. -/
theorem ineligible_nothing (year : Nat) (barred : Nat → Bool) (l : Liability) (h : l.tax.eligible = false) :
    allowed year barred [l] [] = 0 := by
  simp [allowed, current, late, lateEligible, interest, h]

/-- A tax already deducted for an earlier year is never allowed again under (b). -/
theorem no_second_deduction (year : Nat) (barred : Nat → Bool) (l : Liability) (h : l.deductedBefore = true) :
    late year barred [l] = 0 := by
  simp [late, lateEligible, h]

/-- While the earlier year can still be reassessed, a late payment is not deducted in the year paid. -/
theorem open_year_not_late (year : Nat) (l : Liability) : late year (fun _ => false) [l] = 0 := by
  simp [late, lateEligible]

/-- Royalties to the Crown are never non-Crown royalties. -/
theorem crown_royalty (r : Royalty) (h : r.payee ≠ .other) : r.nonCrown = false := by
  cases r with
  | mk pb p => cases p <;> simp_all [Royalty.nonCrown]

def explain (year : Nat) (barred : Nat → Bool) (ls : List Liability) (is : List InterestPayment) : Finding :=
  ⟨decide (0 < allowed year barred ls is), [⟨s!"Mining taxes deducted for {year}: current " ++
    s!"{formatCents (current year ls)}, late {formatCents (late year barred ls)}, interest " ++
    s!"{formatCents (interest year is)}.",
    "ITA 20(1)(v); ITR 3900(2)"⟩], []⟩

end Canteen.ITA.MiningTaxes
