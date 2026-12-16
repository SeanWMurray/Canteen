import Canteen.ITA.S13.ExemptLeasingProperty

/-!
# Tests: exempt property and the other specified leasing property rules, and 16.1 prescribed property, Regulations
# 1100(1.13) to (1.2) and 8200

Constructed examples.
-/

namespace Canteen.Tests.ExemptLeasingProperty

open Canteen Canteen.ITA Canteen.ITA.ExemptLeasingProperty

-- A leasing company leases $400,000 of factory machinery and $60,000 of office computers to an arm's
-- length manufacturer for five years. The computers are exempt; the machinery is specified leasing property.
def machine : Item := { kind := .other, value := 400000_00 }
def computers : Item := { kind := .officeOrComputer, capitalCost := 60000_00, value := 60000_00 }
def lease : Lease := { items := [machine, computers], entered := ⟨2026, 3, 1⟩, termMonths := 60 }
example : lease.exempt computers = true ∧ lease.specified computers = false := by decide
example : lease.nonExemptTangible = 400000_00 ∧ lease.specified machine = true := by decide
-- (i): a $1,500,000 mainframe is not exempt.
example : lease.exempt { computers with capitalCost := 1500000_00 } = false := by decide

-- (a.1): the same lease to a hospital exempt under 149, worth $460,000: the computers stay exempt; with $700,000
-- more of machinery, over $1,000,000, they are not.
def hospital : Lease := { lease with lessee := { exempt149 := true } }
example : hospital.exempt computers = true := by decide
def bigHospital : Lease := { hospital with items := [machine, computers, { machine with value := 700000_00 }] }
example : bigHospital.exempt computers = false := by decide
-- A non-resident using it in a taxable Canadian business: still exempt over $1,000,000.
def bigNr : Lease := { lease with items := [machine, computers, { machine with value := 700000_00 }],
                                  lessee := { nonResident := true, canadianTaxableBusiness := true } }
example : bigNr.exempt computers = true := by decide

-- (vi): an office building leased back to the municipality that sold it: not exempt.
example : ({ kind := .building true, value := 5000000_00 } : Item).exemptKind = false ∧
    ({ kind := .building false, value := 5000000_00 } : Item).exemptKind = true := by decide

-- (1.11)(c): $20,000 of machinery is not specified leasing property; split into two $20,000 leases to avoid the
-- rule, it is. A six-month lease renewed by a related lessee after 14 months is over a year.
def small : Lease := { lease with items := [{ machine with value := 20000_00 }] }
example : small.specified { machine with value := 20000_00 } = false := by decide
example : ({ small with splitUnderThreshold := true } : Lease).specified { machine with value := 20000_00 } = true :=
  by decide
example : ({ lease with termMonths := 6 } : Lease).specified machine = false ∧
    ({ lease with termMonths := 6, priorMonths := 14 } : Lease).specified machine = true := by decide
-- (1.14): the leasing corporation's election: the computers are not exempt.
example : ({ lease with electionCovers := true } : Lease).specified computers = true := by decide
-- (1.2): renegotiated, the 14 earlier months no longer count.
example : (({ lease with termMonths := 6, priorMonths := 14 } : Lease).renegotiated ⟨2027, 1, 1⟩ 6).longTerm = false :=
  by decide

-- (1.16): bought from a subsidiary that held it as specified leasing property: the buyer continues it.
example : continues true false true = true ∧ continues false false true = false := by decide
-- (1.17), (1.18), (1.19).
def original : Notional := { leased := ⟨2026, 3, 1⟩, termMonths := 60, loan := 400000_00, amount := 0, rateBp := 500,
                             payments := [45000_00, 45000_00] }
example : replacement original true = some original := by decide
example : withBreakdowns [45000_00, 30000_00] [0, 15000_00] = [45000_00, 45000_00] := by decide
example : (addition original ⟨2027, 3, 1⟩ 50000_00 45000_00 50000_00).map (·.payments) = some [5000_00] ∧
    (addition original ⟨2027, 3, 1⟩ 50000_00 45000_00 50000_00).map (·.rateBp) = some 500 := by decide

-- 8200: under a 16.1 election, the computers are prescribed (exempt); the machinery is not; a heavy highway truck
-- leased with the machinery in 1989 is not prescribed, in 2026 it is; a $20,000 lease and software licences are.
def truck : Item := { kind := .freightTruck true, value := 150000_00 }
example : lease.prescribed16_1 computers = true ∧ lease.prescribed16_1 machine = false := by decide
def fleet : Lease := { items := [truck, machine], entered := ⟨1989, 6, 1⟩, termMonths := 60 }
example : fleet.prescribed16_1 truck = false ∧
    ({ fleet with entered := ⟨2026, 6, 1⟩ } : Lease).prescribed16_1 truck = true := by decide
example : small.prescribed16_1 { machine with value := 20000_00 } = true ∧
    lease.prescribed16_1 { kind := .other, tangible := false, value := 10000_00 } = true := by decide

example : (explain lease machine).conclusion = true := by decide

end Canteen.Tests.ExemptLeasingProperty
