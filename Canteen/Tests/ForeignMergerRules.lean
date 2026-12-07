import Canteen.ITA.S87.ForeignMergerRules

/-!
# Tests: 87(1.4), (2.2), (8.3) to (8.5)

Constructed examples.
-/

set_option maxRecDepth 4000

namespace Canteen.Tests.ForeignMergerRules

open Canteen Canteen.ITA Canteen.ITA.ForeignMergerRules

-- 87(1.4): a subsidiary owned 60% by the parent and 40% by another wholly-owned subsidiary: wholly owned; one share
-- held by a director: not.
example : whollyOwned [.parent, .whollyOwnedSubsidiary] = true := by decide
example : whollyOwned [.parent, .other] = false := by decide

-- 87(2.2): an insurer amalgamating continues for 138 and the 12(1) reserves, not for unrelated provisions.
example : continuesFor true .s138 = true ∧ continuesFor true .reserves12_1 = true := by decide
example : continuesFor false .s138 = false ∧ continuesFor true .other = false := by decide

-- 87(8.31): a partnership with one arm's length member deals at arm's length; a partnership acquirer with a non-arm's
-- length non-resident member is a non-arm's length non-resident.
example : armsLength [false, true] = true ∧ armsLength [false, false] = false := by decide
example : nonArmsNonResident [true, false] true = true ∧ nonArmsNonResident [true, true] true = false := by decide

-- 87(8.3): Canco's two Dutch affiliates merge, and the merged company is sold to an unrelated US buyer as part of the
-- series: the rollover is denied, and Canco's shares (cost $1,000,000, worth $4,000,000) are disposed of at value.
def sale : Sale := { affiliateAfter := true, disposition := true, armsLengthPairs := [[true]] }
example : sale.deniesRollover = true := by decide
example : gainOnMerger sale 1000000_00 4000000_00 = 3000000_00 ∧ newShareCost sale 1000000_00 4000000_00 = 4000000_00 := by
  decide
-- (c)(i)(A): sold instead to an arm's length affiliate in which Canco has a qualifying interest: the rollover stands.
example : ({ sale with qualifyingInterestAffiliate := true } : Sale).deniesRollover = false := by decide
-- (c)(i)(B): the shares sold are not excluded property: the rollover stands (the gain is FAPI instead).
example : ({ sale with notExcludedProperty := true } : Sale).deniesRollover = false := by decide
-- (c)(ii): sold to the non-resident parent of Canco: denied, unless a controlled foreign affiliate buys.
def toParent : Sale :=
  { affiliateAfter := true, disposition := true, armsLengthPairs := [[false]], nonResidentNonArms := true }
example : toParent.deniesRollover = true := by decide
example : ({ toParent with controlledAffiliate := true } : Sale).deniesRollover = false := by decide
example : ({ toParent with canadianShare := true } : Sale).deniesRollover = false := by decide
-- (a): the merged company is not a foreign affiliate: (8.3) does not apply.
example : ({ sale with affiliateAfter := false } : Sale).deniesRollover = false := by decide
example : gainOnMerger { sale with disposition := false } 1000000_00 4000000_00 = 0 := by decide

-- 87(8.4), (8.5): two related US corporations merge; the disposing one held Canadian real estate company shares (taxable
-- Canadian property, not treaty-protected) with an adjusted cost base of $2,000,000 worth $9,000,000, and they elect
-- on 2026-06-01 for a 2026-06-30 filing-due date: disposed of at $2,000,000, no gain, the new cost $2,000,000.
def merger : SameCountry :=
  { subject := .share, electionFiled := some ⟨2026, 6, 1⟩, filingDue := ⟨2026, 6, 30⟩,
    cost := 2000000_00, acb := 2000000_00, value := 9000000_00 }
example : merger.applies = true ∧ merger.gain = 0 ∧ merger.newCost = 2000000_00 := by decide
-- Late election, or no election: a $7,000,000 gain and a $9,000,000 cost.
example : ({ merger with electionFiled := some ⟨2026, 7, 1⟩ } : SameCountry).gain = 7000000_00 := by decide
example : ({ merger with electionFiled := none } : SameCountry).newCost = 9000000_00 := by decide
-- (d): a loss restriction event for the Canadian company within 24 months in the series: no rollover.
example : ({ merger with lossRestrictionEvent := true } : SameCountry).applies = false := by decide
-- (b): treaty-protected property, or a cash payment to an outside shareholder: no rollover.
example : ({ merger with treatyProtected := true } : SameCountry).applies = false := by decide
example : ({ merger with boot := true } : SameCountry).applies = false := by decide
-- (8.5)(a): a partnership interest costing $500,000 (adjusted cost base $300,000): no disposition, the new
-- corporation's cost $500,000, and it continues the disposing corporation.
def interest : SameCountry := { merger with subject := .partnershipInterest, cost := 500000_00, acb := 300000_00 }
example : interest.disposes = false ∧ interest.gain = 0 ∧ interest.newCost = 500000_00 ∧ interest.continues = true := by
  decide

example : (explain merger).conclusion = true := by decide

end Canteen.Tests.ForeignMergerRules
