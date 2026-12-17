import Canteen.ITA.S87.ContinuityDeemings

/-!
# Tests: derivatives, suspended losses, Part VI.2, insurers and mark-to-market shares on an amalgamation or a winding-up
# (87(2)(e.41), (e.42), (g.3), (xx), 88(1)(g) to (j))

Constructed examples.
-/

namespace Canteen.Tests.ContinuityDeemings

open Canteen Canteen.ITA Canteen.ITA.DerivativesMarkToMarket Canteen.ITA.ContinuityDeemings

-- Which paragraph continues the predecessor (or subsidiary).
example : continuation .amalgamation .suspendedLosses = some "ITA 87(2)(g.3)" := by decide
example : continuation .windingUp .suspendedLosses = some "ITA 88(1)(e.2); 87(2)(g.3)" := by decide
example : continuation .windingUp .markToMarketShares = some "ITA 88(1)(h)" := by decide
example : continuation .windingUp .insurance true = some "ITA 88(1)(g)(i)" := by decide
-- An amalgamation is not continued for the insurance provisions by these paragraphs.
example : continuation .amalgamation .insurance true = none := by decide

-- 87(2)(e.41): Predco elected under 10.1; a swap carried at $100,000 is worth $130,000 just before the amalgamation.
-- Predco includes $30,000 for its last year; Amalco carries the swap at $130,000, and at its year-end value of $120,000
-- deducts $10,000.
def swap : Position := { carried := 10000000, value := 13000000 }
example : (Position.mark swap).1 = 3000000 := by decide
example : newCarried true swap = some 13000000 := by decide
example : (Position.mark ⟨13000000, 12000000⟩).1 = -1000000 := by decide
-- Predco had not elected: no deemed reacquisition.
example : newCarried false swap = none := by decide

-- 88(1)(j): Subco's forward, carried at $50,000, is worth $45,000 just before it is distributed to the parent: Subco
-- deducts $5,000 for the year deemed to end then, and the parent carries it at $45,000.
example : windUpMark ⟨5000000, 0⟩ 4500000 = (-500000, 4500000) := by decide

-- 87(2)(e.42): Predco's 10.1(7) deferred $8,000 profit is realized by Amalco when it sells the derivative for $70,000.
def trans : Transition := { cost := 6000000, startValue := 6800000 }
example : inheritedOnDisposition trans 7000000 = 1000000 := by decide

-- 87(2)(g.3): Predco's $40,000 loss suspended under 40(3.4) continues in Amalco.
example : ({ loss := 4000000 } : Suspended).continued = 4000000 := by decide
-- Control of Predco is acquired on the amalgamation: released to Predco just before.
def lre : Suspended := { loss := 4000000, lossRestrictionEvent := true }
example : lre.continued = 0 ∧ lre.released = 4000000 := by decide
example : (explain lre).conclusion = false := by decide

-- 88(1)(g)(ii): an insurer's winding-up gives each corporation an extra year.
example : (insurerExtraYears true).length = 2 ∧ insurerExtraYears false = [] := by decide

-- 88(1)(h): Subco held a bank share 300 days and the parent 100 days after the winding-up: 400 days, not short-held;
-- the parent counts Subco's $2,000 of dividends with its own $1,000.
def bankShare : DistributedShare := { subsidiaryDays := 300, parentDays := 100, subsidiaryDividends := 200000, parentDividends := 100000 }
example : bankShare.heldDays = 400 ∧ bankShare.shortHeld = false ∧ bankShare.dividends = 300000 := by decide

end Canteen.Tests.ContinuityDeemings
