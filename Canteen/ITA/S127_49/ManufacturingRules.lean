import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 127.49, the rest: critical mineral certification and output valuation, filing, capital cost, partnerships,
related transfers and partnership recapture

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127.49-2.1-19.txt`):

**127.49(2.1)** The CTM credit on property used in critical mineral extraction (qualifying mineral activity (a) or
(b)) is nil unless an independent engineer or geoscientist certifies it is used at a particular mine or well site under
a plan that primarily targets qualifying materials, by the value of all commercial outputs expected. **(2.2)** For each
property, the taxpayer elects to value outputs by the specified fair market value method or the safe harbour price
method. **(3)** The form is due by the later of December 31, 2026 and a year after the filing-due date (and counts from
filing). **(4)** Property is acquired when available for use. **(5)** Capital cost excludes amounts already credited
under this or another clean economy credit, property part of which got the CCUS or clean hydrogen credit, and section 21
interest; ignores 13(7.1) and (7.4); and is reduced by assistance received or expected. **(6)** The credit is deducted
for 12(1)(t), 13(7.1), UCC, 53(2), the other clean credits and 129. **(7)** Assistance repaid or no longer expected is
the cost of a new property then. **(8)** A member adds its share of a partnership's credit.

**(13), (14)** No recapture on a disposition to a related qualifying taxpayer for which it would be CTM property but for
having been used, and that uses it for a CTM use (127(34) applies). **(15)** Recapture is reported. **(16), (17)** If a
partnership's CTM property (acquired in the period or the 10 preceding calendar years) is converted, exported or
disposed of, each member adds its share of the lesser of the credit amount included for it and the credit percentage of
the proceeds (arm's length) or fair market value. **(18) to (18.3)** The partnership reports; a member may elect to take
all of it; the rest is joint and several, limited for a former member to its credits.

Output quantities and prices, costs, dates (as day numbers) and the facts are given.
-/

namespace Canteen.ITA.ManufacturingRules

/-! ## Critical mineral certification, (2.1), (2.2) -/

inductive Method where | specifiedFmv | safeHarbour
  deriving Repr, DecidableEq

structure Output where
  quantity : Nat
  /-- Price per unit under the specified fair market value method. -/
  fmvPrice : Cents
  /-- Price per unit under the safe harbour price method. -/
  safeHarbourPrice : Cents
  /-- A qualifying material (a critical mineral). -/
  qualifying : Bool
  deriving Repr, DecidableEq

def Output.value (o : Output) (m : Method) : Cents :=
  o.quantity * (match m with | .specifiedFmv => o.fmvPrice | .safeHarbour => o.safeHarbourPrice)

def qualifyingValue (os : List Output) (m : Method) : Cents := ((os.filter (·.qualifying)).map (·.value m)).sum
def totalValue (os : List Output) (m : Method) : Cents := (os.map (·.value m)).sum

/-- (2.1)(b): the plan primarily targets qualifying materials (more than half the value). -/
def primarilyTargets (os : List Output) (m : Method) : Bool := decide (totalValue os m < 2 * qualifyingValue os m)

/-- (2.1): the credit on mining property, nil without the certification. -/
def miningCredit (credit : Cents) (certified siteSpecific : Bool) (os : List Output) (m : Method) : Cents :=
  if certified && siteSpecific && primarilyTargets os m then credit else 0

/-! ## Filing, acquisition and cost, (3) to (5), (7) -/

def formTimely (filed filingDue dec2026 : Nat) : Bool := decide (filed ≤ max dec2026 (filingDue + 365))

def acquiredAt (acquired available : Nat) : Nat := max acquired available

/-- (5): the capital cost counted. -/
def capitalCost (cost excluded assistance : Cents) (otherCredit : Bool) : Cents :=
  if otherCredit then 0 else cost - excluded - assistance

private theorem sub2_le (a b c : Nat) : a - b - c ≤ a := by omega

theorem cost_le (c e a : Cents) (o : Bool) : capitalCost c e a o ≤ c := by
  unfold capitalCost; split
  · exact Nat.zero_le _
  · exact sub2_le _ _ _

def laterCost (amount : Cents) (originalGone : Bool) : Cents := if originalGone then 0 else amount

/-! ## Partnerships and transfers, (8), (13), (16) to (18.3) -/

def memberShare (amount share total : Cents) : Cents :=
  if total = 0 then 0 else amount * min share total / total

/-- (13): the related-transfer exception. -/
def recaptureApplies (relatedQualifying ctmUseByPurchaser : Bool) : Bool := !(relatedQualifying && ctmUseByPurchaser)

/-- (17): the partnership amount, before members' shares. -/
def partnershipAmount (included : Cents) (pct : Nat) (armsLength : Bool) (proceeds fmv : Cents) (within10 : Bool) :
    Cents :=
  if !within10 then 0 else min included (pct * (if armsLength then proceeds else fmv) / 100)

theorem partnership_le (i : Cents) (p : Nat) (a : Bool) (x f : Cents) (w : Bool) :
    partnershipAmount i p a x f w ≤ i := by
  unfold partnershipAmount; split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

def formerMemberLimit (unpaid creditsReceived : Cents) : Cents := min unpaid creditsReceived

def explain (os : List Output) (m : Method) : Finding :=
  ⟨primarilyTargets os m,
    [⟨s!"Qualifying outputs {formatCents (qualifyingValue os m)} of {formatCents (totalValue os m)}.", "ITA 127.49(2.1), (2.2)"⟩], []⟩

end Canteen.ITA.ManufacturingRules
