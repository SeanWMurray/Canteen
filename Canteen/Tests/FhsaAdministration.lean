import Canteen.ITA.S146_6.FhsaAdministration

/-!
# Tests: FHSAs, the arrangement's conditions, the trust's tax, transfers, death and cessation

Constructed examples.
-/

namespace Canteen.Tests.FhsaAdministration

open Canteen Canteen.ITA Canteen.ITA.FhsaAdministration

def standard : Terms :=
  { exclusiveBenefit := true, noThirdPartyRights := true, onlyHolderContributes := true,
    permits207021Distributions := true, transfersOnDirection := true, noBorrowing := true,
    endsAfterParticipation := true, noOffset := true, meetsPrescribed := true }
example : qualifying standard = true := by decide

-- An account that lets a parent contribute directly does not qualify.
def parentContributes : Terms := { standard with onlyHolderContributes := false }
example : qualifying parentContributes = false := by decide

-- The trust day-trades (business income $3,000) and holds private shares that paid $500.
example : trustTaxable 300000 50000 = 350000 := by decide

-- $4,000 of business tax; the issuer holds $2,500 of property and $500 was paid out after the assessment.
example : issuerLiability 400000 250000 50000 = 300000 := by decide

-- A $10,000 transfer to an RRSP, of which $8,000 qualifies under (7).
example : splitTransfer 1000000 800000 = (800000, 200000) := by decide

example : releaseDeduction 2000000 300000 = 1700000 := by decide

-- A surviving spouse who already owns a home (not a qualifying individual) moves the balance to an RRSP.
def homeowner : Survivor := { qualifyingIndividual := false, contributesAfter := false, withdrawsAfter := false,
                              timelyExit := true }
example : newArrangement homeowner = false := by decide
-- A first-time buyer survivor who keeps contributing carries on the FHSA.
def buyer : Survivor := { homeowner with qualifyingIndividual := true, contributesAfter := true }
example : newArrangement buyer = true := by decide
-- One who makes no contributions or withdrawals and moves it out in time does not.
def exiting : Survivor := { homeowner with qualifyingIndividual := true }
example : newArrangement exiting = false := by decide

-- The estate pays the survivor $30,000; the survivor's amount is $25,000; $40,000 went to the representative.
example : designated 3000000 2500000 = 2500000 := by decide
example : representativeIncluded 4000000 2500000 = 1500000 := by decide

-- Participation period ends 2038; the holder died in 2030: ceases at the end of 2031, or 2032 if the Minister says so.
example : ceaseYear 2038 (some 2031) none none none = 2031 := by decide
example : ceaseYear 2038 (some 2031) none none (some 2032) = 2032 := by decide

example : cessationRecipient false = .beneficiaries := by decide
example : (explain parentContributes).conclusion = false := by decide
