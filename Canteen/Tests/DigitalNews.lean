import Canteen.ITA.S118_02.DigitalNews

/-!
# Tests: the digital news subscription credit (118.02)

Constructed examples.
-/

namespace Canteen.Tests.DigitalNews

open Canteen Canteen.ITA Canteen.ITA.DigitalNews

-- Ana pays $240 in 2023 for a daily paper's digital edition and $300 for a second outlet: $540, capped at $500, gives $75.
def daily : Subscription := { paid := 24000 }
def second : Subscription := { paid := 30000 }
example : total 2023 [daily, second] = 54000 := by decide
example : credit 2023 [daily, second] = 7500 := by decide

-- A print-and-digital bundle at $400 where the digital-only edition costs $180 counts at $180.
def bundle : Subscription := { paid := 40000, bundled := true, comparable := some 18000 }
example : expense 2023 bundle = 18000 := by decide
-- With no digital-only edition, half the $400.
example : expense 2023 { bundle with comparable := none } = 20000 := by decide

-- A video streaming service is not a digital news subscription.
example : expense 2023 { paid := 20000, qualifies := false } = 0 := by decide

-- The outlet loses its status in March 2023 while listed; the Minister delists it in 2023. Payments count through 2023,
-- not in 2024.
def lapsed : Subscription := { paid := 12000, qualifies := false, listedWhenCeased := true, delistedIn := some 2023 }
example : expense 2023 lapsed = 12000 := by decide
example : expense 2024 lapsed = 0 := by decide

-- The credit ended with 2024.
example : credit 2025 [daily] = 0 := by decide

-- Ana and her spouse share the $500: $300 and $200 is within it; $400 and $300 is not.
example : sharedOk [30000, 20000] 50000 = true := by decide
example : sharedOk [40000, 30000] 50000 = false := by decide

#guard (explain 2023 [daily, second]).conclusion
#guard !(explain 2025 [daily]).conclusion

end Canteen.Tests.DigitalNews
