import Canteen.ITA.S84_1.IntergenerationalTransfer

/-!
# Tests: intergenerational business transfers, 84.1(2.3) to (2.32), 40(1.1), (1.2), 152(4)(b.9), 160(1.5)

A parent sells qualified small business corporation shares of Opco, worth $1,000,000 with a $100 cost and $100 of
paid-up capital, to Holdco, controlled by the parent's 30-year-old daughter, for a $1,000,000 note. Constructed
examples.
-/

namespace Canteen.Tests.IntergenerationalTransfer

open Canteen Canteen.ITA Canteen.ITA.IntergenerationalTransfer

def daughter : Child := { name := "the daughter", relation := .child70_10, age := 30 }

def immediate : Facts :=
  { route := .immediate, controllingChildren := [daughter], subjectShares := .qualifiedSmallBusiness, commonSharesGoneMonths := some 12, childControlMonths := 48, engagementMonths := 48, activeBusinessMonths := 48, managementMonths := some 24 }

example : qualifies immediate = true := by decide
example : (conditions immediate).length = 8 := by decide

-- The sale to Holdco: without (2)(e), the $999,900 note over cost and paid-up capital would be a dividend.
def sale (ig : Bool) : SurplusStripping.Facts :=
  { description := "shares of Opco", subjectPaidUpCapital := 10000, adjustedCostBase := 10000, boot := 100000000, proceedsOtherwise := 100000000, intergenerational := ig }

example : SurplusStripping.dividend (sale false) = 99990000 := by decide
example : SurplusStripping.dividend (sale (deemedArmsLength immediate)) = 0 := by decide

-- (2.31)(c): the parent keeps de facto control (a judgment call): not an immediate transfer.
def deFacto : Facts := { immediate with deFactoControl := .judged "J-IGT-1" true }
example : qualifies deFacto = false := by decide
example : ((conditions deFacto).filter (fun c => !c.2)).map (·.1) = ["84.1(2.31)(c)"] := by decide
example : (explain deFacto).reliesOn = ["J-IGT-1"] := by decide

-- (2.32)(c) tests only de jure control: as a gradual transfer, with the final sale in year 8 and 30% kept.
def gradual : Facts :=
  { deFacto with route := .gradual, finalSaleMonths := some 96, interestsBefore := 100000000, interestsAfterFinalSale := 30000000, childControlMonths := 96, engagementMonths := 96, activeBusinessMonths := 96, managementMonths := some 60 }
example : qualifies gradual = true := by decide
example : (conditions gradual).length = 9 := by decide
-- (2.32)(f): a cent over 30% of qualified small business corporation shares fails; a family farm corporation may keep 50%.
example : qualifies { gradual with interestsAfterFinalSale := 30000001 } = false := by decide
example : qualifies { gradual with interestsAfterFinalSale := 50000000, subjectShares := .familyFarmOrFishing } = true := by
  decide
example : qualifies { gradual with finalSaleMonths := some 121 } = false := by decide
-- (2.32)(g): the children must keep control until the later of 60 months and the final sale time (96).
example : period gradual = 96 := by decide
example : qualifies { gradual with childControlMonths := 80 } = false := by decide
-- (2.32)(h): management within 60 months, or longer if reasonable.
example : qualifies { gradual with managementMonths := some 72 } = false := by decide
example : qualifies { gradual with managementMonths := some 72, longerReasonable := .judged "J-IGT-2" true } = true := by
  decide

-- (d): 50% of the common shares at any time after fails; (e): common shares kept beyond 36 months fails.
example : qualifies { immediate with highestClassBp := 5000 } = false := by decide
example : qualifies { immediate with commonSharesGoneMonths := some 37 } = false := by decide
example : qualifies { immediate with commonSharesGoneMonths := none } = false := by decide
-- (a): a second use of the exception after 2023; (b)(i): a trust.
example : qualifies { immediate with priorException := true } = false := by decide
example : qualifies { immediate with individual := false } = false := by decide

-- (2.3)(a): a niece's child qualifies as a child; a 17-year-old, or a friend, does not.
example : qualifies { immediate with controllingChildren := [{ daughter with relation := .nieceOrNephewsChild }] } = true := by
  decide
example : qualifies { immediate with controllingChildren := [daughter, { daughter with age := 17 }] } = false := by decide
example : qualifies { immediate with controllingChildren := [{ daughter with relation := .other }] } = false := by decide
example : qualifies { immediate with controllingChildren := [] } = false := by decide

-- (2.3)(g): the daughter dies 20 months in; the continuing conditions are deemed met then.
def death : Facts :=
  { immediate with childControlMonths := 20, engagementMonths := 20, activeBusinessMonths := 20, managementMonths := none, relief := some (.deathOrImpairment, 20) }
example : qualifies death = true := by decide
-- (2.3)(h): creditors take the assets at 20 months: the business conditions are met, but not the children's control.
example : qualifies { death with relief := some (.creditors, 20) } = false := by decide
example : qualifies { death with relief := some (.creditors, 20), childControlMonths := 36 } = true := by decide
-- (2.3)(e): the daughter sells everything at arm's length at 30 months.
example : qualifies { immediate with childControlMonths := 30, engagementMonths := 30, activeBusinessMonths := 30, relief := some (.armsLengthSale, 30) } = true := by decide

-- (2.3)(b): a partner's deemed shares (hundredths): its specified proportion, or its share of the value.
example : deemedShares (some 2500) 0 0 = 2500 := by decide
example : deemedShares none 30000000 120000000 = 2500 := by decide

-- 40(1.2): the reserve on a $500,000 gain with $400,000 still owing runs over ten years: ⁹⁄₁₀ cap in year one, then …
def note (n : Nat) : CapitalGains.Disposition :=
  { description := "shares of Opco", proceeds := 50000000, adjustedCostBase := 0, reasonableReserve := 40000000, precedingYears := n }
example : (withReserve immediate (note 0)).reserveLimit = 40000000 := by decide
example : (withReserve immediate (note 5)).reserveLimit = 20000000 := by decide
example : (withReserve immediate (note 9)).reserveLimit = 0 := by decide
-- … against the five-year reserve: none after four years.
example : (withReserve deFacto (note 5)).reserveLimit = 0 := by decide
-- 40(1.1): a qualified small business corporation share sold to a resident child.
example : toChild true true .qualifiedSmallBusinessShare = true := by decide
example : toChild true false .farmOrFishingProperty = false := by decide

-- 152(4)(b.9): three more years for an immediate transfer, ten for a gradual one. 160(1.5): joint liability.
example : extraReassessmentYears immediate = 3 ∧ extraReassessmentYears gradual = 10 := by decide
example : jointLiability immediate 30000000 5000000 = 25000000 := by decide

end Canteen.Tests.IntergenerationalTransfer
