import Canteen.ITA.S147.DpspRegistration

/-!
# Tests: deferred profit sharing plans, conditions for registration

Constructed examples.
-/

namespace Canteen.Tests.DpspRegistration

open Canteen Canteen.ITA Canteen.ITA.DpspRegistration

-- Maple Tool Ltd.'s plan, with a trust company as trustee, 24-month vesting, 10-year instalments and 15-year annuity
-- guarantees, meets every condition.
def maple : Plan :=
  { allocatesPaymentsInYear := true, onlyEmployerContributions := true, noLoans := true, noEmployerDebt := true,
    noDebtHeavyShares := true, nonAssignable := true, trusteesResident := true, trustCompanyTrustee := true,
    individualTrustees := 0, allocatesIncomeWithin90Days := true, vestingMonths := 24,
    forfeituresClearedNextYear := true, informsNewBeneficiaries := true, payableBy71And90Days := true,
    instalmentYears := 10, annuityGuaranteeYears := 15, annuityStartsBy71 := true, noOtherBenefits := true,
    excludesRelatedPersons := true, meetsRegulations := true }
example : registrable maple = true := by decide
example : failures maple = [] := by decide

-- Replacing the trust company with two individual trustees fails (g).
def mapleTwo : Plan := { maple with trustCompanyTrustee := false, individualTrustees := 2 }
example : failures mapleTwo = ["ITA 147(2)(g)"] := by decide

-- Three individual trustees are enough.
def mapleThree : Plan := { maple with trustCompanyTrustee := false, individualTrustees := 3 }
example : registrable mapleThree = true := by decide

-- A plan letting the controlling shareholder's son join, with three-year vesting, fails (i) and (k.2).
def family : Plan := { maple with vestingMonths := 36, excludesRelatedPersons := false }
example : failures family = ["ITA 147(2)(i)", "ITA 147(2)(k.2)"] := by decide

-- A 20-year annuity guarantee fails (k).
def longGuarantee : Plan := { maple with annuityGuaranteeYears := 20 }
example : failures longGuarantee = ["ITA 147(2)(k)"] := by decide

-- An employees profit sharing plan converting with unallocated past gains fails 147(3).
def converting : Plan := { maple with priorGainsAllocated := false }
example : failures converting = ["ITA 147(3)"] := by decide

example : (explain family).conclusion = false := by decide
