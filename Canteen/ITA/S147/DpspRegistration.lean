import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Deferred profit sharing plans: conditions for registration (147(2) to (4))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-147-2-4-dpsp-registration.txt`):

**147(2)** The Minister accepts a profit sharing plan for registration only if (a) each payment to the trustee is
allocated in the year received to the beneficiaries for whom it was paid; (a.1) the only contributions are the
employer's, for its employee beneficiaries, and 147(19) transfers; (b) nothing is paid to a beneficiary by way of loan;
(c) no funds are invested in debt of a contributing employer or a corporation not at arm's length with it, (d) nor in
shares of a corporation at least half of whose property is such debt; (e) no right under the plan can be surrendered or
assigned, except on a division of property on breakdown of a spousal relationship; (f) every trustee is resident in
Canada; (g) without a trust company as trustee, there are at least 3 individual trustees; (h) income, gains and losses
are allocated within 90 days after the year; (i) amounts vest no later than when the beneficiary completes 24
consecutive months in the plan (5 years for amounts allocated before 1991); (i.1) forfeited amounts are paid to the
employers or reallocated by the end of the following year; (j) the trustee informs new beneficiaries of their rights in
writing; (k) vested amounts become payable by the end of the year the beneficiary turns 71 and within 90 days after
death, leaving the participating employers, or the plan ending, though the beneficiary may elect equal instalments over
no more than 10 years or an annuity starting by 71 with a guarantee of no more than 15 years; (k.1) no other benefit or
loan is conferred; (k.2) no one related to the employer, or a specified shareholder or someone related to one, may
become a beneficiary; and (l) the regulations are met. **(3)** An employees profit sharing plan becomes a DPSP only
once all its trust's gains and losses before the application are allocated; **(4)** the Minister may fix those amounts
on request.

The terms of the plan and the facts about its trustees and beneficiaries are given.
-/

namespace Canteen.ITA.DpspRegistration

open Canteen

/-- The plan's terms and the facts about its trustees, as given. -/
structure Plan where
  allocatesPaymentsInYear : Bool
  onlyEmployerContributions : Bool
  noLoans : Bool
  noEmployerDebt : Bool
  noDebtHeavyShares : Bool
  nonAssignable : Bool
  trusteesResident : Bool
  trustCompanyTrustee : Bool
  individualTrustees : Nat
  allocatesIncomeWithin90Days : Bool
  /-- The longest period of consecutive membership, in months, before an allocated amount vests. -/
  vestingMonths : Nat
  forfeituresClearedNextYear : Bool
  informsNewBeneficiaries : Bool
  payableBy71And90Days : Bool
  /-- The longest instalment period the plan allows, in years. -/
  instalmentYears : Nat
  /-- The longest annuity guarantee the plan allows, in years. -/
  annuityGuaranteeYears : Nat
  annuityStartsBy71 : Bool
  noOtherBenefits : Bool
  excludesRelatedPersons : Bool
  meetsRegulations : Bool
  /-- For an employees profit sharing plan converting under 147(3): its past gains and losses are all allocated. -/
  priorGainsAllocated : Bool := true
  deriving Repr, DecidableEq

/-- Each condition: whether the plan meets it, and its citation. -/
def conditions (p : Plan) : List (Bool × String) :=
  [(p.allocatesPaymentsInYear, "ITA 147(2)(a)"),
   (p.onlyEmployerContributions, "ITA 147(2)(a.1)"),
   (p.noLoans, "ITA 147(2)(b)"),
   (p.noEmployerDebt, "ITA 147(2)(c)"),
   (p.noDebtHeavyShares, "ITA 147(2)(d)"),
   (p.nonAssignable, "ITA 147(2)(e)"),
   (p.trusteesResident, "ITA 147(2)(f)"),
   (p.trustCompanyTrustee || decide (3 ≤ p.individualTrustees), "ITA 147(2)(g)"),
   (p.allocatesIncomeWithin90Days, "ITA 147(2)(h)"),
   (decide (p.vestingMonths ≤ 24), "ITA 147(2)(i)"),
   (p.forfeituresClearedNextYear, "ITA 147(2)(i.1)"),
   (p.informsNewBeneficiaries, "ITA 147(2)(j)"),
   (p.payableBy71And90Days && decide (p.instalmentYears ≤ 10) && p.annuityStartsBy71 &&
      decide (p.annuityGuaranteeYears ≤ 15), "ITA 147(2)(k)"),
   (p.noOtherBenefits, "ITA 147(2)(k.1)"),
   (p.excludesRelatedPersons, "ITA 147(2)(k.2)"),
   (p.meetsRegulations, "ITA 147(2)(l)"),
   (p.priorGainsAllocated, "ITA 147(3)")]

/-- The citations of the conditions the plan fails. -/
def failures (p : Plan) : List String := ((conditions p).filter (fun c => !c.1)).map Prod.snd

/-- Whether the Minister may accept the plan for registration. -/
def registrable (p : Plan) : Bool := (conditions p).all Prod.fst

def explain (p : Plan) : Finding :=
  ⟨registrable p,
    (conditions p).map (fun c => ⟨if c.1 then "The plan meets this condition." else "The plan fails this condition.",
      c.2⟩),
    ["the terms of the plan", "the facts about its trustees and beneficiaries"]⟩

/-! ## Truths -/

/-- A registrable plan has only resident trustees. -/
theorem resident_trustees (p : Plan) (h : registrable p = true) : p.trusteesResident = true := by
  simp [registrable, conditions] at h
  exact h.2.2.2.2.2.2.1

/-- A registrable plan vests amounts within 24 months of membership. -/
theorem vests_within_24 (p : Plan) (h : registrable p = true) : p.vestingMonths ≤ 24 := by
  simp [registrable, conditions] at h
  exact h.2.2.2.2.2.2.2.2.2.1

/-- Without a trust company, two individual trustees are not enough. -/
theorem two_trustees_fail (p : Plan) (h1 : p.trustCompanyTrustee = false) (h2 : p.individualTrustees = 2) :
    registrable p = false := by
  simp [registrable, conditions, h1, h2]

/-- A plan is registrable exactly when it fails no condition. -/
theorem registrable_iff (p : Plan) : registrable p = true ↔ failures p = [] := by
  simp [registrable, failures, List.filter_eq_nil_iff]

/-- `explain` concludes registrable exactly when the plan is. -/
theorem explain_sound (p : Plan) : (explain p).conclusion = registrable p := rfl

end Canteen.ITA.DpspRegistration
