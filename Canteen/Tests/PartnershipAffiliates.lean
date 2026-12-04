import Canteen.ITA.S93.PartnershipAffiliates

/-!
# Tests: section 93, the rest, and section 93.1

Constructed examples.
-/

namespace Canteen.Tests.PartnershipAffiliates

open Canteen Canteen.ITA Canteen.ITA.PartnershipAffiliates

-- (1.1): an affiliate's gain on another affiliate's share: an election is deemed.
example : deemedElection true false = true ∧ deemedElection false false = false := by decide

-- (1.2): a partnership with 1,000 shares sells 400 (the member deemed to own 400 before, 0 after) at a $500,000
-- taxable gain; the member designates $300,000 but the cap is $200,000: a $400,000 dividend, its $200,000 gain to nil.
def sale : PartnershipSale :=
  { partnershipGain := 500000_00, memberGain := 200000_00, ownedBefore := 400, ownedAfter := 0,
    partnershipShares := 1000, designated := 300000_00 }
example : sale.cap = 200000_00 ∧ sale.amount = 200000_00 ∧ sale.dividend = 400000_00 ∧ sale.gainAfter = 0 := by decide
-- (1.3): excluded property, prescribed $150,000.
def excludedSale : PartnershipSale := { sale with excludedProperty := true, prescribed := 150000_00 }
example : excludedSale.gainAfter = 50000_00 := by decide

-- (2.11): a $300,000 allowable capital loss on a partnership's sale of the share; $400,000 of exempt dividends (half:
-- $200,000); an earlier $60,000 reduction of a whole loss under (2.01) counts as $30,000: $130,000 left.
def acl : Loss :=
  { route := .partnershipShare, amount := 300000_00, exemptDividends := 400000_00, priors := [⟨.share, 60000_00⟩] }
example : acl.b = 200000_00 ∧ acl.c = 30000_00 ∧ acl.reduced = 130000_00 ∧ acl.reduction = 170000_00 := by decide
-- (2.21): a $300,000 loss on a partnership interest; same dividends in full; an earlier $20,000 reduction of an
-- allowable capital loss under (2.11) counts twice: loss $300,000 − ($400,000 − $40,000) is nil.
def interestLoss : Loss :=
  { route := .interest, amount := 300000_00, exemptDividends := 400000_00, priors := [⟨.partnershipShare, 20000_00⟩] }
example : interestLoss.c = 40000_00 ∧ interestLoss.reduced = 0 := by decide
-- With a $90,000 currency part and a qualifying $70,000 hedge gain: $70,000 is kept; a specified gain does not count.
def hedge : Hedge := { gain := 70000_00, timely := true, armsLength := true, forAcquisition := true }
def hedged : Loss := { interestLoss with currencyPart := 90000_00, hedges := [hedge] }
def specifiedHedge : Hedge := { hedge with hedgedAgain := true }
def unhedged : Loss := { interestLoss with currencyPart := 90000_00, hedges := [specifiedHedge] }
example : hedged.reduced = 70000_00 ∧ unhedged.reduced = 0 := by decide
-- (2.31): an allowable capital loss halves the hedge gain: $35,000.
def tiered : Loss :=
  { acl with route := .partnershipInterest, exemptDividends := 1000000_00, currencyPart := 90000_00, hedges := [hedge] }
example : tiered.reduced = 35000_00 := by decide

-- (3)(b): a $100,000 dividend, $30,000 from pre-acquisition surplus, $5,000 of foreign tax: $65,000 exempt.
example : exemptBetweenAffiliates 100000_00 30000_00 5000_00 = 65000_00 := by decide

-- (4): shares costing $1,000,000 exchanged for $700,000 of affiliate shares, no reductions; the class is $560,000 of
-- the $700,000 received, 1,000 shares: $240 per share.
example : bump 1000000_00 700000_00 0 560000_00 700000_00 1000 = 240_00 := by decide
example : exchangeApplies true true false = false ∧ exchangeApplies false false false = true := by decide

-- (5), (6): 10 months late on a $500,000 designation: the lesser of $12,500 and $1,000; 100 months: the $8,000 cap.
example : penalty 500000_00 10 = 1000_00 ∧ penalty 5000000_00 100 = 8000_00 := by decide
example : penalty 20000_00 10 = 500_00 := by decide
example : lateValid 30 false = true ∧ lateValid 40 false = false ∧ lateValid 40 true = true := by decide
example : penaltyOwing 1000_00 400_00 = 600_00 := by decide

-- 93.1(1), (2): a member with $250,000 of $1,000,000 of interests owns 250 of 1,000 shares and receives $25,000 of a
-- $100,000 dividend, $100 on each of 250 shares.
example : byValue 1000 250000 1000000 = 250 ∧ byValue 100000_00 250000 1000000 = 25000_00 := by decide
example : perShare 25000_00 250 = 100_00 := by decide
-- 93.1(3): a 50% member of a partnership holding 40% of another: 20% of a 1,000-share holding.
example : indirect 1000 [(50, 100), (40, 100)] = 200 := by decide
-- 93.1(4)
example : deemedResident true true true = true ∧ deemedResident true true false = false := by decide
-- 93.1(5), (6): 60% of the value: 60 of 100 shares, related; 50%: not.
example : sharesAffiliates 60 100 = true ∧ sharesAffiliates 50 100 = false := by decide

example : (explain acl).conclusion = true := by decide

end Canteen.Tests.PartnershipAffiliates
