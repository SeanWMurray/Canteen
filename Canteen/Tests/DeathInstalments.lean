import Canteen.ITA.S159.DeathInstalments

/-!
# Tests: paying tax from death and trust deemed dispositions in instalments

Constructed examples.
-/

namespace Canteen.Tests.DeathInstalments

open Canteen Canteen.ITA Canteen.ITA.DeathInstalments

-- Helen dies owning a cottage with a large gain: the final return's tax is $260,000, of which $200,000 is due to the
-- deemed disposition. The executor gives security and elects 10 instalments from April 30, 2027.
example : deferrable 26000000 6000000 = 20000000 := by decide
example : dueNow 26000000 6000000 10 true = 8000000 := by decide
example : schedule 20000000 10 2027 =
    [(2027, 2000000), (2028, 2000000), (2029, 2000000), (2030, 2000000), (2031, 2000000), (2032, 2000000),
     (2033, 2000000), (2034, 2000000), (2035, 2000000), (2036, 2000000)] := by decide

-- Uneven amounts: $100,000.01 over 3 years puts the extra cent in the first.
example : schedule 10000001 3 2027 = [(2027, 3333335), (2028, 3333333), (2029, 3333333)] := by decide

-- Twelve instalments, or no security, is not allowed.
example : validElection 12 true = false := by decide
example : dueNow 26000000 6000000 10 false = 26000000 := by decide

-- A family trust's 21-year deemed disposition adds $90,000 of tax; it elects five instalments.
example : dueNow 9500000 500000 5 true = 2300000 := by decide

example : (explain 26000000 6000000 10 true).conclusion = true := by decide
