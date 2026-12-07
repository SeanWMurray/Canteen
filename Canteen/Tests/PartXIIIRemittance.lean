import Canteen.ITA.S215.PartXIIIRemittance

/-!
# Tests: 215, 216(1) (deadline), (2) to (8)

Constructed examples.
-/

namespace Canteen.Tests.PartXIIIRemittance

open Canteen Canteen.ITA Canteen.ITA.PartXIIIRemittance

-- 215(1): a Canadian company paying $100,000 of royalties to a US licensor at 10%: it withholds $10,000.
example : remitter .none false false = some .payer ∧ tax 100000_00 10 = 10000_00 := by decide
-- (2): interest paid through a paying agent; (3): rent collected by a property manager the tenant did not withhold on.
example : remitter .none true false = some .payingAgent ∧ remitter .none false true = some .receivingAgent := by decide
-- (1.2), (1.3): a family renting a house from a non-resident: the landlord remits itself; with a property manager: the
-- manager.
example : remitter .residentialRentByIndividual false false = some .nonResident := by decide
example : remitter .residentialRentByIndividual false true = some .receivingAgent := by decide
-- (1.1): an emigrating corporation's deemed dividend to an arm's length parent: no withholding.
example : remitter .emigrationDividendArmsLength false false = none := by decide
-- (6): $25,000 required, $10,000 withheld: the payer owes $15,000.
example : failureLiability 25000_00 10000_00 = 15000_00 := by decide

-- 216(1): the return within 24 months, or 6 with an NR6 undertaking.
example : electionDeadlineMonths false = 24 ∧ electionDeadlineMonths true = 6 := by decide
-- (2): $12,000 withheld, $3,000 of tax on the 216 return: $9,000 refunded.
example : refund 12000_00 3000_00 = 9000_00 := by decide
-- (4): $48,000 of gross rent, $18,000 of expenses paid by the manager: $7,500 remitted; if the owner then does not
-- file, the manager pays $4,500 more to reach $12,000.
example : nr6Remittance 30000_00 = 7500_00 ∧ nr6Shortfall false 48000_00 7500_00 = 4500_00 ∧ nr6Shortfall true 48000_00 7500_00 = 0 := by decide
-- (5), (6): the condo sold with $40,000 of recapture after CCA under 216 returns: a return is required; $10,000 already
-- in taxable income earned in Canada: $30,000 more.
example : laterReturnRequired true 40000_00 = true ∧ laterReturnRequired true 0 = false := by decide
example : laterInclusion 40000_00 10000_00 = 30000_00 := by decide

example : (explain .none false false).conclusion = true := by decide

end Canteen.Tests.PartXIIIRemittance
