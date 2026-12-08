import Canteen.ITA.S94.NonResidentTrusts

/-!
# Tests: 94(1), (3), (5) to (8)

Constructed examples.
-/

namespace Canteen.Tests.NonResidentTrusts

open Canteen Canteen.ITA Canteen.ITA.NonResidentTrusts

-- A Barbados trust settled by a Canadian business owner with $1,000,000: deemed resident.
def owner : Contributor := { contributions := [{ amount := 1000000_00 }], resident := true }
def trust : Trust := { contributors := [owner] }
example : trust.deemedResident = true ∧ trust.jointlyLiable.length = 1 := by decide
-- An electing contributor is not jointly liable.
example : ({ contributors := [{ owner with electing := true }] } : Trust).jointlyLiable.length = 0 := by decide

-- A grandparent abroad who has never lived in Canada settles $500,000 for a Canadian grandchild: no connected
-- contributor, so the grandchild is not a resident beneficiary.
def grandparent : Contributor := { contributions := [{ amount := 500000_00, nonResidentThen := true }], resident := false }
example : ({ contributors := [grandparent], residentBeneficiaryPerson := true } : Trust).deemedResident = false := by decide
-- The same grandparent moves to Canada within 60 months after: connected, and the trust is deemed resident.
def mover : Contributor := { contributions := [{ amount := 500000_00, nonResidentThen := true, residentWithin60Months := true }], resident := false }
example : ({ contributors := [mover], residentBeneficiaryPerson := true } : Trust).deemedResident = true := by decide
-- An exempt foreign trust: not deemed resident.
example : ({ trust with exemptForeign := true } : Trust).deemedResident = false := by decide

-- 94(3)(c): entering, after a non-resident year, with foreign shares worth $900,000 (cost $600,000) and Canadian land
-- worth $2,000,000 (cost $1,000,000, excluded): a $300,000 gain.
example : entryGain true [{ value := 900000_00, cost := 600000_00 }, { value := 2000000_00, cost := 1000000_00, excluded := true }] = 300000_00 := by decide
example : entryGain false [{ value := 900000_00, cost := 600000_00 }] = 0 := by decide

-- 94(3)(f): $80,000 of resident-portion income and $200,000 of non-resident-portion income: $80,000 taxed if electing.
example : residentIncome 80000_00 200000_00 true = 80000_00 ∧ residentIncome 80000_00 200000_00 false = 280000_00 := by decide

-- 94(5): the owner emigrates (no resident contributor or beneficiary): it ceases to be resident. (5.1): it becomes an
-- exempt foreign trust: likewise. (6): an exempt foreign trust that stops being one with a resident contributor
-- starts a new year.
example : ceasesToBeResident true { contributors := [{ owner with resident := false }] } = true := by decide
example : ceasesToBeResident true { trust with exemptForeign := true } = true := by decide
example : ceasesToBeResident true trust = false := by decide
example : newYear true trust = true := by decide

-- 94(7), (8): a cousin who contributed $5,000 of $1,005,000 and received $40,000 of distributions: liability for
-- $300,000 of trust tax capped at $40,000. Having contributed $200,000, with $40,000 received: uncapped.
def cousin : Person := { groupContributions := 5000_00, ownContributions := 5000_00, received := 40000_00 }
example : cousin.recoveryLimit = 40000_00 ∧ cousin.recoverable 1005000_00 300000_00 = 40000_00 := by decide
example : ({ cousin with groupContributions := 200000_00 } : Person).recoverable 1005000_00 300000_00 = 300000_00 := by decide
-- Late information returns on a $50,000 contribution of $1,050,000: uncapped; a beneficiary only: capped.
example : ({ cousin with groupContributions := 50000_00, filedOnTime := false } : Person).capped 1050000_00 = false := by decide
example : ({ onlyBeneficiary := true, received := 25000_00, recovered := 5000_00 } : Person).recoverable 0 300000_00 = 20000_00 := by decide

example : (explain trust).conclusion = true := by decide

end Canteen.Tests.NonResidentTrusts
