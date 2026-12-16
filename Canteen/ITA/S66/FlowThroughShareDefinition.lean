import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# What is a flow-through share: 66(15) "flow-through share" and Regulation 6202.1's prescribed shares and rights

*Income Tax Act* and *Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in
`statute/ITA-66-15-flow-through-share-ITR-6202.1.txt`):

**66(15) "flow-through share"** is a share (other than a prescribed share) of a principal-business corporation, or a
right (other than a prescribed right) to acquire one, issued under a written agreement under which the corporation, for
consideration not including property rolled over under 51, 85, 85.1, 86 or 87, agrees (a) to incur, within 24 months
after the month of the agreement, Canadian exploration or development expenses at least equal to the consideration, and
(b) to renounce them, up to the consideration, before March of the year after that period.

**Reg. 6202.1(1)** A new share is prescribed if, when issued, (a) (i) its dividends, where they have a preference, are
fixed, capped or floored, (ii) its entitlement on liquidation, redemption or a reduction of paid-up capital is fixed,
capped or floored, (iii) it is convertible or exchangeable other than only into shares or rights that would not be
prescribed (with nothing else received), or (iv) anyone is obliged to reduce its paid-up capital; (b) anyone is obliged
(other than by an excluded obligation) to provide assistance, a loan, payment, property or benefit that is a return of
the consideration; (c) anyone is obliged to give an undertaking (guarantee, indemnity, deposit, ...) to limit the
holder's loss or ensure its earnings; or it may reasonably be expected within 5 years that (d) the corporation or a
specified person acquires or cancels it, reduces its paid-up capital or returns the consideration (other than by a
qualifying conversion or through a wholly-owned subsidiary's amalgamation, wind-up or dividend), (e) such an undertaking
is given, or (f) its terms are changed, or a new agreement made, that would make it prescribed. **(1.1)** A new right is
prescribed on the same tests (its liquidation entitlement, conversion, return of consideration, undertakings, expected
acquisition or return within five years, changes), or (h) if it can be expected to let its holder acquire a prescribed
share within five years. **(2), (2.1)** It is also prescribed if (a) its price is set more than 60 days after the
agreement, (b) the corporation or a specified person helped finance its purchase, or (c) the holder may, under an
arrangement contemplated when the agreement was made, exchange it for a share of another corporation that would be
prescribed (other than one of a mutual fund corporation, within 90 days, prescribed only by (1)(a)(iv) or (d)(i), (ii)).

**(3)** Dividends or a liquidation entitlement set only as a multiple of another share's (or a controlling corporation's
share's) that is not itself fixed, capped or floored are not. **(4)** An agreement by the first holder to sell at fair
market value is not an undertaking. **(5)** Excluded obligations: obligations about government exploration incentive
assistance, distributing British Columbia mining credit assistance, and indemnities up to the tax payable if the
corporation fails to renounce or a renunciation is reduced. **"New share"** is a share issued after June 17, 1987, and
**"new right"** a right issued after December 20, 2002 (with grandfathering); **"specified person"** a non-arm's length
person, or a partnership or trust of which either is a member or beneficiary.

Each term, obligation and expectation is given as a fact, with whether any obligation is an excluded one.
-/

namespace Canteen.ITA.FlowThroughShareDefinition

open Canteen

/-- How an entitlement is set. -/
inductive Entitlement where
  | open
  | fixedCappedOrFloored
  /-- (3): only a multiple or fraction of another share's (or a controlling corporation's), itself open. -/
  | multipleOfOpen
  deriving Repr, DecidableEq, Inhabited

def Entitlement.caught : Entitlement → Bool
  | .fixedCappedOrFloored => true
  | _ => false

inductive Conversion where
  | none
  /-- Only into shares or rights that would not be prescribed, with nothing else received. -/
  | intoUnprescribed
  | other
  deriving Repr, DecidableEq, Inhabited

/-- The (1) and (1.1) tests, common to shares and rights. -/
structure Terms where
  /-- (1)(a)(i): for a share, its preferred dividends. -/
  dividends : Entitlement := .open
  dividendPreference : Bool := false
  liquidation : Entitlement := .open
  conversion : Conversion := .none
  /-- (1)(a)(iv): an obligation to reduce its paid-up capital (other than on a permitted conversion). -/
  pucReductionObligation : Bool := false
  /-- (1)(b), (1.1)(c): an obligation, other than an excluded one, to return the consideration. -/
  returnObligation : Bool := false
  /-- (1)(c), (1.1)(d): an undertaking to limit loss or ensure earnings (a fair market value sale agreement by the first
  holder is not one, (4)). -/
  protectiveUndertaking : Bool := false
  /-- Within five years: (d), (e): expected acquisition, cancellation, paid-up capital reduction or return of
  consideration (other than through a wholly-owned subsidiary), or such an undertaking; (f): a change that would make
  it prescribed. -/
  expectedReturn : Bool := false
  expectedUndertaking : Bool := false
  expectedChange : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (2), (2.1). -/
structure Issue where
  agreement : Date
  priceSet : Date
  financialAssistance : Bool := false
  /-- (2)(c): an exchange for another corporation's share that would be prescribed, and whether it is a mutual fund
  corporation's share prescribed only by (1)(a)(iv) or (d)(i), (ii). -/
  exchangeForPrescribed : Bool := false
  mutualFundException : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Issue.caught (i : Issue) : Bool :=
  decide (i.agreement.toDays + 60 < i.priceSet.toDays) || i.financialAssistance ||
    (i.exchangeForPrescribed && !i.mutualFundException)

def Terms.conversionCaught (t : Terms) : Bool := t.conversion == .other

/-- 6202.1(1), (2): a prescribed share. -/
def prescribedShare (t : Terms) (i : Issue) : Bool :=
  (t.dividendPreference && t.dividends.caught) || t.liquidation.caught || t.conversionCaught ||
    t.pucReductionObligation || t.returnObligation || t.protectiveUndertaking || t.expectedReturn ||
    t.expectedUndertaking || t.expectedChange || i.caught

/-- 6202.1(1.1), (2.1): a prescribed right; (h) it can be expected to let its holder acquire a prescribed share. -/
def prescribedRight (t : Terms) (i : Issue) (leadsToPrescribedShare : Bool) : Bool :=
  t.liquidation.caught || t.conversionCaught || t.returnObligation || t.protectiveUndertaking || t.expectedReturn ||
    t.expectedUndertaking || t.expectedChange || leadsToPrescribedShare || i.caught

/-! ## The definition, 66(15) -/

inductive Security where
  | share
  /-- A right to acquire a share, and whether it can be expected to let its holder acquire a prescribed share. -/
  | right (leadsToPrescribedShare : Bool)
  deriving Repr, DecidableEq, Inhabited

structure Agreement where
  security : Security
  terms : Terms := {}
  issue : Issue
  principalBusiness : Bool := true
  written : Bool := true
  /-- Consideration including property rolled over under 51, 85, 85.1, 86 or 87. -/
  rolloverConsideration : Bool := false
  consideration : Cents
  /-- (a): the expenses it agrees to incur within 24 months after the month of the agreement; (b): it agrees to renounce
  them, up to the consideration, before March of the year after. -/
  agreedExpenses : Cents
  agreesToRenounce : Bool := true
  deriving Repr, DecidableEq, Inhabited

def Agreement.prescribed (a : Agreement) : Bool :=
  match a.security with
  | .share => prescribedShare a.terms a.issue
  | .right h => prescribedRight a.terms a.issue h

def Agreement.flowThrough (a : Agreement) : Bool :=
  a.principalBusiness && a.written && !a.rolloverConsideration && decide (a.consideration ≤ a.agreedExpenses) &&
    a.agreesToRenounce && !a.prescribed

/-! ## Truths -/

theorem prescribed_not_flow_through (a : Agreement) (h : a.prescribed = true) : a.flowThrough = false := by
  simp [Agreement.flowThrough, h]

theorem multiple_not_caught : Entitlement.multipleOfOpen.caught = false := rfl

theorem financed_prescribed (t : Terms) (i : Issue) (h : i.financialAssistance = true) :
    prescribedShare t i = true := by
  simp [prescribedShare, Issue.caught, h]

def explain (a : Agreement) : Finding :=
  ⟨a.flowThrough, [⟨s!"{if a.flowThrough then "A" else "Not a"} flow-through share or right, for " ++
    s!"{formatCents a.consideration}.", "ITA 66(15) flow-through share; ITR 6202.1"⟩], []⟩

end Canteen.ITA.FlowThroughShareDefinition
