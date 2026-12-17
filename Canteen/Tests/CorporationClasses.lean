import Canteen.ITA.S89.CorporationClasses

/-!
# Tests: Canadian, taxable Canadian, private and public corporations, 89(1) and Regulations 4800 and 4803

Constructed examples.
-/

namespace Canteen.Tests.CorporationClasses

open Canteen Canteen.ITA Canteen.ITA.CorporationClasses

-- Canadian corporation: incorporated abroad but resident in Canada since before June 18, 1971, it is one under (b);
-- incorporated abroad and resident only since 1990, it is not.
example : ({ incorporatedInCanada := false, residentSince1971 := true } : Corporation).canadian = true ∧
    ({ incorporatedInCanada := false } : Corporation).canadian = false := by decide
-- An amalgamation under a provincial statute of two Canadian corporations gives a Canadian corporation; if one
-- predecessor was a foreign corporation, (a) fails and, without (b), so does the status.
def amalgamated : Corporation := { formedBy := some ⟨true, [true, true]⟩ }
example : amalgamated.canadian = true ∧
    ({ formedBy := some ⟨true, [true, false]⟩ } : Corporation).canadian = false := by decide
-- A Canadian corporation exempt under 149(1) is not a taxable Canadian corporation.
example : amalgamated.taxableCanadian = true ∧ ({ amalgamated with exempt := true }).taxableCanadian = false := by
  decide

-- Private corporation: controlled by a public corporation and a federal Crown corporation together, it is not private;
-- by a public corporation acting with an individual, or by a prescribed venture capital corporation, it is.
example : ({ controllingGroups := [[.publicCorporation, .prescribedFederalCrown]] } : PrivateFacts).isPrivate = false ∧
    ({ controllingGroups := [[.publicCorporation, .other]] } : PrivateFacts).isPrivate = true ∧
    ({ controllingGroups := [[.prescribedVentureCapital]] } : PrivateFacts).isPrivate = true ∧
    ({ isPublic := true } : PrivateFacts).isPrivate = false := by decide
-- Last became private: private since its 1972 year began, at the end of its 1971 year; incorporated in 1985 and private
-- since, immediately before incorporation; otherwise on the day it did.
example : lastBecamePrivate true false false 9000 = .end1971Year ∧
    lastBecamePrivate false true true 9000 = .beforeIncorporation ∧
    lastBecamePrivate false true false 9000 = .at 9000 := by decide

-- 4803(1): blocks of 100, 25 and 10 shares.
example : blockSize 24_99 = 100 ∧ blockSize 25_00 = 25 ∧ blockSize 99_99 = 25 ∧ blockSize 100_00 = 10 := by decide

-- An equity class worth $4 a share (a block is 100 shares, $500 is 125 shares): 100,000 issued, insiders hold 70,000,
-- 148 public holders hold 200 each, and five small holders hold 60, 70, 50, 80 and 40.
def publicHolders : List Holder := [{ name := "public", shares := 200, number := 148 }]
def founder (n : Nat) : Holder := { name := "founder", shares := n, insider := true }
def small (name : String) (n : Nat) : Holder := { name, shares := n }
def smallHolders : List Holder := [small "a" 60, small "b" 70, small "c" 50, small "d" 80, small "e" 40]
def common : ShareClass := { equity := true, fmvPerShare := 4_00, issued := 100000,
                             holders := founder 70000 :: publicHolders ++ smallHolders,
                             distribution := { prospectus := true, lawfullyDistributed := true },
                             groups := [["a", "b"], ["c", "d"]] }
-- Two groups (130 shares each) count as two persons: 150 in all, the greatest possible number of groups (300 / 125),
-- and the class meets 4800(1).
example : common.need = 125 ∧ common.groupsValid = true ∧ common.groupBound = 2 ∧ common.groupsGreatest = true ∧
    common.persons = 150 ∧ common.electInConditions = true := by decide
-- With one group it has 149 persons; a group of a and e (100 shares) is not a block and $500; a in two groups breaks
-- 4803(4)(a). Each way, the class falls short.
example : ({ common with groups := [["a", "b"]] }).electInConditions = false ∧
    ({ common with groups := [["a", "e"]] }).persons = 148 ∧
    ({ common with groups := [["a", "b"], ["a", "d"]] }).groupsValid = false := by decide
-- Insiders holding 81% breach 4800(1)(c); without a prospectus the class is not qualified for distribution.
def insiderHeavy : ShareClass := { common with holders := founder 81000 :: publicHolders ++ smallHolders }
example : insiderHeavy.electInConditions = false ∧
    ({ common with distribution := {} }).electInConditions = false := by decide

-- Electing in: the prescribed form, the directors' resolution and a director's declaration.
def filing : Filing := { form := true, directorsResolution := true, declaration := true }
-- Where the directors may not administer the corporation, the authorization of those who may replaces the resolution.
def byLiquidator : Filing := { form := true, directorsEntitled := false, otherAuthorization := true,
                               declaration := true }
example : electInComplies filing common = true ∧ electInComplies ({ filing with declaration := false }) common = false ∧
    byLiquidator.complete = true := by decide

-- Electing out years later: insiders hold 95,000 of the class by which it became public and 30 others hold the rest.
def closely : ShareClass := { equity := true, fmvPerShare := 4_00, issued := 100000, electionClass := true,
                              holders := [founder 95000, { name := "public", shares := 160, number := 30 }],
                              distribution := { prospectus := true, lawfullyDistributed := true } }
example : electOutComplies filing [closely] = true ∧ electOutComplies filing [closely, common] = false := by decide
-- 4800(3): after an amalgamation, the class converted from the predecessor's listed class is the one tested.
-- Here insiders hold only 85% of it, so electing out fails.
def convertedHolders : List Holder := [founder 85000, { name := "public", shares := 500, number := 30 }]
def converted : ShareClass :=
  { closely with electionClass := false, convertedOnAmalgamation := true, holders := convertedHolders }
example : converted.keyClass = true ∧ electOutConditions [converted] = false := by decide

-- A history: elects in on day 100, lists on day 500, delists on day 900 and elects out on day 1000.
def history : History := { events := [⟨100, .electPublic, true⟩, ⟨500, .listed, true⟩, ⟨900, .delisted, true⟩,
                                      ⟨1000, .electNotPublic, true⟩] }
example : history.isPublic 100 = false ∧ history.isPublic 101 = true ∧ history.isPublic 600 = true ∧
    history.isPublic 950 = true ∧ history.isPublic 1001 = false := by decide
-- A prescribed labour-sponsored venture capital corporation is public only while listed.
example : ({ history with labourSponsored := true }).isPublic 101 = false ∧
    ({ history with labourSponsored := true }).isPublic 600 = true ∧
    ({ history with labourSponsored := true }).isPublic 950 = false := by decide
-- A Minister's designation on day 2000 takes effect for days after day 2030; one made when the conditions were not met
-- has no effect; and an election in that did not comply makes nothing public.
def designated : History := { events := [⟨2000, .designatedPublic, true⟩] }
example : designated.isPublic 2030 = false ∧ designated.isPublic 2031 = true ∧
    ({ events := [⟨2000, .designatedPublic, false⟩] } : History).isPublic 2100 = false ∧
    ({ events := [⟨100, .electPublic, false⟩] } : History).isPublic 200 = false := by decide
-- Electing out while listed: public under (a) until delisted, then not.
def outWhileListed : History := { events := [⟨10, .listed, true⟩, ⟨20, .electNotPublic, true⟩, ⟨30, .delisted, true⟩] }
example : outWhileListed.isPublic 25 = true ∧ outWhileListed.isPublic 31 = false := by decide
-- The first-year election: listed on day 200 of its first year, with its filing-due date on day 545, it is public from
-- the beginning of the year; without the election it is not.
def firstYear : History := { events := [⟨200, .listed, true⟩], firstYear := some ⟨0, 200, 545, true⟩ }
example : firstYear.isPublic 50 = true ∧ ({ firstYear with firstYear := some ⟨0, 200, 545, false⟩ }).isPublic 50 = false
    := by decide
-- A non-resident corporation is never public.
example : ({ history with resident := false }).isPublic 600 = false := by decide

example : (explain history 600).conclusion = true := by decide

end Canteen.Tests.CorporationClasses
