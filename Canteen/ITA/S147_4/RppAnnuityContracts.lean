import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Annuity contracts bought with RPP benefits: purchase, amendment, substitution and transfers (147.4)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-147.4.txt`):

**147.4(1)** If an individual acquires, in satisfaction of RPP benefits, an interest in an annuity contract (not an
ALDA) from a licensed annuities provider, the contract's rights are not materially different from the plan's, no
further premiums are permitted (other than the purchase premium or premiums for benefits following insolvency
proceedings), the plan is not one the Minister may revoke under 147.1(11) (or the Minister waives this), and the
interest is not acquired through a transfer to an RRSP or RRIF, then the individual receives nothing on acquiring it,
and later payments under the contract are RPP payments. **(2)** If such a contract is amended so that its rights are
materially altered, other than solely to defer commencement to the end of the year the individual turns 71 or to
enhance benefits on an insurer's demutualization, each holder receives the fair market value of the interest as a
pension payment, and the amended contract is a separate contract acquired at its fair market value. **(3)** A
substituted contract continues the original if its rights are not materially different, or differ only by a
demutualization enhancement; otherwise each holder receives the fair market value. **(4), (5)** A transfer from such a
contract on a marriage or common-law partnership breakdown, or under pension law permitting commutation, is treated for
147.3 as a transfer from the RPP.

Whether rights are materially different, the purpose of an amendment and values are given.
-/

namespace Canteen.ITA.RppAnnuityContracts

open Canteen

structure Purchase where
  fromLicensedProvider : Bool
  isAlda : Bool
  notMateriallyDifferent : Bool
  noFurtherPremiums : Bool
  /-- The plan is not revocable under 147.1(11), or the Minister waived the condition. -/
  planInGoodStanding : Bool
  viaRrspOrRrif : Bool
  deriving Repr, DecidableEq

def conditions (p : Purchase) : List (Bool × String) :=
  [(p.fromLicensedProvider && !p.isAlda, "ITA 147.4(1)(a)"), (p.notMateriallyDifferent, "ITA 147.4(1)(b)"),
   (p.noFurtherPremiums, "ITA 147.4(1)(c)"), (p.planInGoodStanding, "ITA 147.4(1)(d)"),
   (!p.viaRrspOrRrif, "ITA 147.4(1)(e)")]

def applies (p : Purchase) : Bool := (conditions p).all Prod.fst

/-- (1)(f): the amount received from the plan on acquiring the interest (its value, unless (1) applies). -/
def receivedOnPurchase (p : Purchase) (value : Cents) : Cents := if applies p then 0 else value

/-- (2): why a contract was amended. -/
inductive Amendment where
  | deferToSeventyOne | demutualization | other
  deriving Repr, DecidableEq

/-- The result of an amendment or substitution: the pension payment received and the new cost, if any. -/
structure Outcome where
  received : Cents
  newCost : Option Cents
  deriving Repr, DecidableEq

def amend (a : Amendment) (materiallyAltered : Bool) (fmvBefore fmvAfter : Cents) : Outcome :=
  if a == .other && materiallyAltered then { received := fmvBefore, newCost := some fmvAfter }
  else { received := 0, newCost := none }

/-- (3): a substitution continues the contract unless its rights differ materially for a reason other than a
demutualization enhancement. -/
def substitute (materiallyDifferent onlyDemutualization : Bool) (fmvBefore : Cents) : Outcome :=
  if materiallyDifferent && !onlyDemutualization then { received := fmvBefore, newCost := none }
  else { received := 0, newCost := none }

/-- (4), (5): a transfer from the contract is treated as from the RPP. -/
inductive Reason where
  | breakdown | pensionLawCommutation | other
  deriving Repr, DecidableEq

def treatedAsFromPlan (p : Purchase) (r : Reason) : Bool := applies p && r != .other

def explain (p : Purchase) : Finding :=
  ⟨applies p,
    (conditions p).map (fun c => ⟨if c.1 then "The purchase meets this condition." else "The purchase fails it.", c.2⟩),
    ["the contract and the plan"]⟩

/-! ## Truths -/

/-- A deferral to 71 never triggers income. -/
theorem defer_free (m : Bool) (b a : Cents) : (amend .deferToSeventyOne m b a).received = 0 := by
  simp [amend]

/-- A contract bought through an RRSP or RRIF transfer is outside (1). -/
theorem via_rrsp (p : Purchase) (h : p.viaRrspOrRrif = true) : applies p = false := by
  simp [applies, conditions, h]

/-- A substitution with the same rights is a continuation. -/
theorem same_rights (d : Bool) (v : Cents) : (substitute false d v).received = 0 := by
  simp [substitute]

/-- `explain` concludes applies exactly when (1) applies. -/
theorem explain_sound (p : Purchase) : (explain p).conclusion = applies p := rfl

end Canteen.ITA.RppAnnuityContracts
