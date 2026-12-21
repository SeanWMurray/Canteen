import Canteen.ITA.S143_1.AmateurAthleteTrust

/-!
# Tests: amateur athlete trusts

Constructed examples.
-/

namespace Canteen.Tests.AmateurAthleteTrust

open Canteen Canteen.ITA Canteen.ITA.AmateurAthleteTrust

-- Kai, a national team speed skater, is an amateur; signing with a professional hockey club would end that.
def kai : Athlete := { member := true, nationalTeamEligible := true, professional := false }
example : amateur kai = true := by decide
def kaiPro : Athlete := { kai with professional := true }
example : amateur kaiPro = false := by decide

-- A World Cup prize and an endorsement qualify; a summer job does not.
example : qualifying true false true .prize = true := by decide
example : qualifying true false true .endorsement = true := by decide
example : qualifying true false true .other = false := by decide

-- A bank account taking only performance income, with Speed Skating Canada as co-signer, is a deemed trust.
def account : Account :=
  { heldBySportOrganization := false, qualifyingIssuer := true, onlyPerformanceIncome := true, thirdPartySigns := true,
    rrspOrTfsa := false }
example : deemedTrust account = true := by decide
-- Without the third-party signature it is just Kai's account.
def solo : Account := { account with thirdPartySigns := false }
example : deemedTrust solo = false := by decide

-- Kai last competed in 2026 and the trust began in 2020: everything is deemed distributed at the end of 2034.
example : wrapUpYear (some 2026) 2020 = 2034 := by decide
-- Never having competed, the eight years run from creation.
example : wrapUpYear none 2020 = 2028 := by decide

-- $25,000 distributed in a year is income; at wrap-up $100,000 of property adds $100,000, or $60,000 if Part XII.2
-- tax applies.
example : athleteIncome 2500000 false 0 false = 2500000 := by decide
example : athleteIncome 0 true 10000000 false = 10000000 := by decide
example : athleteIncome 0 true 10000000 true = 6000000 := by decide

example : (explain account 2500000).conclusion = true := by decide
