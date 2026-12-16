import Canteen.ITA.S110_6.EmployeeOwnershipExemption

/-!
# Tests: sales of a business to an employee ownership trust or a worker cooperative, 110.61, 110.62, 40(1.3), (1.4)
# and 248(1)

Constructed examples.
-/

namespace Canteen.Tests.EmployeeOwnershipExemption

open Canteen Canteen.ITA Canteen.ITA.EmployeeOwnershipExemption

-- Two founders sell all of Opco, a manufacturer, to an employee ownership trust in 2025 for $30,000,000 of gains
-- between them. The trust has five trustees, two of them employees.
def eot : Trust := { trustees := 5, employeeTrustees := 2 }
def opco : Business := { directors := 5, formerOwnerDirectors := 2 }
def sale : Transfer := { buyer := .trust eot, business := opco, activeAssetsPpm := 950000, year := 2025 }
example : sale.qualifies = true ∧ sale.tenYearReserve = true := by decide
-- One employee trustee of five is too few; three former owners among five directors, too many.
example : ({ sale with buyer := .trust { eot with employeeTrustees := 1 } } : Transfer).qualifies = false := by decide
example : ({ sale with business := { opco with formerOwnerDirectors := 3 } } : Transfer).qualifies = false := by decide
-- A seller keeping a veto over the trust: not a qualifying business transfer.
example : ({ sale with retainsControlRight := true } : Transfer).qualifies = false := by decide

-- The founders elect the $10,000,000 maximum, 60% and 40%. The first founder's year: $12,000,000 of taxable gains,
-- all on the shares, $300,000 of net investment expense.
def founder : Seller := { age := 58 }
def election : Election := { elected := 10000000_00, percentages := [600000, 400000] }
def y1 : Year := { alone := false, share := some 600000, taxableGains := 12000000_00,
                   subjectTaxableGains := 12000000_00, netInvestmentExpense := 300000_00 }
-- (a): 10,000,000 × 60% × 1/2 = $3,000,000, under (b)'s 12,000,000 − 300,000.
example : deduction sale founder election {} y1 = 3000000_00 := by decide
-- An election over $10,000,000 is invalid.
example : deduction sale founder { election with elected := 12000000_00 } {} y1 = 0 := by decide
-- A professional corporation, or a 17-year-old: nothing.
example : deduction sale { founder with professionalCorporation := true } election {} y1 = 0 := by decide
example : deduction sale { founder with age := 17 } election {} y1 = 0 := by decide
-- (7): a series with a dividend that escapes 55(2) only through 55(3)(b).
example : deduction sale founder election { dividendSeries := true } y1 = 0 := by decide

-- (4): an event 18 months later undoes the deduction; five years later, the trust has a $10,000,000 gain.
example : consequence (some 18) 10000000_00 = .deductionUndone := by decide
example : consequence (some 60) 10000000_00 = .buyerGain 10000000_00 := by decide

-- 110.62: a worker cooperative of 40 employees, 32 members, 6 directors (3 workers, 2 former owners).
def coop : Cooperative := { employees := 40, memberEmployees := 32, directors := 6, workerDirectors := 3,
                            formerOwnerDirectors := 2 }
example : ({ sale with buyer := .cooperative coop } : Transfer).qualifies = true := by decide
-- Only 29 of 40 employees are members (72.5%): not a worker cooperative.
example : ({ sale with buyer := .cooperative { coop with memberEmployees := 29 } } : Transfer).qualifies = false := by
  decide

example : (explain sale founder election {} y1).conclusion = true := by decide

end Canteen.Tests.EmployeeOwnershipExemption
