import Canteen.ITA.S248.SubstitutionAndSeries

/-!
# Tests: 248(5), (10), (12), (25)

Constructed examples.
-/

namespace Canteen.Tests.SubstitutionAndSeries

open Canteen Canteen.ITA Canteen.ITA.SubstitutionAndSeries

-- 248(5): common shares (1) exchanged under 85 for preferred shares (2), redeemed for a note (3) that is repaid with
-- cash invested in a bond (4); a stock dividend share (5) on the preferred shares. All substituted for the common.
def chain : List Substitution :=
  [⟨3, 4, false⟩, ⟨1, 2, false⟩, ⟨2, 3, false⟩, ⟨2, 5, true⟩]
example : substituted false chain 1 4 = true ∧ substituted false chain 1 5 = true := by decide
example : substituted false chain 2 4 = true ∧ substituted false chain 4 1 = false := by decide
-- Unrelated property and 98(1)(a): not.
example : substituted false chain 1 9 = false ∧ substituted true chain 1 4 = false := by decide

-- 248(10): a butterfly with a pre-ordained reorganization (1, 2), a later sale related and contemplated (3), and an
-- unrelated dividend (4).
def events : List Event :=
  [{ id := 1, inSeries := true }, { id := 2, inSeries := true },
    { id := 3, related := true, inContemplation := true }, { id := 4, related := true }]
example : series events = [1, 2, 3] := by decide

-- 248(12): two 5% bonds maturing on the same day of the same issuer, $1,000 and $50,000: identical; a convertible
-- one: not.
def bondA : Obligation := { debtor := 7, couponBp := 500, maturityDay := 20000, principal := 1000_00 }
def bondB : Obligation := { debtor := 7, couponBp := 500, maturityDay := 20000, principal := 50000_00 }
example : identical bondA bondB = true := by decide
example : identical bondA { bondB with rights := [1] } = false := by decide
example : identical bondA { bondB with debtor := 8 } = false := by decide

-- 248(25): a discretionary beneficiary: interested; a person who might be added by the trustee's discretion and whose
-- father settled the trust: deemed interested; without the father's property: not.
example : ({ hasRight := true } : Interest).interested = true := by decide
example : ({ mightBecome := true, propertyFrom := [.nonArmsLength] } : Interest).interested = true := by decide
example : ({ mightBecome := true, propertyFrom := [.unrelated] } : Interest).interested = false := by decide
-- A guarantee of the trust's loan by the person's CFA.
example : ({ mightBecome := true, assistanceFrom := [.cfa] } : Interest).deemed = true := by decide
-- (c): a member of an interested partnership.
example : ({ memberOfInterestedPartnership := true } : Interest).interested = true := by decide

example : (explain { hasRight := true }).conclusion = true := by decide

end Canteen.Tests.SubstitutionAndSeries
