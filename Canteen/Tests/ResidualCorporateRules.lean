import Canteen.ITA.S54.ResidualCorporateRules

/-!
# Tests: residual corporate rules (38.1, 54.2, 66.6, 125.21, 128.3, 187.4, 250.1)

Constructed examples.
-/

namespace Canteen.Tests.ResidualCorporateRules

open Canteen Canteen.ITA Canteen.ITA.ResidualCorporateRules

-- 54.2: a proprietor transfers the whole of an active business to Opco for shares: the shares are capital property.
example : sharesAreCapital true true true = true := by decide
-- Only some of the assets: no deeming (the ordinary capital or income test applies).
example : sharesAreCapital false true true = false := by decide

-- 128.3: a former resident's shares exchanged in a section 86 reorganization or an 87 amalgamation stay the same share.
example : sameShare .s86 = true ∧ sameShare .s87 = true ∧ sameShare .other = false := by decide

-- 66.6: Opco buys all the resource properties of a pension-fund-owned (tax-exempt) corporation: no successor deductions.
example : successorRulesApply true true = false := by decide
-- From a taxable vendor: the successor rules can apply.
example : successorRulesApply true false = true := by decide

-- 187.4: a partnership receives $90,000 of dividends on 3,000 shares; a member's share is $30,000: it is deemed to receive
-- $30,000 and to own 1,000 shares.
def lp : PartnershipShares := { dividends := 9000000, memberShare := 3000000, sharesHeld := 3000 }
example : lp.memberDividends = 3000000 ∧ lp.memberOwns = 1000 := by decide
-- No dividends in the period: it owns none for this purpose.
example : ({ lp with dividends := 0, memberShare := 0 } : PartnershipShares).memberOwns = 0 := by decide

-- 38.1: Mr. A has a $100,000 exemption threshold for a flow-through class worth $200,000, and rolls $50,000 of it to
-- his holding corporation under 85(1) at no gain: $25,000 of threshold moves to the corporation.
def roll : ThresholdTransfer :=
  { transferorThreshold := 10000000, acquiredValue := 5000000, classValue := 20000000, triggered := true }
example : roll.amount = 2500000 ∧ roll.moved = 2500000 ∧ roll.readded = 0 := by decide
example : (explain roll).conclusion = true := by decide
-- An arm's length sale to a mutual fund corporation for its listed shares: nothing moves under (a), but the $25,000 is
-- added to the threshold for the new shares (b).
def mfc : ThresholdTransfer := { roll with triggered := false, listedConsideration := true }
example : mfc.moved = 0 ∧ mfc.readded = 2500000 := by decide
-- A $40,000 gain on the transfer leaves $60,000 of threshold; a quarter of it moves.
example : ({ roll with transferorGain := 4000000 } : ThresholdTransfer).moved = 1500000 := by decide

-- 125.21: a bank paid $400,000 of Part XIII tax on upstream deposit interest; $150,000 is creditable abroad: $250,000.
example : bankAffiliateDeduction true 40000000 15000000 = 25000000 := by decide
example : bankAffiliateDeduction false 40000000 15000000 = 0 := by decide

-- 250.1: a non-resident with a resident-style December year end; or a June year end the Minister permits.
example : nonResidentYearEnd 12 none = 12 ∧ nonResidentYearEnd 12 (some 6) = 6 := by decide

end Canteen.Tests.ResidualCorporateRules
