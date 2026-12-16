import Canteen.ITA.S95.SpecifiedPersons

/-!
# Tests: specified persons or partnerships, specified purchasers, antecedent, specified predecessor and designated
# acquired corporations, and exempt trusts, 95(1), (2.6)

Constructed examples.
-/

namespace Canteen.Tests.SpecifiedPersons

open Canteen Canteen.ITA Canteen.ITA.SpecifiedPersons

set_option maxRecDepth 8000

-- Canco (0) and its Canadian sister (1); Canco's foreign affiliate (2) and the sister's (3); a partnership (4) of
-- which the sister is a member, and the partnership's foreign affiliate (5); an unrelated Canadian company (6); a
-- foreign affiliate (7) recorded only as one of entity 2's; Oldco (8), bought at arm's length by Canco and wound up
-- into it; and Predco (9), which amalgamated into the sister.
def canco : World :=
  { entities := [{ id := 0, kind := .corporation }, { id := 1, kind := .corporation, formed := ⟨2015, 3, 1⟩ },
                 { id := 2, kind := .corporation, resident := false },
                 { id := 3, kind := .corporation, resident := false },
                 { id := 4, kind := .partnership }, { id := 5, kind := .corporation, resident := false },
                 { id := 6, kind := .corporation }, { id := 7, kind := .corporation, resident := false },
                 { id := 8, kind := .corporation }, { id := 9, kind := .corporation, formed := ⟨2005, 7, 1⟩ }]
    nonArmsLength := [(0, 1)]
    affiliateOf := [(2, 0), (3, 1), (5, 4), (7, 2)]
    memberOf := [(1, 4)]
    links := [⟨8, 0, .windingUp⟩, ⟨9, 1, .amalgamation⟩]
    acquisitions := [⟨0, 8, true⟩] }

-- The taxpayer, (a) the sister, (b) Predco, (c) the three affiliates of the taxpayer, the sister and the partnership,
-- and (d) the partnership. Not the unrelated company, an affiliate of an affiliate (c) does not reach, or Oldco, a
-- designated acquired corporation.
example : [0, 1, 2, 3, 4, 5, 9].all (canco.isSpecifiedPerson 0) = true := by decide
example : [6, 7, 8].all (fun x => !canco.isSpecifiedPerson 0 x) = true := by decide
example : canco.antecedents 0 = [8] ∧ canco.designatedAcquired 0 = [8] := by decide
-- Had Canco and Oldco been related before the acquisition, Oldco would be a specified predecessor.
example : ({ canco with acquisitions := [⟨0, 8, false⟩] } : World).isSpecifiedPerson 0 8 = true := by decide
-- 95(2.6): the sister and Predco are deemed to have been related to Canco since Predco was formed.
example : canco.deemedSince 1 = some ⟨2005, 7, 1⟩ := by decide

-- Specified purchasers in respect of Canco: add a non-resident individual (10) related to the sister, and a trust (11)
-- of which the sister is a beneficiary. The individual is (f), the trust (d); entity 7 is still out, an affiliate of a
-- (c) entity only.
def wide : World :=
  { canco with entities := canco.entities ++ [{ id := 10, kind := .individual, resident := false },
                                              { id := 11, kind := .trust }]
               nonArmsLength := [(0, 1), (10, 1)], beneficiaryOf := [(1, 11)] }
example : [0, 1, 2, 3, 4, 5, 10, 11].all (fun x => (wide.specifiedPurchasers 0).contains x) = true := by decide
example : [6, 7].all (fun x => !(wide.specifiedPurchasers 0).contains x) = true := by decide
-- If the trust is an exempt trust, it is not a (d) purchaser.
def exemptWide : World :=
  { wide with entities := canco.entities ++ [{ id := 10, kind := .individual, resident := false },
                                             { id := 11, kind := .trust, exemptTrust := true }] }
example : (exemptWide.specifiedPurchasers 0).contains 11 = false := by decide

-- An exempt trust: 149 unrelated unitholders with $400,000, the sister with $50,000 and the unrelated company with
-- $10,000. The sister's $50,000 is more than 10% of $460,000: not exempt. With $40,000 (of $450,000), exempt.
def fund : Trust := { eligible := true, allSpecifiedFixed := true, interests := [(1, 50000_00), (6, 10000_00)],
                      othersOver500 := 149, othersValue := 400000_00 }
example : exemptTrust wide 0 fund = false := by decide
example : exemptTrust wide 0 { fund with interests := [(1, 40000_00), (6, 10000_00)] } = true := by decide

example : (explain canco 0 9).conclusion = true := by decide

end Canteen.Tests.SpecifiedPersons
