import Canteen.ITA.S85_1.ShareForShare

/-!
# Tests: share-for-share exchanges, 85.1

A shareholder of Target (adjusted cost base $100,000, value $500,000, paid-up capital $50,000) takes Acquirer's shares in
a takeover; Acquirer adds $500,000 to its stated capital. Constructed examples.
-/

namespace Canteen.Tests.ShareForShare

open Canteen Canteen.ITA Canteen.ITA.ShareForShare

def takeover : Exchange := { adjustedCostBase := 10000000, fairMarketValue := 50000000, paidUpCapital := 5000000, pucIncrease := 50000000, wasTCP := true }

-- (1)(a): no gain; the new shares cost $100,000. (1)(b): Acquirer's cost is the $50,000 of paid-up capital.
example : takeover.gain = 0 ∧ takeover.newCost = 10000000 ∧ takeover.purchaserCost = 5000000 := by decide
-- (2.1): Acquirer's $500,000 of paid-up capital is ground by $450,000.
example : takeover.pucGrind = 45000000 := by decide
-- Two classes taking $300,000 and $200,000 of it: ground $270,000 and $180,000.
example : takeover.classGrind 30000000 = 27000000 ∧ takeover.classGrind 20000000 = 18000000 := by decide
-- Taxable Canadian property for 60 months.
example : takeover.newTCP 59 = true ∧ takeover.newTCP 60 = false := by decide
-- Opting out to report the $400,000 gain.
example : ({ takeover with optOut := true }).gain = 40000000 := by decide
-- (2)(b), (d): the vendor controls Acquirer after, or takes cash too: no 85.1.
example : ({ takeover with controlsAfter := true }).gain = 40000000 ∧ ({ takeover with controlsAfter := true }).purchaserCost = 50000000 := by
  decide
example : ({ takeover with otherConsideration := true }).rolls = false := by decide

-- 85.1(3): affiliate shares with a $1,000,000 cost to another affiliate for $200,000 cash and two classes of its shares.
def transfer : AffiliateTransfer := { adjustedCostBase := 100000000, boot := 20000000, shareValues := [60000000, 20000000] }
example : transfer.shareCost 60000000 = 60000000 ∧ transfer.shareCost 20000000 = 20000000 ∧ transfer.proceeds = 100000000 := by decide
-- (4): excepted: the proceeds are the value received.
example : ({ transfer with excepted := true, shareValues := [100000000, 50000000] }).proceeds = 170000000 := by decide

end Canteen.Tests.ShareForShare
