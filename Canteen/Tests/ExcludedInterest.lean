import Canteen.ITA.S18.ExcludedInterest

/-!
# Tests: excluded interest, lease financing amounts and excluded leases, special purpose loss corporations, fixed
# interest commercial trusts and public sector authorities, 18.2(1)

Constructed examples.
-/

namespace Canteen.Tests.ExcludedInterest

open Canteen Canteen.ITA Canteen.ITA.ExcludedInterest

-- A $100,000 machine leased for $10,000 every six months, with a 6% prescribed rate: 3% a half-year. The first payment
-- is $3,000 of interest and $7,000 of principal; the second $2,790 of interest on the $93,000 left.
def lease : Lease := { fairMarketValue := 100000_00, periodRatePpm := semiAnnualRate 60000,
                       payments := [10000_00, 10000_00] }
example : lease.financingAmounts = [3000_00, 2790_00] ∧ lease.counted = 5790_00 := by decide
-- A $1,000 first payment leaves $2,000 of interest unpaid; the next period's interest is 3% of $102,000, so $5,060 of
-- the second payment is interest.
example : ({ lease with payments := [1000_00, 10000_00] } : Lease).financingAmounts = [1000_00, 5060_00] := by decide
-- Under a 16.1(1) election, for a year or less, or of a $20,000 photocopier: an excluded lease.
example : ({ lease with election161 := true } : Lease).counted = 0 ∧
    ({ lease with fairMarketValue := 20000_00 } : Lease).excluded = true := by decide

-- Opco pays $500,000 of interest to its sister Finco, both taxable Canadian corporations and eligible group entities;
-- they elect jointly on May 1, 2027, before both filing-due dates of June 30.
def due : List Date := [⟨2027, 6, 30⟩, ⟨2027, 6, 30⟩]
def loan : Payment := { amount := 500000_00, payer := .corporation true, payee := .corporation true,
                        directThroughout := true, eligibleGroup := true, electionFiled := some ⟨2027, 5, 1⟩,
                        filingDueDates := due }
example : loan.excluded = true ∧ loan.removed = 500000_00 := by decide
-- Filed in July: too late. Not filed: not excluded.
example : ({ loan with electionFiled := some ⟨2027, 7, 15⟩ } : Payment).excluded = false := by decide
example : ({ loan with electionFiled := none } : Payment).removed = 0 := by decide
-- A partnership payer with an individual partner fails (d)(i).
example : ({ loan with payer := .partnership false } : Payment).excluded = false := by decide
-- (c): the payee is a bank's holding company and the payer an ordinary operating company: not excluded, unless the
-- payer is a special purpose loss corporation.
def bankLoan : Payment := { loan with payeeFinancial := true }
def splc : LossCorporation := { groupWithLender := true, solelyForLoss := true, lossUsedByGroupFinancial := true }
example : bankLoan.excluded = false ∧ ({ bankLoan with payerLoss := some splc } : Payment).excluded = true := by decide
example : ({ splc with solelyForLoss := false } : LossCorporation).special = false := by decide

example : fixedInterestCommercialTrust true true true = true ∧ fixedInterestCommercialTrust true false true = false :=
  by decide
example : Body.hospitalAuthority.publicSectorAuthority = true ∧ Body.otherCharity.publicSectorAuthority = false := by
  decide

example : (explain loan).conclusion = true := by decide

end Canteen.Tests.ExcludedInterest
