import Canteen.ITA.S127_5.MinimumTax

/-!
# Tests: the automobile standby charge (6(1)(e), 6(2))

Constructed examples.
-/

namespace Canteen.Tests.StandbyCharge

open Canteen Canteen.ITA Canteen.ITA.StandbyCharge

/-- A $40,000 car the employer owns, available all year. -/
def owned : Facts := { availableDays := 365, cost := 4000000, ownedDays := 365 }

-- 2% a month for 12 months: $9,600.
example : charge owned = 960000 := by decide
-- Required for work, driven primarily for work, 10,000 personal km of the 20,004 allowed: $4,799.04.
example : charge { owned with requiredForWork := true, primarilyForWork := true, personalKm := 10000 } = 479904 := by decide
-- Not primarily for work: no reduction, whatever the kilometres.
example : charge { owned with requiredForWork := true, personalKm := 10000 } = 960000 := by decide
-- Over 20,004 personal km: no reduction either.
example : charge { owned with requiredForWork := true, primarilyForWork := true, personalKm := 25000 } = 960000 := by decide
-- Leased at $600 a month including $100 of insurance: 2/3 of $6,000, $4,000.
example : charge { availableDays := 365, leasePayments := 720000, leaseInsurance := 120000 } = 400000 := by decide
-- 15 days owned: half a month, $400; 45 days: 1.5 rounds down to 1, $800; 46 days: 2, $1,600.
example : charge { availableDays := 15, cost := 4000000, ownedDays := 15 } = 40000 ∧
    charge { availableDays := 45, cost := 4000000, ownedDays := 45 } = 80000 ∧
    charge { availableDays := 46, cost := 4000000, ownedDays := 46 } = 160000 := by decide
-- What the employee pays for its use comes off.
example : benefit { owned with employeePaid := 120000 } = 840000 := by decide
-- Not available at all: nothing.
example : charge { owned with availableDays := 0 } = 0 := by decide

/-! ## In the individual's year -/

/-! ## 6(1)(k), 6(2.1) -/

-- (k): the employer paid $3,000 of operating costs for 10,000 personal km: 34 cents a km, $3,400; $1,000 repaid: $2,400.
def operated : Facts := { owned with operatingPaid := 300000, personalKm := 10000 }
example : operatingBenefit operated = 340000 ∧ operatingBenefit { operated with operatingRepaid := 100000 } = 240000 := by decide
-- All of it repaid within 45 days after the year: none.
example : operatingBenefit { operated with operatingRepaid := 300000 } = 0 := by decide
-- (k)(iv): used primarily for work, half the (reduced) standby charge on written notice; otherwise the per-km amount.
def forWork : Facts := { operated with requiredForWork := true, primarilyForWork := true, electedHalf := true }
example : charge forWork = 479904 ∧ operatingBenefit forWork = 239952 ∧ operatingBenefit { forWork with electedHalf := false } = 340000 := by
  decide
-- An earlier year's rate, 33 cents: $3,300.
example : operatingBenefit { operated with prescribedRate := some 33 } = 330000 := by decide
-- 6(2.1): a car salesperson; the dealer's new cars averaged $35,000 and all its cars $30,000: 1½% of $35,000 a month,
-- $6,300; and 31 cents a km.
def demo : Facts := { operated with salesperson := true, salespersonOption := true, newCars := 10, newCarsCost := 35000000, allCars := 20, allCarsCost := 60000000 }
example : salespersonCost demo = 3500000 ∧ charge demo = 630000 ∧ operatingBenefit demo = 310000 := by decide
-- The employer does not opt: the ordinary charge.
example : charge { demo with salespersonOption := false } = 960000 := by decide

def employee : IndividualYear.Facts := { taxationYear := 2025, employmentAndBusiness := 7000000, claimsPersonal := true, standby := [owned] }

example : IndividualYear.standbyBenefits employee = 960000 ∧ IndividualYear.income employee = 2 * 7960000 := by decide
example : MinimumTax.adjustedTaxableIncome employee = 2 * 7960000 := by decide

end Canteen.Tests.StandbyCharge
