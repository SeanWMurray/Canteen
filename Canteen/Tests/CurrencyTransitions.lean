import Canteen.ITA.S261.CurrencyTransitions

/-!
# Tests: 261(10) to (22)

Constructed examples.
-/

namespace Canteen.Tests.CurrencyTransitions

open Canteen Canteen.ITA Canteen.ITA.FunctionalCurrency Canteen.ITA.CurrencyTransitions

-- 261(10): a US-dollar functional currency corporation owes €10,000,000 borrowed when it reported in Canadian
-- dollars; settled at the transition it would have had a US$400,000 gain. Paying €2,500,000: US$100,000; the rest:
-- US$300,000.
example : paymentResults 400000_00 10000000_00 [2500000_00, 7500000_00] = [100000_00, 300000_00] := by decide
-- A loss of US$400,000 instead.
example : paymentResult (-400000_00) 2500000_00 10000000_00 = -100000_00 := by decide
-- (10)(a)(ii): in a reversionary year, at 1.35.
example : reversionaryA 400000_00 1350000 = 540000_00 := by decide
-- (10.1): parked when the lender sells it to an affiliate for €9,000,000 (all principal).
example : parkedPayment true 9000000_00 9500000_00 = 9000000_00 := by decide

-- (11): US$100,000 instalments due when the rate was 1.30 and 1.40, US$250,000 of tax, and 1.35 on the balance-due
-- day: $130,000 and $140,000 paid, a $67,500 balance, and $337,500 of tax for interest and penalties.
def obligations : List (Cents × Rate) := [(100000_00, 1300000), (100000_00, 1400000)]
example : instalmentsCad obligations = [130000_00, 140000_00] ∧ balanceCad 250000_00 obligations 1350000 = 67500_00 := by decide
example : deemedTaxPayable 250000_00 obligations 1350000 = 337500_00 := by decide

-- (15): a US$100,000 loss of a functional currency year carried back to a Canadian currency year (1.25 on its last
-- day): $125,000; a $135,000 reversionary loss carried back to a functional year (1.35): US$100,000; and to a Canadian
-- year: $125,000.
example : carriedBack .functional .canadian 100000_00 1250000 1350000 = 125000_00 := by decide
example : carriedBack .reversionary .functional 135000_00 1250000 1350000 = 100000_00 := by decide
example : carriedBack .reversionary .canadian 135000_00 1250000 1350000 = 125000_00 := by decide
example : carriedBack .canadian .functional 135000_00 1250000 1350000 = 135000_00 := by decide

-- (16): a Canadian-dollar subsidiary wound up into a US-dollar parent: reports in US dollars; a US-dollar subsidiary
-- into a Canadian-dollar parent: deemed to revoke; into a euro parent: revoke with an instantaneous reversionary year.
example : ({ subsidiary := .cad, parent := .usd } : Combination).reportingAfter = .usd := by decide
example : ({ subsidiary := .usd, parent := .cad } : Combination).deemedRevocation = true := by decide
example : ({ subsidiary := .usd, parent := .eur } : Combination).instantReversion = true := by decide
example : ({ subsidiary := .usd, parent := .cad } : Combination).instantReversion = false := by decide
-- (17.1): two US-dollar predecessors: the new corporation elects US dollars; one revoked in time, or a Canadian one: no.
example : amalgamatedCurrency [.usd, .usd] false = some .usd ∧ amalgamatedCurrency [.usd, .usd] true = none := by decide
example : amalgamatedCurrency [.usd, .cad] false = none := by decide

-- (18): a transfer of a US-dollar bond to a Canadian-dollar sister to report its gain in Canadian dollars.
example : ministerMayDirect true true true = true ∧ ministerMayDirect true true false = false := by decide
-- (20), (21): a loan to a related US-dollar company, whose currency rose: a $50,000 loss that would be a $20,000 gain
-- without the fluctuation: the $20,000 gain; a better result stands.
example : specifiedResult true true (-50000_00) 20000_00 = 20000_00 ∧ specifiedResult true true 30000_00 20000_00 = 30000_00 := by decide
example : specifiedResult false true (-50000_00) 20000_00 = -50000_00 := by decide

example : (explain 400000_00 10000000_00 2500000_00).conclusion = true := by decide

end Canteen.Tests.CurrencyTransitions
