import Canteen.ITA.S110.SocialAssistance

/-!
# Tests: social assistance, workers' compensation and other amounts included then deducted (56(1)(u), (v), 81(1)(h), 110(1)(f))

Constructed examples.
-/

namespace Canteen.Tests.SocialAssistance

open Canteen Canteen.ITA Canteen.ITA.SocialAssistance

-- Pat receives $9,000 of social assistance while living with a partner who earns $14,000 against Pat's $3,000: the
-- partner includes it. Living alone, Pat would.
example : recipientIncludes true 300000 1400000 = false := by decide
example : recipientIncludes false 300000 1400000 = true := by decide

-- The partner then deducts the $9,000 in computing taxable income; with $20,000 of workers' compensation the
-- deduction is $29,000, so neither is taxed, though both count toward income-tested credits.
def partner : Year := { socialAssistance := 900000, workersComp := 2000000 }
example : deduction partner = 2900000 := by decide

-- A corporal earns $50,000 on a deployed mission, below a Lieutenant-Colonel's $68,000: all deducted. A general's
-- $95,000 of mission pay is deducted only to $68,000.
example : deduction { missionPay := 5000000, ltColPay := 6800000 } = 5000000 := by decide
example : deduction { missionPay := 9500000, ltColPay := 6800000 } = 6800000 := by decide

-- Foster payments for an unrelated child living with the family are exempt; payments for a grandchild are not.
example : careExempt { unrelated := true, livesThere := true } = true := by decide
example : careExempt { unrelated := false, livesThere := true } = false := by decide

example : (explain partner).conclusion = true := by decide
