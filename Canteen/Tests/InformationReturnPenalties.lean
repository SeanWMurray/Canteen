import Canteen.ITA.S162.InformationReturnPenalties

/-!
# Tests: 162(2.1), (3) to (6), (7.01) to (8.1), (10.4), (11)

Constructed examples.
-/

namespace Canteen.Tests.InformationReturnPenalties

open Canteen Canteen.ITA Canteen.ITA.InformationReturnPenalties

-- 162(2.1): a US corporation with no tax owing files its T2 60 days late: $1,500; 200 days: $2,500; a $4,000
-- 162(1) penalty prevails.
example : nonResidentLate 0 60 = 1500_00 ∧ nonResidentLate 0 200 = 2500_00 ∧ nonResidentLate 4000_00 200 = 4000_00 := by decide
example : nonResidentLate 0 2 = 100_00 := by decide

-- (3): a 150(3) return 3 days late: $30; 30 days: $50. (4): $50.
example : representativeReturn 3 = 30_00 ∧ representativeReturn 30 = 50_00 ∧ ownershipCertificate true = 50_00 := by decide

-- (5): three omissions on a T2: one about a supplier after a reasonable effort, one pending SIN, one plain: $100.
def omissions : List Omission := [{ aboutOther := true, reasonableEffort := true }, { sinPending := true }, {}]
example : missingInformation omissions = 100_00 := by decide

-- (6): a contractor who applies for a business number 10 days after the request and provides it 5 days after getting
-- it: excused; 20 days: $100; a US number applied for after 60 days: excused.
example : missingNumber [{ appliedAfter := some 10, providedAfter := some 5 }] = 0 := by decide
example : missingNumber [{ appliedAfter := some 20, providedAfter := some 5 }] = 100_00 := by decide
example : missingNumber [{ usNumber := true, appliedAfter := some 60, providedAfter := some 5 }, {}] = 100_00 := by decide

-- (5.1) to (5.3): a contingency-fee SR&ED consultant who omitted its fee arrangement: $1,000, jointly with the
-- claimant; with due diligence it is not liable; an in-house employee is no claim preparer.
example : preparerInformation true = 1000_00 ∧ Party.participant.liable = true ∧ (Party.preparer false).liable = true := by decide
example : claimPreparer true false = true ∧ claimPreparer true true = false := by decide

-- (7.01): 40 T4 slips 30 days late: $300; 600 slips 120 days late: $2,500; 12,000 slips 5 days late: $375;
-- 3 slips a day late: $100.
example : lateReturns false 40 30 = 300_00 ∧ lateReturns false 600 120 = 2500_00 := by decide
example : lateReturns false 12000 5 = 375_00 ∧ lateReturns false 3 1 = 100_00 := by decide
-- A registered charity: none.
example : lateReturns true 600 120 = 0 := by decide

-- (7.02): 80 T4 slips filed on paper: $250; 5: nil; 3,000: $2,500.
example : wrongManner false 80 = 250_00 ∧ wrongManner false 5 = 0 ∧ wrongManner false 3000 = 2500_00 := by decide

-- (7.1): a partnership return 40 days late: $1,000; (8): after a demand, with a penalty two years ago, 6 members and
-- 30 months: a further $14,400.
example : partnershipReturn false 40 = 1000_00 ∧ partnershipReturn true 40 = 0 := by decide
example : repeatedPartnership true true true 6 30 = 14400_00 ∧ repeatedPartnership true true false 6 30 = 0 := by decide

-- (7.2) to (7.4): $1,000; a preparer's 4 paper T1s and 2 paper T2s: $300; two 160.5(2) failures: $200.
example : corporateElectronic true = 1000_00 ∧ taxPreparer 4 2 = 300_00 ∧ underSection160_5 2 = 200_00 := by decide

-- (8.1): assessed as if a corporation.
example : assessedAsCorporation .s7_1 = true ∧ assessedAsCorporation .other = false := by decide

-- (10.4): a beneficiary with a $300,000 interest in a $1,200,000 trust: 25 shares, each costing $12,000.
example : trustShares 300000_00 1200000_00 = 25 ∧ shareCost 300000_00 25 = 12000_00 := by decide

-- (11): $50,000 of tax before a later loss carried back, $10,000 paid: the penalty base stays $40,000.
example : penaltyBase 50000_00 10000_00 = 40000_00 := by decide

example : (explain false 40 30).conclusion = true := by decide

end Canteen.Tests.InformationReturnPenalties
