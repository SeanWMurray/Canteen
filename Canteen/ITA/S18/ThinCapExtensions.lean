import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Answer

/-!
# Thin capitalization: trusts, non-residents, back-to-back loans and partnerships: 18(4) to (8), 12(1)(l.1)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-18-4-8-12-1-l.1.txt`):

**18(4)** A corporation or trust deducts no part of interest on outstanding debts to specified non-residents in the
proportion that the excess of their monthly average over 1.5 times its equity amount is of that average (subject to
(8)). **18(5)** A *specified shareholder* owns, with persons not at arm's length, 25% or more of the votes or of the
value of the shares (rights to acquire shares deemed exercised, rights to cause redemptions deemed exercised on others'
shares); a *specified beneficiary* has 25% or more of the value of the beneficial interests. *Outstanding debts to
specified non-residents* are debts to non-resident specified shareholders or beneficiaries, or to non-residents not
at arm's length with a specified shareholder or beneficiary, on which interest is deductible, except debts that are a
non-resident insurer's designated insurance property, used in an authorized foreign bank's Canadian banking business,
or funding a pertinent loan. The *equity amount* is (a) for a resident corporation, retained earnings plus specified
non-resident contributed surplus and paid-up capital; (b) for a resident trust, specified non-resident beneficiaries'
equity contributions plus tax-paid earnings, less distributions to them other than of income; (c) for a non-resident,
40% of the cost of its Canadian business property (or 216 property) less related debts.

**(5.1)** A person who became a specified shareholder or beneficiary only to safeguard a debt, under an arrangement to
cease being one, is not one. **(6), (6.1)** Back-to-back loans: where a taxpayer owes an arm's length intermediary that
(or a person not at arm's length with it) owes a specified non-resident a debt linked to the taxpayer's (limited
recourse, or entered into because of it), or holds a specified right granted by one, totalling at least 25% of the
taxpayer's debt (and cross-secured debts), the lesser of the intermediary debt and its proportionate share of the
taxpayer's debt is owed to the specified non-resident, with interest A × B/C, and the interest denied by (4) is paid to
it for Part XIII. **(7)** Each partner owes its specified proportion of the partnership's debts and pays the deductible
interest on them; **12(1)(l.1)** it includes the partnership's interest on its debt amount times the (4) proportion,
less related FAPI. **(8)** Interest to a controlled foreign affiliate denied by (4) is deductible to the extent FAPI
under 91(1) is in respect of it.

Ownership, relatedness and the link and safeguarding tests are facts or judgment calls; averages are given.
-/

namespace Canteen.ITA.ThinCapExtensions

open Canteen

/-- 25% or more. -/
def quarter (part whole : Cents) : Bool := 4 * part ≥ whole

/-- 18(5) "specified shareholder": votes or value (with persons not at arm's length and rights deemed exercised),
unless (5.1) applies. -/
def specifiedShareholder (votes totalVotes value totalValue : Nat) (safeguard : Answer := .fact false) : Bool :=
  !safeguard.value && (quarter votes totalVotes || quarter value totalValue)

/-- 18(5) "specified beneficiary". -/
def specifiedBeneficiary (interest totalInterests : Cents) (safeguard : Answer := .fact false) : Bool :=
  !safeguard.value && quarter interest totalInterests

inductive Lender where
  /-- (a)(i)(A): a specified non-resident shareholder or beneficiary. -/
  | specifiedNonResident
  /-- (a)(i)(B): a non-resident not at arm's length with a specified shareholder or beneficiary. -/
  | relatedNonResident
  /-- (b)(i)(A): a non-resident insurer, as designated insurance property. -/
  | insurerDesignated
  /-- (b)(i)(B): an authorized foreign bank, in its Canadian banking business. -/
  | foreignBankBusiness
  /-- (b)(ii): funding a pertinent loan or indebtedness. -/
  | pertinentFunding
  | other
  deriving Repr, DecidableEq, Inhabited

def Lender.counts : Lender → Bool
  | .specifiedNonResident | .relatedNonResident => true
  | _ => false

/-- (5) "equity amount" (b): a resident trust. -/
def trustEquity (contributions taxPaidEarnings distributions : Cents) : Cents :=
  contributions + taxPaidEarnings - distributions

/-- (5) "equity amount" (c): a non-resident corporation or trust. -/
def nonResidentEquity (propertyCost debts : Cents) : Cents := (propertyCost - debts) * 40 / 100

/-- (4): the interest denied, given the average outstanding debts and the equity amount. -/
def denied (interest averageDebt equity : Cents) : Cents :=
  if averageDebt = 0 then 0 else interest * (2 * averageDebt - 3 * equity) / (2 * averageDebt)

/-- (8): the part of the denied interest to a controlled foreign affiliate deductible against FAPI in respect of it. -/
def cfaRelief (deniedInterest fapi : Cents) : Cents := min deniedInterest fapi

/-- 18(6): the taxpayer's debt to an intermediary and the intermediary's linked debts to non-residents. -/
structure BackToBack where
  particular : Cents
  /-- (b): the intermediary is a non-arm's-length Canadian resident, or itself a specified non-resident lender. -/
  excludedIntermediary : Bool := false
  /-- (c): the link (limited recourse, or owing because of it, or a specified right). -/
  linked : Answer
  /-- Intermediary debts, or specified-right property values, by non-resident; true for a specified non-resident. -/
  intermediaryDebts : List (Nat × Cents × Bool)
  /-- (d)(ii): the taxpayer's other cross-secured debts to the intermediary. -/
  crossSecured : Cents := 0
  deriving Repr

def BackToBack.total (b : BackToBack) : Cents := (b.intermediaryDebts.map (·.2.1)).sum

def BackToBack.applies (b : BackToBack) : Bool :=
  !b.excludedIntermediary && b.linked.value && quarter b.total (b.particular + b.crossSecured)

/-- (6.1)(a)(i): the part of the debt deemed owed to non-resident `n`. -/
def BackToBack.deemedDebt (b : BackToBack) (n : Nat) : Cents :=
  if !b.applies || b.total = 0 then 0
  else match b.intermediaryDebts.find? (·.1 == n) with
    | some (_, d, true) => min d (b.particular * d / b.total)
    | _ => 0

/-- (6.1)(a)(ii): A × B/C, the interest deemed paid to the non-resident. -/
def deemedInterest (interest deemedAverage particularAverage : Cents) : Cents :=
  if particularAverage = 0 then 0 else interest * deemedAverage / particularAverage

/-- (7): a member's debt amount. -/
def debtAmount (debt proportion totalProportion : Cents) : Cents :=
  if totalProportion = 0 then 0 else debt * proportion / totalProportion

/-- 12(1)(l.1): A × B/C − D. -/
def partnershipInclusion (interest excess average fapi : Cents) : Cents :=
  (if average = 0 then 0 else interest * excess / average) - fapi

/-! ## Results -/

/-- Debt within 1.5 times equity: nothing denied. -/
theorem within_ratio (i d e : Cents) (h : 2 * d ≤ 3 * e) : denied i d e = 0 := by
  unfold denied
  split
  · rfl
  · rw [Nat.sub_eq_zero_of_le h, Nat.mul_zero, Nat.zero_div]

theorem denied_le (i d e : Cents) : denied i d e ≤ i := by
  unfold denied
  split
  · exact Nat.zero_le _
  · rename_i h
    apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm (2 * d) i]
    exact Nat.mul_le_mul_left i (Nat.sub_le _ _)

/-- (5.1): a safeguarding shareholder is not a specified shareholder. -/
theorem safeguard_not_specified (v tv x tx : Nat) (j : String) :
    specifiedShareholder v tv x tx (.judged j true) = false := by
  simp [specifiedShareholder, Answer.value]

theorem not_applies_zero (b : BackToBack) (n : Nat) (h : b.applies = false) : b.deemedDebt n = 0 := by
  simp [BackToBack.deemedDebt, h]

/-- The amount deemed owed to a non-resident never exceeds its intermediary debt. -/
theorem deemed_le_intermediary (b : BackToBack) (n m : Nat) (d : Cents) (hf : b.intermediaryDebts.find? (·.1 == n) = some (m, d, true)) :
    b.deemedDebt n ≤ d := by
  unfold BackToBack.deemedDebt
  split
  · exact Nat.zero_le _
  · rw [hf]; exact Nat.min_le_left _ _

theorem cfaRelief_le (d f : Cents) : cfaRelief d f ≤ d := Nat.min_le_left _ _

theorem nonResident_lender_only (l : Lender) (h : l.counts = true) :
    l = .specifiedNonResident ∨ l = .relatedNonResident := by
  cases l <;> simp_all [Lender.counts]

def explain (b : BackToBack) : Finding :=
  ⟨b.applies,
    [⟨if quarter b.total (b.particular + b.crossSecured) then "Linked intermediary debts reach 25% of the debt."
      else "Under 25%.", "ITA 18(6)(d)"⟩] ++
    b.intermediaryDebts.map (fun p =>
      ⟨s!"Deemed owed to non-resident {p.1}: {formatCents (b.deemedDebt p.1)}.", "ITA 18(6.1)(a)(i)"⟩),
    b.linked.judgments⟩

end Canteen.ITA.ThinCapExtensions
