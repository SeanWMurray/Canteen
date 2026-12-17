import Canteen.ITA.S95.InsuranceSwaps

/-!
# Tests: insurance swaps and specified Canadian risks, 95(2)(a.21) to (a.24)

Constructed examples.
-/

namespace Canteen.Tests.InsuranceSwaps

open Canteen Canteen.ITA Canteen.ITA.InsuranceSwaps

-- A Barbados affiliate of a Canadian insurer writes a pool of United States auto risks for arm's length insureds:
-- premiums $10,000,000, income $2,000,000. Alone, more than 90% of its premiums are arm's length foreign: nothing is
-- included under (a.2).
def usPool : InsuredRisk := { subject := .foreign, premium := 10000000_00, income := 2000000_00, inPool := true }
def alone : Affiliate := { risks := [usPool] }
example : alone.specifiedIncome = 0 ∧ alone.included = 0 := by decide

-- It swaps the pool's results for those of the Canadian parent's Ontario auto book, all specified Canadian risks:
-- the foreign pool is deemed specified Canadian risks, so the $2,000,000 is included, with the $300,000 it earns from
-- the swap activities under (a.22).
def swapped : Affiliate := { alone with swap := some { trackedCanadianBp := 10000, activityIncome := 300000_00 } }
example : swapped.swapDeems = true ∧ swapped.armsLengthForeignPremiums = 0 ∧ swapped.included = 2300000_00 := by decide
-- Tracking a book only 8% Canadian, or an arrangement whose results do not depend on another pool, deems nothing.
example : ({ alone with swap := some { trackedCanadianBp := 800, activityIncome := 300000_00 } }).included = 0 ∧
    ({ alone with swap := some { trackedCanadianBp := 10000, tracksAnotherPool := false } }).included = 0 := by decide

-- (a.24): the affiliate also reinsures, through a US fronting insurer, risks that would otherwise be foreign, as part
-- of a series meant to avoid (a.2): premiums $2,000,000, income $500,000. Now arm's length foreign premiums are
-- $10,000,000 of $12,000,000 (83%), so the $500,000 is included, with $50,000 from the related agreements.
def fronted : InsuredRisk := { subject := .foreign, premium := 2000000_00, income := 500000_00, avoidance := true }
def withFront : Affiliate := { risks := [usPool, fronted], avoidanceAgreementIncome := 50000_00 }
example : withFront.specifiedIncome = 500000_00 ∧ withFront.included = 550000_00 := by decide

-- Ordinary Canadian risks: a Canadian resident's risk is specified, and ceding income is included as before.
def ontario : InsuredRisk := { subject := .residentPerson, premium := 500000_00, income := 100000_00 }
def ceding : Affiliate := { risks := [usPool, ontario], cedingIncome := 20000_00 }
example : ceding.armsLengthForeignPremiums = 10000000_00 ∧ ceding.included = 20000_00 := by decide

example : (explain swapped).conclusion = true := by decide

end Canteen.Tests.InsuranceSwaps
