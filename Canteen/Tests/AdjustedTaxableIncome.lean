import Canteen.ITA.S18.AdjustedTaxableIncome

/-!
# Tests: adjusted taxable income and specified pre-regime losses, 18.2(1)

Constructed examples.
-/

namespace Canteen.Tests.AdjustedTaxableIncome

open Canteen Canteen.ITA Canteen.ITA.AdjustedTaxableIncome

-- A corporation with $10,000,000 of taxable income, $4,000,000 of interest expense, $3,000,000 of capital cost
-- allowance, $500,000 of interest income and $200,000 of recapture: 10 + 4 + 3 − 0.5 − 0.2 = $16,300,000.
def opco : Facts := { taxableIncome := 10000000_00, ife := 4000000_00, depreciation := 3000000_00,
                      ifr := 500000_00, recapture := 200000_00 }
example : opco.ati = 16300000_00 := by decide

-- It claims $2,000,000 of a $5,000,000 loss from 2024, a year whose interest and other add-backs less deductions were
-- $3,000,000: (h) adds back 2,000,000 × 3,000,000 / 5,000,000 = $1,200,000.
def claim : LossClaim := { claimed := 2000000_00, lossYearEnd := ⟨2024, 12, 31⟩, loss := 5000000_00, w := 3000000_00 }
example : claim.h = 1200000_00 := by decide
example : ({ opco with lossClaims := [claim] } : Facts).ati = 17500000_00 := by decide
-- A 2021 loss elected as a specified pre-regime loss: (h) gives nothing, (i) 25%, $500,000.
def old : LossClaim := { claim with lossYearEnd := ⟨2021, 12, 31⟩, elected := true }
example : old.h = 0 ∧ old.i = 500000_00 := by decide
-- Not elected: (h) applies as usual.
example : ({ old with elected := false } : LossClaim).h = 1200000_00 := by decide

-- A partner with 40% of a partnership's $1,000,000 of capital cost allowance and $100,000 of recapture.
def share : PartnershipShare := { deductions := 1000000_00, recapture := 100000_00, proportion := 400000 }
def partner : Facts := { taxableIncome := 1000000_00, partnerships := [share] }
example : partner.ati = 1360000_00 := by decide

-- A corporation with a $28,000 non-business foreign tax credit: C (e) takes off $100,000.
def foreignCredit : Facts := { taxableIncome := 1000000_00, taxpayer := .corporation 28000_00 0 0 }
example : foreignCredit.ati = 900000_00 := by decide

-- A loss year: taxable income nil, a $2,000,000 non-capital loss, $1,500,000 of interest: −$500,000.
example : ({ taxableIncome := 0, nonCapitalLoss := 2000000_00, ife := 1500000_00 } : Facts).ati = -500000_00 :=
  by decide

-- A public-private partnership's hospital financing, borne by the province and paid to arm's length lenders: exempt.
example : ({} : Borrowing).exempt = true ∧ ({ armsLength := false } : Borrowing).exempt = false := by decide

example : (explain opco).conclusion = true := by decide

end Canteen.Tests.AdjustedTaxableIncome
