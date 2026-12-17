import Canteen.ITA.S95.NonQualifyingBusiness

/-!
# Tests: non-qualifying countries and businesses, and specified persons or partnerships (95(1))

Constructed examples; the jurisdictions are invented.
-/

namespace Canteen.Tests.NonQualifyingBusiness

open Canteen Canteen.ITA Canteen.ITA.NonQualifyingBusiness

-- Isla, with no treaty, no exchange agreement and the Convention not in force, which Canada invited to negotiate on
-- June 1, 2015: a non-qualifying country at the end of 2026 (more than 60 months later), not at the end of 2019.
def isla : Jurisdiction := { name := "Isla", approachedOn := some 20150601 }
example : isla.nonQualifying 20261231 = true ∧ isla.nonQualifying 20191231 = false := by decide
-- The Convention comes into force for it: no longer non-qualifying.
example : ({ isla with conventionInForce := true } : Jurisdiction).nonQualifying 20261231 = false := by decide
-- A treaty jurisdiction, and one never approached, are never non-qualifying.
example : ({ isla with treatyOrSigned := true } : Jurisdiction).nonQualifying 20261231 = false := by decide
example : ({ isla with approachedOn := none } : Jurisdiction).nonQualifying 20261231 = false := by decide
-- Before 2014, a jurisdiction Canada was negotiating with on March 19, 2007 was not non-qualifying.
-- 95(1.1): the British Virgin Islands, approached in 2005, are deemed to have an agreement from January 1 to March 10,
-- 2014 (before the Convention test applies, after February 2014), and not after.
def bvi : Jurisdiction := { name := "British Virgin Islands", approachedOn := some 20050101 }
example : bvi.nonQualifying 20131231 = true ∧ bvi.nonQualifying 20140131 = false ∧ bvi.nonQualifying 20140401 = true := by
  decide
def old : Jurisdiction := { name := "Vela", approachedOn := some 20070101, negotiating2007 := true }
example : old.nonQualifying 20131231 = false ∧ old.nonQualifying 20141231 = true := by decide

-- A foreign affiliate's resort in Isla earns $1,000,000, $50,000 of it interest on its bank deposits: $950,000 is income
-- from a non-qualifying business, not active business income.
def resort : Business := { where_ := isla, income := 100000000, propertyIncome := 5000000 }
example : resort.nonQualifying 20261231 = true ∧ resort.nonQualifyingIncome 20261231 = 95000000 := by decide
example : resort.canBeActive 20261231 = false ∧ (explain resort 20261231).conclusion = true := by decide
-- An investment business in Isla is not a non-qualifying business (it is foreign accrual property income instead).
example : ({ resort with kind := .investmentBusiness } : Business).nonQualifying 20261231 = false := by decide

-- Specified persons or partnerships.
example : Relation.residentNonArmsLength.specified = true ∧ (Relation.affiliateOf true).specified = true := by decide
example : (Relation.partnershipWith false).specified = false ∧ Relation.unrelated.specified = false := by decide

end Canteen.Tests.NonQualifyingBusiness
