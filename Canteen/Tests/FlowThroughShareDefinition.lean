import Canteen.ITA.S66.FlowThroughShareDefinition

/-!
# Tests: what is a flow-through share, 66(15) and Regulation 6202.1

Constructed examples.
-/

namespace Canteen.Tests.FlowThroughShareDefinition

open Canteen Canteen.ITA Canteen.ITA.FlowThroughShareDefinition

-- A junior miner agrees on March 1, 2026 to issue common shares for $1,000,000, priced the same week, and to incur and
-- renounce $1,000,000 of exploration expenses: flow-through shares.
def issue : Issue := { agreement := ⟨2026, 3, 1⟩, priceSet := ⟨2026, 3, 5⟩ }
def common : Agreement := { security := .share, issue, consideration := 1000000_00, agreedExpenses := 1000000_00 }
example : common.flowThrough = true := by decide
-- Priced in June, more than 60 days later; or the miner lends investors the money: prescribed.
example : ({ common with issue := { issue with priceSet := ⟨2026, 6, 1⟩ } } : Agreement).flowThrough = false := by
  decide
example : ({ common with issue := { issue with financialAssistance := true } } : Agreement).flowThrough = false := by
  decide
-- A promoter's guarantee that investors can sell at the issue price, or a redemption expected in three years:
-- prescribed. An indemnity for the tax if the renunciation fails is excluded, and an agreed resale at fair market value
-- to a liquidity provider is not an undertaking.
example : ({ common with terms := { protectiveUndertaking := true } } : Agreement).flowThrough = false ∧
    ({ common with terms := { expectedReturn := true } } : Agreement).flowThrough = false := by decide
-- Preferred shares with a fixed 5% dividend: prescribed; a share whose dividends are twice the common's: not.
def preferred : Agreement := { common with terms := { dividends := .fixedCappedOrFloored, dividendPreference := true } }
def tracking : Agreement := { common with terms := { dividends := .multipleOfOpen, dividendPreference := true } }
example : preferred.prescribed = true ∧ tracking.prescribed = false := by decide
-- Convertible into common shares only: not prescribed; into debentures: prescribed.
example : prescribedShare { conversion := .intoUnprescribed } issue = false ∧
    prescribedShare { conversion := .other } issue = true := by decide

-- A warrant for flow-through common shares: a flow-through right; one exercisable for redeemable preferred shares: not.
def warrant : Agreement := { common with security := .right false }
example : warrant.flowThrough = true ∧ ({ warrant with security := .right true } : Agreement).flowThrough = false := by
  decide
-- Agreeing to spend only $800,000, paid for with shares rolled over under 85, or by a corporation that is not a
-- principal-business corporation: not flow-through shares.
example : ({ common with agreedExpenses := 800000_00 } : Agreement).flowThrough = false ∧
    ({ common with rolloverConsideration := true } : Agreement).flowThrough = false ∧
    ({ common with principalBusiness := false } : Agreement).flowThrough = false := by decide

example : (explain common).conclusion = true := by decide

end Canteen.Tests.FlowThroughShareDefinition
