import Canteen.ITA.S16_1.LeaseElection

/-!
# Tests: electing to treat a lease as a purchase, 16.1

Constructed examples.
-/

set_option maxRecDepth 8000

namespace Canteen.Tests.LeaseElection

open Canteen Canteen.ITA Canteen.ITA.LeaseElection

-- 16.1(1): a manufacturer leases a $100,000 machine for three years from an arm's length Canadian leasing company at
-- a 6% prescribed rate, both electing.
def lease : Lease :=
  { tangible := true, depreciable := true, lessorOwns := true, armsLength := true, lessorTaxable := true,
    termDays := 1095, jointElection := true, fairMarketValue := 10000000, rateBp := 600 }
example : lease.eligible = true := by decide
-- A one-year lease, a related lessor, a tax-exempt lessor, prescribed property, or no joint election: no.
example : ({ lease with termDays := 365 } : Lease).eligible = false ∧
    ({ lease with armsLength := false } : Lease).eligible = false ∧
    ({ lease with lessorTaxable := false } : Lease).eligible = false ∧
    ({ lease with prescribed := true } : Lease).eligible = false ∧
    ({ lease with jointElection := false } : Lease).eligible = false := by decide

-- (d), (e): six semi-annual payments of $18,460 at 3% a half-year. The first is $3,000 of interest and $15,460 of
-- principal; over the term, $10,760 of interest and the whole $100,000 of principal.
def pays : List Cents := List.replicate 6 1846000
example : period 600 ⟨10000000, 0⟩ 1846000 = (⟨8454000, 0⟩, ⟨300000, 1546000⟩) := by decide
example : (schedule 600 ⟨10000000, 0⟩ pays).2.getLast? = some ⟨53925, 1792075⟩ := by decide
example : principalRepaid (schedule 600 ⟨10000000, 0⟩ pays).2 = 10000000 ∧
    interestPaid (schedule 600 ⟨10000000, 0⟩ pays).2 = 1076000 ∧
    (schedule 600 ⟨10000000, 0⟩ pays).1 = ⟨0, 0⟩ := by decide
-- A $2,000 first payment leaves $1,000 of interest unpaid; the next half-year it bears $30 of interest, and the second
-- payment goes first to the $4,000 of interest on principal, then the $30, then $14,430 of principal.
example : schedule 600 ⟨10000000, 0⟩ [200000, 1846000] = (⟨8557000, 0⟩, [⟨200000, 0⟩, ⟨403000, 1443000⟩]) := by
  decide
-- A payment beyond all interest and principal: the excess is interest.
example : period 600 ⟨100000, 0⟩ 200000 = (⟨0, 0⟩, ⟨100000, 100000⟩) := by decide

-- (f): the lease is cancelled after two payments, the lessee receiving $5,000 for it: proceeds of $100,000 + $5,000
-- less $31,383.80 of principal repaid.
example : principalRepaid (schedule 600 ⟨10000000, 0⟩ (List.replicate 2 1846000)).2 = 3138380 ∧
    proceeds 10000000 500000 3138380 0 = 7361620 := by decide
-- At expiry, with no other amounts: the principal still owing.
example : proceeds 10000000 0 10000000 0 = 0 := by decide
-- (3): assigned to a related company after two payments: its cost is $68,616.20.
example : assigneeCost 10000000 3138380 = 6861620 := by decide
-- (6): an addition raises the rent from $18,460 to $21,000: a separate lease at $2,540.
example : additionalRent 2100000 1846000 = 254000 := by decide

example : (explain lease).conclusion = true := by decide

end Canteen.Tests.LeaseElection
