import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Eligible funeral arrangements (148.1)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-148.1.txt`):

**148.1(1)** An *eligible funeral arrangement* is one established and maintained by a licensed funeral or cemetery
provider solely to fund funeral or cemetery services in Canada for one or more individuals, with custodians resident in
Canada when it was established, where every contribution funds services to be provided by that provider and each
individual's contributions do not exceed $15,000 for funeral services only, $20,000 for cemetery services only, or
$35,000 otherwise (an immediate purchase of a burial right or a place in a mausoleum is a separate arrangement). **(2)**
Income accruing in the arrangement, the provision of services under it, and disposing of an interest in it are not
income (but a disposition of a right to payment for services keeps its usual consequences). **(3)** A distribution other
than for services is income from property, up to A + B − C: A the individual's balance before it, B the earlier payments
for services, and C the contributions less the untaxed part of earlier deemed distributions. **(4)** A transfer to
another individual's balance or another arrangement is a distribution to the transferor (or, if the transferor has
died, to the recipient) and a new contribution for the recipient, **(5)** unless the whole balance of the same
individual is moved and the old arrangement ends.

Amounts are given; cemetery care trust amounts are taken as already excluded.
-/

namespace Canteen.ITA.FuneralArrangements

open Canteen

inductive Coverage where
  | funeralOnly | cemeteryOnly | both
  deriving Repr, DecidableEq

/-- (1)(b): the contribution limit per individual. -/
def limit : Coverage → Cents
  | .funeralOnly => 1500000
  | .cemeteryOnly => 2000000
  | .both => 3500000

structure Arrangement where
  byQualifyingPerson : Bool
  residentCustodians : Bool
  /-- Every contribution funds services the provider will give. -/
  allForServices : Bool
  coverage : Coverage
  contributions : Cents
  deriving Repr, DecidableEq

def conditions (a : Arrangement) : List (Bool × String) :=
  [(a.byQualifyingPerson && a.residentCustodians, "ITA 148.1(1) eligible funeral arrangement"),
   (a.allForServices, "ITA 148.1(1) eligible funeral arrangement (a)"),
   (decide (a.contributions ≤ limit a.coverage), "ITA 148.1(1) eligible funeral arrangement (b)")]

def eligible (a : Arrangement) : Bool := (conditions a).all Prod.fst

/-- (3): a refund. -/
structure Refund where
  distribution : Cents
  /-- A: the individual's balance just before. -/
  balance : Cents
  /-- B: earlier payments for services. -/
  paidForServices : Cents
  /-- D: relevant contributions. -/
  contributions : Cents
  /-- E: earlier deemed distributions less the part taxed. -/
  untaxedDeemed : Cents := 0
  deriving Repr, DecidableEq

def Refund.c (r : Refund) : Cents := r.contributions - r.untaxedDeemed

/-- The income from property on the distribution. -/
def Refund.income (r : Refund) : Cents := min r.distribution (r.balance + r.paidForServices - r.c)

/-- (4), (5): whether a transfer is a deemed distribution and new contribution. -/
def deemedDistribution (sameIndividual wholeBalance terminated : Bool) : Bool :=
  !(sameIndividual && wholeBalance && terminated)

/-- (4)(a): who is deemed to receive the distribution. -/
def deemedRecipientIsTransferor (transferorAlive : Bool) : Bool := transferorAlive

def explain (a : Arrangement) : Finding :=
  ⟨eligible a,
    [⟨if a.byQualifyingPerson && a.residentCustodians then "A licensed provider maintains it, with resident custodians."
        else "It is not maintained by a licensed provider with resident custodians.",
        "ITA 148.1(1) eligible funeral arrangement"⟩,
     ⟨s!"Contributions of {formatCents a.contributions} against a limit of {formatCents (limit a.coverage)}.",
        "ITA 148.1(1) eligible funeral arrangement (b)"⟩],
    ["the arrangement and the contributions"]⟩

/-! ## Truths -/

/-- The income never exceeds the distribution. -/
theorem income_le (r : Refund) : r.income ≤ r.distribution := Nat.min_le_left _ _

/-- With nothing earned (balance plus services paid no more than contributions), a refund is not income. -/
theorem return_of_capital (r : Refund) (h : r.balance + r.paidForServices ≤ r.c) : r.income = 0 := by
  have key : ∀ d a c : Nat, a ≤ c → min d (a - c) = 0 := by intro d a c h; omega
  exact key _ _ _ h

/-- Moving a whole balance and closing the old arrangement is not a distribution. -/
theorem rollover : deemedDistribution true true true = false := rfl

/-- `explain` concludes eligible exactly when the arrangement is. -/
theorem explain_sound (a : Arrangement) : (explain a).conclusion = eligible a := rfl

end Canteen.ITA.FuneralArrangements
