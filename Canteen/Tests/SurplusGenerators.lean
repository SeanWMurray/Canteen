import Canteen.ITA.Reg5900.SurplusGenerators

/-!
# Tests: foreign tax credit generators in underlying foreign tax (Regulations 5907(1.03) to (1.09))

Constructed examples.
-/

namespace Canteen.Tests.SurplusGenerators

open Canteen Canteen.ITA Canteen.ITA.SurplusGenerators

-- Canco's Luxembourg affiliate holds preferred shares of a US affiliate that the US treats as debt (dividends
-- deductible). The US affiliate pays $300,000 of US tax on its FAPI: none counts as underlying foreign tax.
def prefs : Link := ⟨.foreignAffiliate, .equityLinkedAffiliate, { dividendsDeductible := true }⟩
example : counted ⟨30000000, true⟩ [prefs] = 0 := by decide
-- Its $200,000 of tax on active business earnings still counts.
example : counted ⟨20000000, false⟩ [prefs] = 20000000 := by decide
-- A US LLC that the US disregards (so Canco owns "less" only because of entity classification): no generator.
def llc : Link := ⟨.corporation, .particularAffiliate, { ownsLessAbroad := true, onlyEntityClassification := true }⟩
example : counted ⟨30000000, true⟩ [llc] = 30000000 := by decide
-- A partnership whose foreign income allocation differs only on a member's withdrawal: no generator.
example : counted ⟨30000000, true⟩
    [⟨.partnershipOfAffiliate, .partnershipWithPertinentMember,
      { lesserPartnershipShare := true, onlyPartnershipDifferences := true }⟩] = 30000000 := by decide
-- A sister company's affiliate funded the particular affiliate with an interest-free loan as part of the series, and
-- holds shares the foreign law treats it as not fully owning: the related funder is a specified owner.
example : counted ⟨30000000, true⟩ [⟨.relatedFunder true, .fundingChain true, { ownsLessAbroad := true }⟩] = 0 := by
  decide
-- The same funding on arm's length terms: outside the rule.
example : counted ⟨30000000, true⟩ [⟨.relatedFunder false, .fundingChain false, { ownsLessAbroad := true }⟩] =
    30000000 := by decide

#guard (explain ⟨30000000, true⟩ [prefs]).conclusion
#guard !(explain ⟨30000000, true⟩ [llc]).conclusion
