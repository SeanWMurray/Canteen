import Canteen.ITA.S125_4.CanadianProduction

/-!
# Tests: what is a Canadian film or video production, Regulation 1106

Constructed examples.
-/

namespace Canteen.Tests.CanadianProduction

open Canteen Canteen.ITA Canteen.ITA.CanadianProduction

-- A Toronto feature: Canadian director, screenwriter and lead, an American second lead, Canadian art director and
-- editor, an American cinematographer and composer: 7 points.
def crew : LiveAction := { director := some true, screenwriter := some true, lead1 := some true, lead2 := some false,
                           artDirector := some true, photography := some false, composer := some false,
                           editor := some true }
def feature : Production := { kind := .liveAction crew false, serviceCosts := 1000000_00,
                              canadianServiceCosts := 800000_00, postProductionCosts := 200000_00,
                              postProductionInCanada := 200000_00 }
example : crew.points = 7 ∧ feature.canadian = true := by decide
-- With an American director and screenwriter it has only 3 points, and neither key position: not Canadian.
example : ({ feature with kind := .liveAction { crew with director := some false, screenwriter := some false } false } :
    Production).canadian = false := by decide
-- Only 70% of service costs to Canadians: not Canadian.
example : ({ feature with canadianServiceCosts := 700000_00 } : Production).canadian = false := by decide
-- (8): a script co-written with an American, by a Canadian principal writer, based on a Canadian novel: Canadian.
example : screenwriter true true true = some true ∧ screenwriter true true false = some false := by decide

-- An animated series: Canadian director and lead voice, key animation in Canada, plus a Canadian composer and editor,
-- and layout in Canada: 6 points with the key positions.
def toon : Animation := { director := some true, leadVoice := some true, composer := some true, editor := some true,
                          layoutInCanada := true, keyAnimationInCanada := true }
example : toon.points = 6 ∧ ({ feature with kind := .animation toon } : Production).canadian = true := by decide
-- Key animation overseas: fails (7).
def overseas : Animation := { toon with keyAnimationInCanada := false, designSupervisor := some true }
example : ({ feature with kind := .animation overseas } : Production).canadian = false := by decide

-- (9): a documentary with only a Canadian director, writer and editor (other positions unoccupied): 5 points, but it
-- qualifies.
def doc : LiveAction := { director := some true, screenwriter := some true, lead1 := none, editor := some true }
example : doc.points = 5 ∧ ({ feature with kind := .liveAction doc true, genre := .documentary } : Production).canadian
    = true := by decide

-- Excluded: a sports broadcast; no Canadian showing agreement; a foreign studio owning the copyright (unless a treaty
-- co-production, which needs no points).
example : ({ feature with genre := .sports } : Production).canadian = false ∧
    ({ feature with canadianShowingAgreement := false } : Production).canadian = false := by decide
def copro : Production := { feature with treatyCoproduction := true, copyrightKept := false,
                                         kind := .liveAction { crew with director := some false } false }
example : ({ feature with copyrightKept := false } : Production).canadian = false ∧ copro.canadian = true := by decide
-- (2): a corporation controlled by a pension fund is not a prescribed taxable Canadian corporation.
example : ({ feature with corporation := { controlledByExempt := true } } : Production).canadian = false := by decide

example : (explain feature).conclusion = true := by decide

end Canteen.Tests.CanadianProduction
