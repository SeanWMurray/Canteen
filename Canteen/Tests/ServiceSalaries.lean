import Canteen.ITA.Reg400.ServiceSalaries

/-!
# Tests: salaries for services to related corporations, and loans and deposits (Regulations 402.1, 404, 404.1)

Constructed examples.
-/

namespace Canteen.Tests.ServiceSalaries

open Canteen Canteen.ITA Canteen.ITA.ProvincialAllocation Canteen.ITA.ServiceSalaries

-- Opco has establishments in Ontario (1) and Alberta (2): revenue $6,000,000 and $4,000,000, its own wages $1,000,000
-- and nil. Its sister company's staff, employed from Ontario, run Opco's Alberta store: $1,000,000 of their salary
-- is for that service. Taxable income $1,000,000.
def opco : List Establishment := [⟨1, true, 600000000, 100000000⟩, ⟨2, true, 400000000, 0⟩]
def store : Service := { salary := 100000000, province := 2, employerProvince := 1 }
-- Without 402.1: Alberta gets (40% revenue + 0% wages)/2 = $200,000.
example : allocate 100000000 opco 2 = 20000000 := by decide
-- With it: Alberta's wages become $1,000,000 of $2,000,000: (40% + 50%)/2 = $450,000.
example : allocate 100000000 (corporation opco [store]) 2 = 45000000 := by decide
example : allocate 100000000 (corporation opco [store]) 1 = 55000000 := by decide
-- The sister company (all in Ontario and Alberta: revenue $2,000,000 Ontario, $1,000,000 Alberta; wages $1,500,000
-- Ontario, $500,000 Alberta; income $600,000): Ontario (2/3 + 3/4)/2 = $425,000; taking the $1,000,000 off its
-- Ontario wages leaves (2/3 + 1/2)/2 = $350,000.
def sister : List Establishment := [⟨1, true, 200000000, 150000000⟩, ⟨2, true, 100000000, 50000000⟩]
example : allocate 60000000 sister 1 = 42500000 := by decide
example : allocate 60000000 (employer sister [store]) 1 = 35000000 := by decide

-- An unrelated staffing agency: not deemed, unless the Minister finds an arrangement to shift income.
example : ({ store with nonArmsLength := false } : Service).deemed = false := by decide
example : ({ store with nonArmsLength := false, ministerArrangement := true } : Service).deemed = true := by decide
-- Opco has no Alberta establishment, the service is not of a type its staff would do, or the amount is already in
-- its wages: not deemed.
example : ({ store with establishmentThere := false } : Service).deemed = false := by decide
example : ({ store with typicalOfOwnEmployees := false } : Service).deemed = false := by decide
example : ({ store with alreadyIncluded := true } : Service).deemed = false := by decide
example : deemedTotal [store, { store with alreadyIncluded := true }] = 100000000 := by decide

-- A federal credit union: month-ends of $120 million in loans, $6 million of them bonds: (12 × $114 million)/12.
def months : List MonthEnd := List.replicate 12 ⟨12000000000, 600000000⟩
example : yearAmount months = 11400000000 := by decide
-- Wages here $2 million of $10 million, loans and deposits here $30 million of $100 million, income $9 million:
-- (20% × 9 + 2 × 30% × 9)/3 = (1.8 + 5.4)/3 = $2.4 million.
example : federalCreditUnion 900000000 200000000 1000000000 3000000000 10000000000 = 240000000 := by decide

#guard (explain [store]).conclusion
#guard !(explain [{ store with nonArmsLength := false }]).conclusion

end Canteen.Tests.ServiceSalaries
