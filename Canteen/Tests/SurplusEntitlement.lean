import Canteen.ITA.Reg5900.SurplusEntitlement

/-!
# Tests: surplus entitlement percentage, 5905(1) and acquisition of control adjustments, and the tax-free surplus
# balance, Regulation 5905(1), (5.2) to (5.7), (10) to (14)

Constructed examples.
-/

namespace Canteen.Tests.SurplusEntitlement

open Canteen Canteen.ITA Canteen.ITA.SurplusEntitlement
open Canteen.ITA.ParticipatingPercentage (Corp)
open Canteen.ITA.SurplusAccounts (Accounts)

-- Canco (0) owns all of Holdco (1), a foreign affiliate, which owns 60 of Opco's (2) 100 shares; Canco's Canadian
-- subsidiary Cansub (3) owns the other 40. (14): the path through Cansub does not count.
def holdco : Corp := { name := "Holdco", classes := [{ issued := 100 }] }
def opco : Corp := { name := "Opco", classes := [{ issued := 100 }] }
def cansub : Corp := { name := "Cansub", foreignAffiliate := false, classes := [{ issued := 100 }] }
def group : Facts := { corps := [holdco, opco, cansub], canadian := [3],
                       holdings := [⟨0, 1, [100]⟩, ⟨1, 2, [60]⟩, ⟨0, 3, [100]⟩, ⟨3, 2, [40]⟩] }
example : group.sep 2 = 600000 ∧ group.sep 1 = 1000000 := by decide

-- Opco has two classes: Holdco holds the 100 common shares, which would be paid $450,000 of its net surplus, and Canco
-- holds the 10 preferred shares directly, which would be paid $50,000. (13)(b): Canco is entitled to all of it.
def opco2 : Corp := { name := "Opco", classes := [{ issued := 100, expected := 450000_00 },
                                                  { issued := 10, expected := 50000_00 }] }
def holdco2 : Corp := { name := "Holdco", classes := [{ issued := 100, expected := 450000_00 }] }
def twoClass : Facts := { corps := [holdco2, opco2],
                          holdings := [⟨0, 1, [100]⟩, ⟨1, 2, [100, 0]⟩, ⟨0, 2, [0, 10]⟩] }
example : twoClass.sep 2 = 1000000 := by decide
-- If Holdco were owned 50/50 with an arm's length investor, Canco's percentage would be 10% + 50% × 90%.
def shared : Facts := { twoClass with holdings := [⟨0, 1, [50]⟩, ⟨1, 2, [100, 0]⟩, ⟨0, 2, [0, 10]⟩] }
example : shared.sep 2 = 550000 := by decide

-- 5905(1): Canco sells 40% of Holdco, so its percentage in Holdco goes from 100% to 60%. Holdco's opening exempt
-- surplus of $600,000 in respect of Canco becomes 600,000 × 100 / 60 = $1,000,000 (of which Canco's 60% is the same
-- $600,000).
def opening : Accounts := { exempt := 600000_00, taxable := 300000_00, taxableUft := 90000_00 }
example : (reprorate opening 1000000 600000).exempt = 1000000_00 := by decide
example : (reprorate opening 1000000 600000).taxableUft = 150000_00 := by decide

-- 5905(5.5): exempt surplus $1,000,000; taxable surplus $600,000 with $200,000 of underlying foreign tax (a factor of
-- 4: up to $600,000 sheltered); no hybrid surplus. Tax-free surplus balance: $1,600,000.
def accounts : Accounts := { exempt := 1000000_00, taxable := 600000_00, taxableUft := 200000_00 }
example : taxFreeSurplus accounts = 1600000_00 := by decide
-- For a Canadian-controlled private corporation (factor 1.9): only 0.9 × 200,000 = $180,000 of the taxable surplus.
example : taxFreeSurplus accounts 19 = 1180000_00 := by decide
-- A hybrid surplus of $100,000 with $30,000 of hybrid underlying tax counts (0.5 × 100,000 ≤ 3.5 × 30,000); with
-- $10,000 of tax it does not.
example : taxFreeSurplus { accounts with hybrid := 100000_00, hybridUft := 30000_00 } = 1700000_00 := by decide
example : taxFreeSurplus { accounts with hybrid := 100000_00, hybridUft := 10000_00 } = 1600000_00 := by decide

-- An exempt deficit of $200,000 and a hybrid surplus of $50,000: (b)(ii)(B) takes $150,000 off the taxable surplus, and
-- (5.7)(b) the $200,000 deficit off the hybrid surplus. $450,000.
def deficits : Accounts := { exempt := -200000_00, taxable := 600000_00, taxableUft := 200000_00, hybrid := 50000_00,
                             hybridUft := 10000_00 }
example : exemptPart deficits = 0 ∧ hybridPart deficits 40 = 0 ∧ taxablePart deficits 40 = 450000_00 := by decide

-- 5905(5.2): control of Canco is acquired. Its Holdco shares cost $5,000,000 and are worth $6,000,000: the exempt
-- surplus is reduced by 1,600,000 + 5,000,000 − 6,000,000 = $600,000.
example : controlReduction 1600000_00 1000000 5000000_00 6000000_00 0 = 600000_00 := by decide
example : (afterControl accounts 40 1000000 5000000_00 6000000_00 0).exempt = 400000_00 := by decide
-- Worth $7,000,000: no reduction. Worth $4,000,000: the exempt surplus goes into deficit.
example : controlReduction 1600000_00 1000000 5000000_00 7000000_00 0 = 0 := by decide
example : (afterControl accounts 40 1000000 5000000_00 4000000_00 0).exempt = -1600000_00 := by decide
-- At a 50% percentage, the reduction is grossed up: (800,000 + 5,000,000 − 5,500,000) / 50%.
example : controlReduction 1600000_00 500000 5000000_00 5500000_00 0 = 600000_00 := by decide

-- 5905(5.4): a share carrying 25% of the surplus entitlement, with a $1,600,000 balance at the acquisition of control.
example : bumpAmount 1600000_00 250000 = 400000_00 := by decide

example : (explain accounts).conclusion = true := by decide

end Canteen.Tests.SurplusEntitlement
