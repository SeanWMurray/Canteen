import Canteen.ITA.S125.BusinessCharacter

/-!
# Tests: "specified investment business" and "active business carried on by a corporation", 125(7)

Constructed examples.
-/

namespace Canteen.Tests.BusinessCharacter

open Canteen Canteen.ITA Canteen.ITA.BusinessCharacter

-- A corporation renting out two buildings with one employee: a specified investment business.
example : ({ propertyPurpose := .fact true, fullTimeEmployees := 1 } : Business).character = .specifiedInvestment := by decide
-- (a): with six full-time employees throughout the year: an active business; with exactly five: not.
example : ({ propertyPurpose := .fact true, fullTimeEmployees := 6 } : Business).character = .active := by decide
example : ({ propertyPurpose := .fact true, fullTimeEmployees := 5 } : Business).character = .specifiedInvestment := by decide
-- (b): an associated operating company's property managers, without whom it would need seven: an active business.
example : ({ propertyPurpose := .fact true, fullTimeEmployees := 2, associatedServices := .judged "J-SIB-B" true } : Business).character = .active := by decide
-- A prescribed labour-sponsored venture capital corporation gets neither exception.
example : ({ propertyPurpose := .fact true, fullTimeEmployees := 8, laborSponsored := true } : Business).character = .specifiedInvestment := by decide
-- Leasing equipment is not a specified investment business, whatever the staff.
example : ({ propertyPurpose := .fact true, excludedKind := true } : Business).character = .active := by decide
-- A manufacturer: active; an incorporated employee: a personal services business.
example : ({ propertyPurpose := .fact false } : Business).character = .active := by decide
example : ({ propertyPurpose := .fact false, personalServices := true } : Business).character = .personalServices := by decide

-- A corporation with a $300,000 store and $40,000 of rents from a duplex: $300,000 active, $40,000 investment.
example : activeIncome [{ propertyPurpose := .fact false, income := 30000000 }, { propertyPurpose := .fact true, income := 4000000 }] = 30000000 ∧
    investmentIncome [{ propertyPurpose := .fact false, income := 30000000 }, { propertyPurpose := .fact true, income := 4000000 }] = 4000000 := by
  decide

-- The judgments are carried.
example : judgments { propertyPurpose := .judged "J-SIB-PURPOSE" true, associatedServices := .judged "J-SIB-B" true } = ["J-SIB-PURPOSE", "J-SIB-B"] := by
  decide

end Canteen.Tests.BusinessCharacter
