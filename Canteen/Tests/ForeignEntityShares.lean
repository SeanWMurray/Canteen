import Canteen.ITA.S93_2.ForeignEntityShares

/-!
# Tests: 93.2 and 93.3

Constructed examples.
-/

namespace Canteen.Tests.ForeignEntityShares

open Canteen Canteen.ITA Canteen.ITA.ForeignEntityShares

-- 93.2(2): a German GmbH-like entity without share capital: Canco's interest worth $750,000 and a partner's $250,000:
-- 75 and 25 of 100 deemed shares.
example : deemedShares [⟨"Canco", 750000_00⟩, ⟨"Partner", 250000_00⟩] = [("Canco", 75), ("Partner", 25)] := by decide
-- Two kinds of rights: two classes.
example : classes [("A", "voting units"), ("B", "voting units"), ("C", "preferred units")] = ["voting units", "preferred units"] := by decide
example : equityInterest true false = true ∧ equityInterest true true = false := by decide
-- 93.2(3): shares of another affiliate contributed, increasing the class's value: new shares deemed issued, unless
-- elected out.
example : newSharesIssued true true true true false = true ∧ newSharesIssued true true true true true = false := by decide

-- 93.3: an Australian unit trust, 40% of its units held by Canco's controlled foreign affiliate.
def australian : Situation := { trust := {}, heldByGroup := 400000_00, classTotal := 1000000_00 }
example : australian.applies = true := by decide
-- 8%: below 10%; a US trust: not specified.
example : ({ australian with heldByGroup := 80000_00 } : Situation).applies = false := by decide
example : ({ australian with trust := { country := "United States" } } : Situation).applies = false := by decide
example : section94_2Applies australian.applies = false := by decide
-- (3)(d): the Canadian taxpayer with the greatest equity percentage controls it.
example : controller [("Canco", 4000), ("Otherco", 6000)] = some "Otherco" := by decide
-- (3)(e): Canco's 30%-owned direct affiliate holding the beneficiary affiliate becomes a controlled foreign affiliate.
example : deemedControlled true false true = true := by decide

example : (explain australian).conclusion = true := by decide

end Canteen.Tests.ForeignEntityShares
