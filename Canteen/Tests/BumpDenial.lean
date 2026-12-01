import Canteen.ITA.S88.BumpDenial

/-!
# Tests: ineligible property and the bump denial (88(1)(c)(iii) to (vi), (c.2) to (c.9))

Acquireco buys all the common shares of Target from Vendor, an individual dealing with it at arm's length, then winds
Target up under 88(1) and wants to bump Target's land. Constructed examples.
-/

namespace Canteen.Tests.BumpDenial

open Canteen Canteen.ITA Canteen.ITA.BumpDenial

def common : ShareClass := { name := "common", nonVoting := false }
def vendor : Person := { name := "Vendor", holdingsBefore := [⟨common, 100, 100⟩] }
def land : Property := { base := { description := "land", costAmount := 10000000, valueAtControl := 50000000 } }
def plain : Facts := { controlInSeries := true }

-- No one from before takes anything back: the land is eligible.
example : eligible plain land = true := by decide
-- The building is depreciable: never.
example : eligible plain { land with depreciable := true } = false := by decide
-- (v): land Target bought from Acquireco's sister in the series: ineligible.
example : eligible plain { land with fromNonArmsLength := true } = false := by decide
-- (vi): Vendor buys the land back from Acquireco as part of the series: denied.
def buyBack : Facts := { plain with acquisitions := [{ acquirer := .person vendor, direct := true }] }
example : denied buyBack = true ∧ eligible buyBack land = false := by decide
-- Not in the series in which control was acquired (say, years later, unplanned): no denial.
example : denied { buyBack with controlInSeries := false } = false := by decide
-- (c.3), (c.4): Vendor took preferred shares of Acquireco for the Target shares; they get 40% of their value from the
-- land, but they are specified property: no denial.
def prefs : Facts := { plain with acquisitions := [{ acquirer := .person vendor, attributableBp := 4000, specifiedProperty := some (.parentShareForSubShare true) }] }
example : denied prefs = false := by decide
-- Shares of an Acquireco affiliate bought for cash later, 30% of their value from the land: substituted property, denied.
example : denied { plain with acquisitions := [{ acquirer := .person vendor, attributableBp := 3000 }] } = true := by decide
-- Only 8%: not substituted.
example : denied { plain with acquisitions := [{ acquirer := .person vendor, attributableBp := 800 }] } = false := by decide
-- (c.3)(ii): a right whose value is determined by the land's sale proceeds: substituted.
example : denied { plain with acquisitions := [{ acquirer := .person vendor, primarilyByReference := true }] } = true := by decide
-- Money: never.
example : denied { plain with acquisitions := [{ acquirer := .person vendor, money := true, primarilyByReference := true }] } = false := by decide

-- (vi)(B)(I): a 5% shareholder is not a specified shareholder; (II) two 6% holders together are.
def small (n : String) (k : Nat) : Person := { name := n, holdingsBefore := [⟨common, k, 100⟩] }
example : denied { plain with acquisitions := [{ acquirer := .person (small "A" 5), direct := true }] } = false := by decide
example : denied { plain with acquisitions := [{ acquirer := .group [small "A" 6, small "B" 6], direct := true }] } = true := by decide
-- (c.8): 50% of a class of non-voting preferred shares with paid-up capital and redemption capped at their issue price:
-- a specified class, so not a specified shareholder.
def frozen : ShareClass := { name := "preferred", pucAtLeastConsideration := true, nonVoting := true, redemptionCapped := true }
example : denied { plain with acquisitions := [{ acquirer := .person { name := "Freezor", holdingsBefore := [⟨frozen, 50, 100⟩] }, direct := true }] } = false := by
  decide
-- (c.2)(i): Acquireco's own sister corporation (related to it) takes the land: a specified person, no denial.
def sister : Person := { name := "Sisterco", relatedToParent := true, holdingsBefore := [⟨common, 100, 100⟩] }
example : denied { plain with acquisitions := [{ acquirer := .person sister, direct := true }] } = false := by decide
-- (c.2)(i.1): made related mainly to avoid the denial (judged): not a specified person.
example : denied { plain with acquisitions := [{ acquirer := .person { sister with engineered := .judged "J-88-c.2" true }, direct := true }] } = true := by
  decide
-- (vi)(B)(III): a corporation Vendor controls after the acquisition of control buys the land.
example : denied { plain with acquisitions := [{ acquirer := .corporation false true, direct := true }] } = true := by decide

-- The decided eligibility feeds the bump.
example : (toWindingUp plain land).eligible = true ∧ (toWindingUp buyBack land).eligible = false := by decide
-- (c.5): 90% of votes and value.
example : specifiedSubsidiary 9000 9500 = true ∧ specifiedSubsidiary 8900 10000 = false := by decide

end Canteen.Tests.BumpDenial
