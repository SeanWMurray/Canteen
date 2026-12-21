import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# TFSAs: the issuer's capped liability, contracts and deposits that cease to be TFSAs, and exclusivity (146.2(6.1),
(10) to (13))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-146.2-6.1-10-13.txt`):

**146.2(6.1)** If a TFSA trust pays tax under (6) because it carries on a business, the holder is jointly liable for the
tax attributable to the business, and the issuer's liability is capped at the trust's property it controls plus
distributions made after the notice of assessment. **(10)** An annuity contract that ceases to be a TFSA is disposed of
by the holder for its fair market value and becomes a separate contract, acquired by those with an interest at that
value; **(11)** a deposit that ceases to be a TFSA is likewise disposed of and reacquired at fair market value. **(12)**
A qualifying arrangement is never an RRSP, RESP, RRIF or RDSP. **(13)** Information returns are prescribed by
regulation.

The tax, the issuer's holdings, the fair market value and the holder's cost are given.
-/

namespace Canteen.ITA.TfsaCessation

open Canteen

/-- (6.1)(b): the most the issuer can be made to pay for the business tax. -/
def issuerLiability (tax propertyControlled distributionsAfterNotice : Cents) : Cents :=
  min tax (propertyControlled + distributionsAfterNotice)

/-- (6.1)(a): the holder is liable for all of the business tax, jointly with the trust. -/
def holderLiability (tax : Cents) : Cents := tax

/-- What ceases to be a TFSA. -/
inductive Kind where
  | annuityContract | deposit
  deriving Repr, DecidableEq

/-- (10), (11): the result of ceasing: the holder's proceeds, the new cost, and whether a separate contract arises. -/
structure Cessation where
  proceeds : Cents
  newCost : Cents
  separateContract : Bool
  deriving Repr, DecidableEq

def cease (k : Kind) (fmv : Cents) : Cessation :=
  { proceeds := fmv, newCost := fmv, separateContract := k == .annuityContract }

/-- (12): the other registered plan kinds a qualifying arrangement can never be. -/
inductive Plan where
  | rrsp | resp | rrif | rdsp | tfsa
  deriving Repr, DecidableEq

def canBe (qualifyingArrangement : Bool) (p : Plan) : Bool :=
  if qualifyingArrangement then p == .tfsa else true

def explain (tax controlled distributed : Cents) : Finding :=
  ⟨decide (issuerLiability tax controlled distributed < tax),
    [⟨s!"The business tax is {formatCents tax}; the issuer controls {formatCents controlled} and "
        ++ s!"{formatCents distributed} was distributed after the assessment.", "ITA 146.2(6.1)(b)"⟩,
     ⟨s!"The issuer's liability is {formatCents (issuerLiability tax controlled distributed)}.", "ITA 146.2(6.1)(b)"⟩],
    ["the tax and the trust's property"]⟩

/-! ## Truths -/

/-- The issuer never pays more than the property it controls plus later distributions. -/
theorem issuer_capped (t p d : Cents) : issuerLiability t p d ≤ p + d := Nat.min_le_right _ _

/-- Proceeds and new cost are equal, so a second disposition at the same value gives no gain. -/
theorem proceeds_eq_cost (k : Kind) (v : Cents) : (cease k v).proceeds = (cease k v).newCost := rfl

/-- A qualifying arrangement is never an RRSP. -/
theorem not_rrsp : canBe true .rrsp = false := rfl

/-- `explain` concludes the cap binds exactly when it does. -/
theorem explain_sound (t p d : Cents) :
    (explain t p d).conclusion = decide (issuerLiability t p d < t) := rfl

end Canteen.ITA.TfsaCessation
