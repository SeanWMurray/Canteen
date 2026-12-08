import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Back-to-back arrangements under Part XIII: who is a relevant or ultimate funder or licensor, redeemable shares as
# debt, and shares and debts of a licensor linked to a royalty: 212(3.8), (3.81), (3.92) to (3.94)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-212-3.8-3.81-3.92-3.94.txt`):

**212(3.8)** A *relevant funder* is the immediate funder, a creditor or grantor under another relevant funding
arrangement, or a person not at arm's length with one of those and at arm's length with the taxpayer; an *ultimate
funder* is a relevant funder (other than the immediate funder) that is not itself a debtor or right-holder under the
arrangements, or is one but has a positive C in 212(3.2). A *specified share* is one the holder can have redeemed,
that must or may be redeemed at a set time, or that converts into such a share. **(3.81)** Specified shares of a
relevant funder are a debt it owes the holder, outstanding at their fair market value.

**212(3.92), (3.93)** Shares of, or a debt owed by, a relevant licensor are a relevant royalty arrangement (a specified
royalty arrangement meeting 212(3.9)(b)), the shareholder or creditor a relevant licensor, if (i) the dividend or
interest is computed by reference to the royalty or the licensed property's value, revenue, profits or cash flow, or
the royalty arrangement exists because of the shares or debt, and (ii) the holder is not at arm's length with the
taxpayer, or is but one of the main purposes was to reduce Part XIII tax or avoid 212(3.91). **(3.94)** An *ultimate
licensor* is a relevant licensor (other than the immediate licensor) that is not a lessee, licensee, assignee or
purchaser under a relevant royalty arrangement; a *rent, royalty or similar payment* is one under 212(1)(d)(i) to (v),
not (vi) to (xii).

Relationships, terms, purposes and the 212(3.2) C amount are given.
-/

namespace Canteen.ITA.BackToBackLinks

open Canteen

/-! ## Funders, 212(3.8), (3.81) -/

inductive FunderRole where
  | immediate
  /-- A creditor or grantor under another relevant funding arrangement. -/
  | creditor
  /-- Not at arm's length with an immediate funder or creditor; relevant only if at arm's length with the taxpayer. -/
  | related (armsLengthWithTaxpayer : Bool)
  | none
  deriving Repr, DecidableEq, Inhabited

def FunderRole.relevant : FunderRole → Bool
  | .immediate | .creditor => true
  | .related a => a
  | .none => false

structure Funder where
  role : FunderRole
  /-- A debtor, or holder of a specified right, under a relevant funding arrangement. -/
  alsoDebtor : Bool := false
  /-- The C it would have in 212(3.2). -/
  c : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Funder.ultimate (f : Funder) : Bool :=
  f.role.relevant && f.role != .immediate && (!f.alsoDebtor || decide (0 < f.c))

/-- A specified share: retractable, redeemable at a set time, or convertible into one. -/
def specifiedShare (retractable redeemableAtSetTime convertibleIntoOne : Bool) : Bool :=
  retractable || redeemableAtSetTime || convertibleIntoOne

/-- (3.81): the debt the shares represent. -/
def shareDebt (specified : Bool) (value : Cents) : Cents := if specified then value else 0

/-! ## Licensors, 212(3.92) to (3.94) -/

structure LinkedInstrument where
  /-- (i)(A): the dividend or interest depends on the royalty or the licensed property's value, revenue, profits or
  cash flow; (i)(B): the royalty arrangement exists because of the instrument. -/
  computedByRoyalty : Bool := false
  arrangementBecauseOf : Bool := false
  holderArmsLength : Bool := false
  avoidancePurpose : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (3.92), (3.93): the instrument is a relevant royalty arrangement, its holder a relevant licensor. -/
def LinkedInstrument.isRoyaltyArrangement (i : LinkedInstrument) : Bool :=
  (i.computedByRoyalty || i.arrangementBecauseOf) && (!i.holderArmsLength || i.avoidancePurpose)

/-- (3.94): an ultimate licensor. -/
def ultimateLicensor (relevant immediate alsoLicensee : Bool) : Bool := relevant && !immediate && !alsoLicensee

/-- (3.94): a rent, royalty or similar payment: 212(1)(d)(i) to (v), not (vi) to (xii). -/
def royaltyPayment (subparagraph : Nat) : Bool := 1 ≤ subparagraph && subparagraph ≤ 5

theorem immediate_not_ultimate (d : Bool) (c : Cents) : ({ role := .immediate, alsoDebtor := d, c := c } : Funder).ultimate = false := by
  cases d <;> rfl

theorem arms_length_needs_purpose (i : LinkedInstrument) (h : i.holderArmsLength = true) (p : i.avoidancePurpose = false) :
    i.isRoyaltyArrangement = false := by
  simp [LinkedInstrument.isRoyaltyArrangement, h, p]

theorem plain_share (v : Cents) : shareDebt false v = 0 := rfl

def explain (f : Funder) : Finding :=
  ⟨f.ultimate, [⟨if f.ultimate then "An ultimate funder." else "Not an ultimate funder.", "ITA 212(3.8)"⟩], []⟩

end Canteen.ITA.BackToBackLinks
