import Canteen.ITA.Reg5900.AffiliateBusinessLocation

/-!
# Tests: where a foreign affiliate carries on business, designated treaty countries and deemed oil and gas taxes,
# Regulations 5906, 5907(11) to (11.2), 5910

Constructed examples. Countries are lettered; their treaties are assumed.
-/

namespace Canteen.Tests.AffiliateBusinessLocation

open Canteen Canteen.ITA Canteen.ITA.AffiliateBusinessLocation

-- The affiliate is resident in country A, whose tax treaty with Canada was signed in 1980 and has been in force since.
def treatyA : Agreement := { kind := .treaty, signed := ⟨1980, 1, 22⟩, inForce := true, effectiveFrom := ⟨1981, 1, 1⟩ }

-- Its head office in A earns $1,000,000 (tax $25,000). In country B (also a treaty country), whose treaty defines a
-- permanent establishment, its agent signs contracts: $400,000 (tax $84,000). In country C, where it sells only through
-- an independent broker, $200,000. Its Canadian branch earns $100,000, all taxed under Part I. In country D, a treaty
-- country, it produces oil: earnings of $1,000,000, income tax of $100,000 and a production tax amount of $300,000.
def headOffice : Activity := { place := { country := "A", fixedPlace := true }, treatyCountry := true,
                               earnings := 1000000_00, tax := 25000_00 }
def agentB : Activity := { place := { country := "B", treatyPE := some true }, treatyCountry := true,
                           earnings := 400000_00, tax := 84000_00 }
def brokerC : Activity := { place := { country := "C" }, earnings := 200000_00 }
def branchCanada : Activity := { place := { country := "Canada", fixedPlace := true }, canada := true,
                                 subjectToPartI := true, earnings := 100000_00 }
def oilD : Activity := { place := { country := "D", substantialEquipment := true }, treatyCountry := true,
                         earnings := 1000000_00, tax := 100000_00, oilAndGas := true, productionTax := 300000_00 }

-- 5910: 25% of $1,000,000 less $100,000, under the $300,000 production tax amount.
example : oilD.deemedTax = 150000_00 := by decide
example : { oilD with productionTax := 120000_00 }.deemedTax = 120000_00 := by decide
example : brokerC.inTreatyCountry = false ∧ branchCanada.inTreatyCountry = true := by decide

def affiliate : Facts := { residence := {}, agreement := some treatyA, yearStart := ⟨2026, 1, 1⟩,
                           yearEnd := ⟨2026, 12, 31⟩, activities := [headOffice, agentB, brokerC, branchCanada, oilD] }
example : affiliate.residentInTreatyCountry = true := by decide
-- $2,500,000 of exempt earnings, $359,000 of tax on them (including the $150,000 deemed); $200,000 taxable.
example : affiliate.toYear.activeInTreatyCountries = 2500000_00 ∧ affiliate.toYear.activeElsewhere = 200000_00 := by
  decide
example : affiliate.toYear.exemptTax = 359000_00 ∧ affiliate.toYear.taxableTax = 0 := by decide
example : affiliate.toYear.exemptNet = 2141000_00 ∧ affiliate.toYear.taxableNet = 200000_00 := by decide

-- A hybrid entity, transparent in A: not a treaty resident, but it would be as a body corporate (11.2)(b).
example : { affiliate with residence := { treatyResident := false, ifBodyCorporate := true } }.residentInTreatyCountry
    = true := by decide
-- Resident nowhere that counts: all its active business earnings are taxable earnings.
def stateless : Facts := { affiliate with residence := { treatyResident := false } }
example : stateless.residentInTreatyCountry = false := by decide
example : stateless.toYear.activeTaxable = 2700000_00 ∧ stateless.toYear.taxableTax = 359000_00 := by decide

-- (11.1): a treaty signed on June 1, 2026 that later enters into force covers the affiliate's 2026 year; a year ending
-- before the signing is not covered.
def newTreaty : Agreement := { kind := .treaty, signed := ⟨2026, 6, 1⟩, inForce := true, effectiveFrom := ⟨2027, 1, 1⟩ }
example : newTreaty.designates ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ = true := by decide
example : newTreaty.designates ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ = false := by decide
-- An information exchange agreement counts only once it has effect; a terminated treaty stops after its last year.
def tiea : Agreement := { kind := .informationExchange, signed := ⟨2026, 6, 1⟩, inForce := true,
                          effectiveFrom := ⟨2027, 1, 1⟩ }
example : tiea.designates ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ = false := by decide
example : { treatyA with effectiveTo := some ⟨2025, 12, 31⟩ }.designates ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ = false := by
  decide

-- 5906(3): a sales office alone with no authority to contract and no stock is no permanent establishment; a licensed
-- insurer has one wherever it is licensed.
example : ({ country := "E" } : Place).permanentEstablishment = false := by decide
example : ({ country := "E", licensedInsurer := true } : Place).permanentEstablishment = true := by decide
-- A treaty's own definition governs: a construction site below the treaty's time threshold is not one.
example : ({ country := "B", substantialEquipment := true, treatyPE := some false } : Place).permanentEstablishment
    = false := by decide

example : (explain affiliate).conclusion = true := by decide

end Canteen.Tests.AffiliateBusinessLocation
