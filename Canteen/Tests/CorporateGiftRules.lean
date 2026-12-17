import Canteen.ITA.S110_1.CorporateGiftRules

/-!
# Tests: the rest of a corporation's gifts (110.1(2), (4), (5), (7), (10) to (18))

Constructed examples.
-/

namespace Canteen.Tests.CorporateGiftRules

open Canteen Canteen.ITA Canteen.ITA.CorporateGiftRules

-- (2): a $10,000 gift with a filed receipt counts; without one it does not.
def receipted : Evidence := { kind := .charitable, receipt := true }
example : counted receipted 1000000 = 1000000 := by decide
example : counted { receipted with receipt := false } 1000000 = 0 := by decide
-- (2)(b): a cultural gift needs the 33(1) certificate too.
example : counted { kind := .cultural, receipt := true } 5000000 = 0 := by decide
example : counted { kind := .cultural, receipt := true, culturalCertificate := true } 5000000 = 5000000 := by decide
-- (2)(c): an ecological gift needs both certificates.
example : counted { kind := .ecological, receipt := true, ecologicalCertificates := true } 5000000 = 5000000 := by decide
example : counted { kind := .ecological, receipt := true } 5000000 = 0 := by decide
example : (explain receipted 1000000).conclusion = true := by decide

-- (4): a partnership gives $90,000; a 1/3 corporate partner is deemed to give $30,000 in its year in which the
-- partnership's fiscal period ends.
def pg : PartnershipGift := { eligible := 9000000, shareNum := 1, shareDen := 3, yearEnding := 2026 }
example : pg.share = 3000000 := by decide
-- A corporation that left the partnership before the end of the fiscal period gets nothing.
example : { pg with memberAtEnd := false }.share = 0 := by decide

-- (5): land the Minister of the Environment values at $400,000.
example : (Ecological.land 40000000).value = 40000000 := by decide
-- (5)(b): a conservation easement worth $50,000 on its own that cuts the land's value by $180,000: $180,000.
example : (Ecological.covenant 5000000 18000000).value = 18000000 := by decide

-- (7): a corporation dissolved in 2025 whose donated shares the donee sells in 2027: the gift counts in its last
-- taxation year (2025). A predecessor in an amalgamation keeps 2027 (the amalgamated corporation continues it).
def dissolved : Ceased := { deemedYear := 2027, lastYear := 2025 }
example : dissolved.year = 2025 := by decide
example : { dissolved with amalgamatedOrWoundUp := true }.year = 2027 := by decide

-- (10): granting the option gives nothing.
example : grantAmount = 0 := by decide
-- (11), (12): the donee exercises an option on land worth $500,000, paying $100,000 for it and $10,000 for the option:
-- 80% of $500,000 covers $110,000, so the proceeds are $500,000 and $390,000 is added to the (1)(a) total.
def ex : OptionsToDonees.Exercised := { value := 50000000, paidForProperty := 10000000, paidForOption := 1000000 }
example : exercisedProceeds ex = 50000000 ∧ exercisedAmount ex = 39000000 := by decide
-- Paying $450,000 (over 80%), with no intention shown: no gift, and the proceeds are what was paid.
def full : OptionsToDonees.Exercised := { ex with paidForProperty := 45000000 }
example : exercisedAmount full = 0 ∧ exercisedProceeds full = 45000000 := by decide
-- The same with an intention to give established (a judgment call): a $40,000 gift.
example : exercisedAmount { full with intention := .judged "J-110.1-11" true } = 4000000 := by decide
-- (13): the donee sells the option for $80,000 (property worth $500,000), having paid $10,000: $70,000.
example : soldAmount { value := 50000000, paidForOption := 1000000, received := 8000000 } = 7000000 := by decide

-- (14), (15): the donee hands back the very property: no gift and no disposition.
example : returnedGift { originalValue := 2000000, returned := .same } = 0 := by decide
-- Other property worth $5,000 returned for a $20,000 gift: the original is disposed of for $20,000 and $15,000 survives;
-- the donee files an information return.
def back : ReturnedProperty.Facts := { originalValue := 2000000, returned := .other 500000 }
example : returnedGift back = 1500000 ∧ returnedProceeds back = some 2000000 ∧ informationReturn back = true := by decide

-- (18): a December 31, 2024 year end; $25,000 given by electronic transfer on February 10, 2025, deductible and
-- deducted for 2024: it counts in 2024.
def early : Extension :=
  { yearEnd := ⟨2024, 12, 31⟩, made := ⟨2025, 2, 10⟩, form := .electronic, wouldBeDeductible := true, deducted := true }
example : early.applies = true ∧ early.year = 2024 := by decide
-- Made in March 2025: too late.
example : { early with made := ⟨2025, 3, 3⟩ }.year = 2025 := by decide
-- A gift of shares: not covered.
example : { early with form := .other }.year = 2025 := by decide
-- A year ending October 31, 2024 (before November 15): not covered.
example : { early with yearEnd := ⟨2024, 10, 31⟩, made := ⟨2024, 12, 1⟩ }.applies = false := by decide
-- Not deducted for the donation year: it stays in 2025.
example : { early with deducted := false }.year = 2025 := by decide

end Canteen.Tests.CorporateGiftRules
