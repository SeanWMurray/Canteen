import Canteen.ITA.S212.BackToBackLinks

/-!
# Tests: 212(3.8), (3.81), (3.92) to (3.94)

Constructed examples.
-/

namespace Canteen.Tests.BackToBackLinks

open Canteen Canteen.ITA Canteen.ITA.BackToBackLinks

-- 212(3.8): a Canadian subsidiary borrows from a Barbados bank that has a deposit from the subsidiary's Bermuda parent.
-- The parent (a creditor under the deposit, owing nothing back) is an ultimate funder; the bank is not.
example : ({ role := .creditor } : Funder).ultimate = true := by decide
example : ({ role := .immediate } : Funder).ultimate = false := by decide
-- A sister company that both lends and borrows under the arrangements, with C of $3,000,000: ultimate; with C nil: not.
example : ({ role := .creditor, alsoDebtor := true, c := 3000000_00 } : Funder).ultimate = true := by decide
example : ({ role := .creditor, alsoDebtor := true } : Funder).ultimate = false := by decide
-- A party related to the bank but not at arm's length with the taxpayer: not relevant.
example : ({ role := .related false } : Funder).ultimate = false := by decide

-- (3.81): $5,000,000 of retractable preferred shares of the bank held by the parent: a $5,000,000 debt.
example : shareDebt (specifiedShare true false false) 5000000_00 = 5000000_00 := by decide
example : shareDebt (specifiedShare false false false) 5000000_00 = 0 := by decide

-- (3.92), (3.93): a licensor's preferred shares whose dividends track the sublicence royalties, held by a related
-- company: a relevant royalty arrangement. Held at arm's length with no tax purpose: not.
example : ({ computedByRoyalty := true } : LinkedInstrument).isRoyaltyArrangement = true := by decide
example : ({ computedByRoyalty := true, holderArmsLength := true } : LinkedInstrument).isRoyaltyArrangement = false := by decide
example : ({ computedByRoyalty := true, holderArmsLength := true, avoidancePurpose := true } : LinkedInstrument).isRoyaltyArrangement = true := by decide

-- (3.94): the shareholder is an ultimate licensor; a licensor that is also a licensee is not.
example : ultimateLicensor true false false = true ∧ ultimateLicensor true false true = false := by decide
-- A 212(1)(d)(iii) payment counts; one excluded by (vi) does not.
example : royaltyPayment 3 = true ∧ royaltyPayment 6 = false := by decide

example : (explain { role := .creditor }).conclusion = true := by decide

end Canteen.Tests.BackToBackLinks
