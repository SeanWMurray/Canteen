import Canteen.ITA.S96.PartnershipAllocations

/-!
# Tests: partnership allocations (103), retired partners (96(1.1)), limited partners (96(2.4), (2.5))

A two-person partnership earning $200,000: a dentist who does all the work, and the dentist's spouse, who contributed
little capital. Constructed examples.
-/

namespace Canteen.Tests.PartnershipAllocations

open Canteen Canteen.ITA Canteen.ITA.PartnershipAllocations

def dentist : Share := { name := "the dentist", agreed := 10000000, reasonable := 19000000, nonArmsLength := true }
def spouse : Share := { name := "the spouse", agreed := 10000000, reasonable := 1000000, nonArmsLength := true }

-- 103(1.1): a 50-50 split between spouses not reflecting work or capital (judged unreasonable): $190,000 and $10,000.
def split : Facts := { shares := [dentist, spouse], unreasonable := .judged "J-103-1.1" true }
example : allocated split dentist = 19000000 ∧ allocated split spouse = 1000000 ∧ (explain split).reliesOn = ["J-103-1.1"] := by decide
-- Reasonable (judged): the agreement stands.
example : allocated { split with unreasonable := .judged "J-103-1.1" false } spouse = 10000000 := by decide
-- 103(1): an arm's length partner given all the losses to shelter its income, the principal reason being tax (judged).
example : allocated { shares := [], taxMotivated := .judged "J-103-1" true } { name := "investor", agreed := 5000000, reasonable := 2000000 } = 2000000 := by
  decide

-- 96(1.1): a retired partner allocated $40,000 of the firm's income: included.
example : retiredInclusion true 4000000 = 4000000 := by decide

-- 96(2.4): a limited partner under provincial law; a general partner whose loss is guaranteed (b); an LLP partner (only
-- the negligence shield): not limited; an exempt interest.
example : ({ limitedLiability := true } : MemberFacts).limitedPartner = true ∧ ({ protected_ := true } : MemberFacts).limitedPartner = true ∧
    ({} : MemberFacts).limitedPartner = false ∧ ({ limitedLiability := true, exempt := true } : MemberFacts).limitedPartner = false := by decide

end Canteen.Tests.PartnershipAllocations
