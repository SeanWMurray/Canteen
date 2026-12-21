import Canteen.ITA.S146.RrspRegistration

/-!
# Tests: RRSPs, registration, the plan trust's tax, and amended plans

Constructed examples.
-/

namespace Canteen.Tests.RrspRegistration

open Canteen Canteen.ITA Canteen.ITA.RrspRegistration

-- A bank's self-directed RRSP with standard terms.
def standard : Terms :=
  { preMaturityPaymentsLimited := true, postMaturityPaymentsLimited := true, equalPeriodicPayments := true,
    noIncreaseAfterDeath := true, noPremiumsAfterMaturity := true, maturityAge := 71, nonAssignable := true,
    permitsPartX1Refunds := true, commutesForOthers := true, noOffsetOrPledge := true, meetsRegulations := true }
example : registrable standard = true := by decide

-- Maturing at 72, or an annuity indexed at 5%, is not allowed; 4% is.
def late : Terms := { standard with maturityAge := 72 }
example : registrable late = false := by decide
def fivePct : Terms := { standard with indexingBp := 500 }
example : registrable fivePct = false := by decide
def fourPct : Terms := { standard with indexingBp := 400 }
example : registrable fourPct = true := by decide

-- A trust earning $40,000, of which $2,000 came from private company shares that are not qualified investments:
-- taxed on $2,000.
def nq : TrustYear :=
  { taxableIncome := 4000000, borrowed := false, businessIncome := 0, businessFromQualified := 0,
    yearsAfterDeath := none, nonQualifiedIncome := 200000 }
example : trustTaxable nq = 200000 := by decide

-- If it borrowed to buy securities, all $40,000 is taxable.
def borrowed : TrustYear := { nq with borrowed := true }
example : trustTaxable borrowed = 4000000 := by decide

-- Still undistributed two years after the year the last annuitant died: all taxable.
def estate : TrustYear := { nq with yearsAfterDeath := some 2 }
example : trustTaxable estate = 4000000 := by decide
def estateEarly : TrustYear := { nq with yearsAfterDeath := some 1 }
example : trustTaxable estateEarly = 200000 := by decide

-- Pledging the RRSP as security for a $50,000 bank loan: the substituted plan allows a pledge, so the $120,000 plan
-- is income; an amendment that keeps the plan compliant has no effect.
def pledged : Terms := { standard with noOffsetOrPledge := false }
example : amendmentInclusion pledged 12000000 = 12000000 := by decide
example : amendmentInclusion standard 12000000 = 0 := by decide

example : rrspPremium true 500000 = 500000 := by decide
example : (explain late).conclusion = false := by decide
