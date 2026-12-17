import Canteen.ITA.S181.PrescribedProportion

/-!
# Tests: the prescribed proportion of taxable capital employed in Canada (Regulation 8601)

Constructed examples.
-/

namespace Canteen.Tests.PrescribedProportion

open Canteen Canteen.ITA Canteen.ITA.PrescribedProportion

-- Places: 35 Ontario, 24 Quebec, 840 the United States.
def on : ProvincialAllocation.Establishment := ⟨35, true, 600000000, 300000000⟩
def qc : ProvincialAllocation.Establishment := ⟨24, true, 200000000, 100000000⟩
def us : ProvincialAllocation.Establishment := ⟨840, false, 200000000, 100000000⟩

-- An Ontario-only CCPC with $30,000,000 of taxable capital: all of it is employed in Canada.
def domestic : Facts := ⟨3000000000, 50000000, [on], none⟩
example : domestic.proportion = 3000000000 := by decide

-- A manufacturer with Ontario, Quebec and US branches (60/20/20 of revenue and wages): 80% of its $2,000,000 taxable
-- income is earned in the provinces, so $24,000,000 of its $30,000,000 taxable capital is employed in Canada.
def cross : Facts := ⟨3000000000, 200000000, [on, qc, us], none⟩
example : cross.b = 160000000 := by decide
example : cross.proportion = 2400000000 ∧ cross.basisPoints = 8000 := by decide

-- A loss year: taxable income is nil, so C is $1,000 and B is $800: still 80%.
def lossYear : Facts := { cross with taxableIncome := 0 }
example : lossYear.c = 100000 ∧ lossYear.b = 80000 ∧ lossYear.proportion = 2400000000 := by decide

-- Fed into 181.2: the business limit grind sees $24,000,000.
def bs : TaxableCapital.Facts := { equity := 3000000000 }
example : TaxableCapital.employedInCanada (withProportion bs cross) = 2400000000 := by decide

-- An airline corporation computes B under its own reading: given as $1,500,000 of $2,000,000.
example : ({ cross with airlineB := some 150000000 } : Facts).proportion = 2250000000 := by decide

#guard !(explain cross).conclusion
