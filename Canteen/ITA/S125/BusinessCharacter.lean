import Canteen.Core.Answer
import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# 125(7) "specified investment business" and "active business carried on by a corporation"

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-125-7-sib-active.txt`):

**125(7) "specified investment business"** a business (other than a credit union's, or one of leasing movable property)
whose principal purpose is to derive income from property (interest, dividends, rents, royalties), except where (a) the
corporation employs more than five full-time employees in it throughout the year, or (b) an associated corporation
provides it managerial, administrative, financial, maintenance or similar services in the course of an active business,
without which it could reasonably be expected to need more than five full-time employees. Neither exception applies to a
prescribed labour-sponsored venture capital corporation.

**"active business carried on by a corporation"** any business other than a specified investment business or a personal
services business, including an adventure in the nature of trade. Only active business income earns the small business
deduction (125(1)); specified investment business income is investment income (aggregate investment income, Part I
refundable tax).

Each business's facts are given; whether its principal purpose is property income, and (b)'s reasonable expectation, are
often judgment calls.
-/

namespace Canteen.ITA.BusinessCharacter

inductive Character where
  | active
  | specifiedInvestment
  | personalServices
  deriving Repr, DecidableEq, Inhabited

structure Business where
  /-- The principal purpose is to derive income from property. Often a judgment call. -/
  propertyPurpose : Answer
  /-- A credit union's business, or leasing movable property. -/
  excludedKind : Bool := false
  /-- (a): the number of full-time employees in the business throughout the year. -/
  fullTimeEmployees : Nat := 0
  /-- (b): an associated corporation's services, without which more than five would be needed. Often a judgment call. -/
  associatedServices : Answer := .fact false
  /-- A personal services business (125(7), `SmallBusinessDeduction.personalServicesBusiness`). -/
  personalServices : Bool := false
  /-- The corporation was a prescribed labour-sponsored venture capital corporation at any time in the year. -/
  laborSponsored : Bool := false
  income : Cents := 0
  deriving Repr, Inhabited

/-- 125(7) "specified investment business". -/
def Business.specifiedInvestment (b : Business) : Bool :=
  b.propertyPurpose.value && !b.excludedKind &&
    (b.laborSponsored || !(decide (5 < b.fullTimeEmployees) || b.associatedServices.value))

/-- The character of the business. -/
def Business.character (b : Business) : Character :=
  if b.specifiedInvestment then .specifiedInvestment else if b.personalServices then .personalServices else .active

/-- The active business income of a corporation's businesses (for 125(1)(a)). -/
def activeIncome (bs : List Business) : Cents := ((bs.filter (·.character == .active)).map (·.income)).sum

/-- The specified investment business income (part of aggregate investment income). -/
def investmentIncome (bs : List Business) : Cents := ((bs.filter (·.character == .specifiedInvestment)).map (·.income)).sum

def judgments (b : Business) : List String := mergeIds b.propertyPurpose.judgments b.associatedServices.judgments

def explain (b : Business) : Finding :=
  ⟨b.character == .active, [⟨match b.character with
      | .active => "An active business."
      | .specifiedInvestment => "A specified investment business: income from property, five or fewer full-time employees."
      | .personalServices => "A personal services business.", "ITA 125(7)"⟩], judgments b⟩

/-! ## Truths -/

/-- (a): six full-time employees make a property business active. -/
theorem six_employees (b : Business) (h : 5 < b.fullTimeEmployees) (hl : b.laborSponsored = false)
    (hp : b.personalServices = false) : b.character = .active := by
  simp [Business.character, Business.specifiedInvestment, h, hl, hp]

/-- A business that does not principally earn property income is never a specified investment business. -/
theorem not_property (b : Business) (h : b.propertyPurpose.value = false) : b.specifiedInvestment = false := by
  simp [Business.specifiedInvestment, h]

/-- Leasing movable property is never a specified investment business. -/
theorem equipment_leasing (b : Business) (h : b.excludedKind = true) : b.specifiedInvestment = false := by
  simp [Business.specifiedInvestment, h]

end Canteen.ITA.BusinessCharacter
