import Canteen.ITA.S142.ResidualAmortization

/-!
# Tests: spreading a financial institution's gain or loss on a specified debt obligation, ITR 9200 to 9204

Constructed examples. The bank's taxation years end on 31 October.
-/

namespace Canteen.Tests.ResidualAmortization

open Canteen Canteen.ITA Canteen.ITA.ResidualAmortization

def d (y m dd : Nat) : Date := ⟨y, m, dd⟩

def bankYears : List Date := [d 2026 10 31, d 2027 10 31, d 2028 10 31, d 2029 10 31, d 2030 10 31, d 2031 10 31]

/-! ## 9200(2): the amortization date -/

-- (a): a five-year bond sold on 30 June 2026, due 30 June 2031.
def bond : Obligation := ⟨d 2026 6 30, some (d 2031 6 30), true, false, false, none, none⟩
example : bond.amortizationDate = d 2031 6 30 := by decide
-- (a): one already past its final payment day amortizes to the day of disposition; (b) so does a perpetual one.
example : { bond with finalPayment := some (d 2026 1 1) }.amortizationDate = d 2026 6 30 := by decide
example : { bond with finalPayment := none }.amortizationDate = d 2026 6 30 := by decide
-- (c): a floating-rate note due in 2036 that resets on 15 January 2027 amortizes to the reset.
def floater : Obligation := ⟨d 2026 6 30, some (d 2036 6 30), true, true, true, some (d 2027 1 15), none⟩
example : floater.amortizationDate = d 2027 1 15 := by decide
-- A rate not expected to track the market is not (c): back to the final payment.
example : { floater with marketRateExpected := false }.amortizationDate = d 2036 6 30 := by decide
-- (d): the financial statements amortize the gain to 31 December 2029: that governs.
example : { floater with bookPeriodEnd := some (d 2029 12 31) }.amortizationDate = d 2029 12 31 := by decide

/-! ## 9203(2): the allocation -/

-- 1,827 days from 30 June 2026 to 30 June 2031; a $100,000 residual gain: $6,787.08 to the year of sale (124 days),
-- about $20,000 to each full year, and the last $13,245.76 to the year the bond matures.
example : bond.periodDays = 1827 := by decide
def bondSchedule : List Int := schedule 10000000 bond none bankYears
example : bondSchedule = [678708, 1997810, 2003284, 1997811, 1997811, 1324576] := by decide
example : bondSchedule.sum = 10000000 := by decide
-- A loss spreads the same way.
example : (schedule (-10000000) bond none bankYears).sum = -10000000 := by decide
-- A 30-year bond is spread over 20 years at most.
example : { bond with finalPayment := some (d 2056 6 30) }.periodEnd = d 2046 6 30 := by decide

/-! ## 9203(3), (4): the weighted average amortization date -/

-- 30 bonds with 1,000 days to go and $1,000 of residual each, and 30 with 3,000 days and $3,000 each: the weighted
-- average is 2,500 days.
def block : Group := ⟨true, true, [⟨30, 1000, 100000⟩, ⟨30, 3000, 300000⟩], none⟩
example : block.count = 60 ∧ block.qualifies = true ∧ block.weightedDays = 2500 := by decide
example : periodDays bond (some block) = 2501 := by decide
-- 49 obligations do not qualify: each uses its own period.
def small : Group := ⟨true, true, [⟨49, 1000, 100000⟩], none⟩
example : small.qualifies = false ∧ periodDays bond (some small) = 1827 := by decide
-- Not elected in the return: no.
example : ({ block with elected := false } : Group).qualifies = false := by decide
-- 9203(4)(b): a reasonable estimate.
example : ({ block with estimate := some 2490 } : Group).weightedDays = 2490 := by decide

/-! ## 9203(1): the method -/

example : Method.allowed false .substantiallySimilar = true := by decide
example : Method.allowed false .financialStatements = false := by decide
example : Method.allowed true .financialStatements = true := by decide

/-! ## 9201: the transition amount -/

-- A bond bought in 1990 for $90,000, with a $100,000 principal: $6,000 of discount was put into profit but $4,000 into
-- income: $2,000.
def legacy : Legacy := ⟨true, false, 10000000, 9000000, 600000, 400000⟩
example : legacy.transition = 200000 := by decide
-- Bought for $110,000 instead: a premium: −$2,000.
example : { legacy with cost := 11000000 }.transition = -200000 := by decide
-- Regulation 7000(2) applied, or bought later: nil.
example : { legacy with rule7000Applied := true }.transition = 0 := by decide
example : { legacy with acquiredBefore := false }.transition = 0 := by decide

/-! ## 9202: prescribed obligations -/

def optOut : Election := ⟨true, 2026, d 2026 10 31, d 2027 4 30, false, none⟩
def plainYear : Year := ⟨2026, d 2026 10 31, false, none, none, none⟩
def sale (o : Obligation) : Disposition := ⟨o, false, false, false, false, 0, 0⟩

-- (2): an amortization date within two years after 31 October 2026: the floater (15 January 2027) is prescribed, the
-- bond (2031) is not.
example : (sale floater).prescribed plainYear = true := by decide
example : (sale bond).prescribed plainYear = false := by decide
-- 31 October 2028 is the last day that is within two years.
example : (sale { bond with finalPayment := some (d 2028 10 31) }).prescribed plainYear = true := by decide
example : (sale { bond with finalPayment := some (d 2028 11 1) }).prescribed plainYear = false := by decide
-- (3): GAAP requires amortization and the bank elected out on time: the floater is not prescribed.
def gaapYear : Year := { plainYear with gaapAmortizes := true, optOut := some optOut }
example : (sale floater).prescribed gaapYear = false := by decide
-- 9202(1): received on 1 May 2027, more than six months after the year end and not accepted: no election.
example : (sale floater).prescribed { gaapYear with optOut := some { optOut with received := d 2027 5 1 } } = true := by
  decide
-- Revoked from 2026: no election for 2026.
def revoked : Election := { optOut with revokedFrom := some 2026 }
example : (sale floater).prescribed { gaapYear with optOut := some revoked } = true := by decide
-- (4): a de minimis election with no amount specified: residual gains of $4,800 and losses of $300 in the transaction.
def smallYear : Year := { plainYear with deMinimis := some optOut }
def smallSale : Disposition := { sale bond with transactionGains := 480000, transactionLosses := 30000 }
example : smallSale.prescribed smallYear = true := by decide
-- The election specifies $2,000: $4,500 net is too much.
example : smallSale.prescribed { smallYear with specified := some 200000 } = false := by decide
-- Net losses count the same way.
def lossSale : Disposition := { smallSale with transactionGains := 0, transactionLosses := 500001 }
example : lossSale.prescribed smallYear = false := by decide
-- (5): redeemed by the issuer, or callable at any time: prescribed; bought back in the open market: not.
example : ({ sale bond with extinguished := true } : Disposition).prescribed plainYear = true := by decide
def boughtBack : Disposition := { sale bond with extinguished := true, openMarketPurchase := true }
example : boughtBack.prescribed plainYear = false := by decide
example : ({ sale bond with holderCanCall := true } : Disposition).prescribed plainYear = true := by decide

/-! ## 9204: reorganizations and cessation -/

-- (2): the subsidiary is wound up into its parent (31 December year ends) on 31 May 2027: its year is taken to end
-- then.
def parentYears : List Date := [d 2026 12 31, d 2027 12 31, d 2028 12 31, d 2029 12 31, d 2030 12 31, d 2031 12 31]
def wound : List Date := successionYearEnds bankYears (d 2027 5 31) parentYears
example : wound = [d 2026 10 31, d 2027 5 31, d 2027 12 31, d 2028 12 31, d 2029 12 31, d 2030 12 31,
    d 2031 12 31] := by decide
def woundSchedule : List Int := schedule 10000000 bond none wound
example : woundSchedule = [678708, 1160372, 1171319, 2003284, 1997811, 1997810, 990696] := by decide
-- The subsidiary gets its years to the winding-up; the parent the rest, $100,000 in all.
example : woundSchedule.sum = 10000000 := by decide
example : split bankYears (d 2027 5 31) woundSchedule =
    ([678708, 1160372], [1171319, 2003284, 1997811, 1997810, 990696]) := by decide
-- (5): ceasing the business accelerates; an amalgamation does not; (5.1) a non-resident's Canadian part does.
example : Cessation.ceased.accelerates false true true = true := by decide
example : Cessation.reorganization.accelerates false true true = false := by decide
example : Cessation.ceasedInCanada.accelerates true true true = true := by decide
example : Cessation.ceasedInCanada.accelerates false true true = false := by decide

end Canteen.Tests.ResidualAmortization
