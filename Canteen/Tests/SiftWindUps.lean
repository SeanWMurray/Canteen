import Canteen.ITA.S107.SiftWindUps

/-!
# Tests: 107(3), (3.1), 88.1

Constructed examples.
-/

namespace Canteen.Tests.SiftWindUps

open Canteen Canteen.ITA Canteen.ITA.SiftWindUps

-- 107(3): an income trust distributes the common shares of its new corporation to its public unitholders 30 days after
-- its first wind-up event: the share rollover. At 75 days: neither.
example : ({ daysAfterFirst := 30 } : Distribution).shareRollover = true := by decide
example : ({ daysAfterFirst := 75 } : Distribution).shareRollover = false := by decide
-- Two classes of shares distributed: no rollover.
example : ({ singleClassShares := false } : Distribution).shareRollover = false := by decide

-- 107(3.1): units with a cost amount of $40 each, the trust's shares costing $25: public unitholders take the shares
-- at $40, the trust disposing at $25; a sole corporate unitholder takes them at $25.
def pub : Amounts := { trustAcb := 25_00, interestCostAmount := 40_00 }
example : pub.shareCost = 40_00 ∧ pub.trustProceeds = 25_00 ∧ pub.interestProceeds = 40_00 := by decide
example : ({ pub with soleQualifyingBeneficiary := true } : Amounts).shareCost = 25_00 := by decide
example : tcpMonths true = 60 ∧ tcpMonths false = 0 := by decide

-- 88.1: a trust wholly owned by a taxable Canadian corporation distributing its operating assets: wound up as a
-- subsidiary. Shares, without an election: the 107(3) rollover instead; with one, 88.1.
def owned : Distribution := { soleCorporateBeneficiary := true, singleClassShares := false }
example : owned.windsUpLikeSubsidiary = true ∧ owned.shareRollover = false := by decide
example : ({ soleCorporateBeneficiary := true } : Distribution).windsUpLikeSubsidiary = false := by decide
example : ({ soleCorporateBeneficiary := true } : Distribution).shareRollover = true := by decide
example : ({ soleCorporateBeneficiary := true, elects88_1 := true } : Distribution).windsUpLikeSubsidiary = true := by decide
-- Shares it had itself received under 107(3.1): no 88.1 even with an election.
example : ({ soleCorporateBeneficiary := true, elects88_1 := true, receivedUnder107_3_1 := true } : Distribution).windsUpLikeSubsidiary = false := by decide

-- 88.1(2): units costing $10,000,000, the trust's net cost amounts $6,500,000, with $5,000,000 of accrued gains on
-- its land: $3,500,000 of bump; with only $2,000,000 of accrued gains, $2,000,000.
def w : CorporateWindUp := { interestAcb := 10000000_00, netCostAmounts := 6500000_00, accruedGains := [5000000_00] }
example : w.bump = 3500000_00 ∧ w.interestProceeds = 10000000_00 := by decide
example : ({ w with accruedGains := [1500000_00, 500000_00] } : CorporateWindUp).bump = 2000000_00 := by decide

example : (explain owned).conclusion = true := by decide

end Canteen.Tests.SiftWindUps
