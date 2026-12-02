import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 85.1: share-for-share exchanges

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-85.1-1-4.txt`):

**85.1(1)** Where a Canadian corporation (the purchaser) issues shares of a class to a vendor in exchange for the vendor's
capital property that is shares of a class of a taxable Canadian corporation, (a) unless the vendor reports a gain or
loss, it disposes of the exchanged shares at their adjusted cost base and acquires the purchaser's shares at that cost
(taxable Canadian property for 60 months if the exchanged shares were); and (b) the purchaser's cost of each exchanged
share is the lesser of its value and its paid-up capital. **(2)** Not where (a) the vendor and purchaser were not at
arm's length before; (b) the vendor (with non-arm's length persons) controls the purchaser, or owns shares worth more
than 50% of its shares, immediately after; (c) they elect under 85(1) or (2); (d) the vendor receives anything but
shares of the one class for the exchanged shares; or (e) a foreign affiliate vendor includes the gain in its FAPI.
**(2.1)** The purchaser's paid-up capital increase is ground to the exchanged shares' paid-up capital, class by class
in proportion, with the 84(3), (4), (4.1) add-back.

**85.1(3)** A taxpayer disposing of a foreign affiliate's shares to another foreign affiliate for consideration including
its shares: (a) other consideration costs its value; (b) the acquiring affiliate's shares cost the adjusted cost base
less that value, shared by value; (c) the proceeds are the cost of all the consideration; (d) the acquiring affiliate's
cost is those proceeds. **(4)** Not where the share leaves the group in the series (to an arm's length or non-arm's
length non-resident acquirer, with exceptions) or its adjusted cost base exceeds the proceeds without (3).

Values, adjusted cost bases and paid-up capitals are given; the (2) and (4) conditions are facts. Proportions are rounded
down to the cent.
-/

namespace Canteen.ITA.ShareForShare

structure Exchange where
  /-- The exchanged shares: adjusted cost base, value and paid-up capital. -/
  adjustedCostBase : Cents
  fairMarketValue : Cents
  paidUpCapital : Cents
  /-- (1)(a): the vendor reports the gain or loss instead. -/
  optOut : Bool := false
  /-- (2)(a), (b), (c), (d), (e). -/
  notArmsLengthBefore : Bool := false
  controlsAfter : Bool := false
  over50PercentAfter : Bool := false
  electedUnder85 : Bool := false
  otherConsideration : Bool := false
  fapiIncluded : Bool := false
  /-- (2.1): the increase in the purchaser's paid-up capital on the issue, without (2.1). -/
  pucIncrease : Cents
  wasTCP : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 85.1(2): the rollover is available. -/
def Exchange.applies (e : Exchange) : Bool :=
  !e.notArmsLengthBefore && !e.controlsAfter && !e.over50PercentAfter && !e.electedUnder85 && !e.otherConsideration &&
    !e.fapiIncluded

/-- (1)(a): the vendor rolls (unless it opts out). -/
def Exchange.rolls (e : Exchange) : Bool := e.applies && !e.optOut

/-- (1)(a)(i): the vendor's proceeds (otherwise, the value received). -/
def Exchange.proceeds (e : Exchange) : Cents := if e.rolls then e.adjustedCostBase else e.fairMarketValue

/-- (1)(a)(ii): the vendor's cost of the purchaser's shares. -/
def Exchange.newCost (e : Exchange) : Cents := e.proceeds

/-- The vendor's gain. -/
def Exchange.gain (e : Exchange) : Cents := e.proceeds - e.adjustedCostBase

/-- (1)(b): the purchaser's cost of the exchanged shares (where (1) applies; otherwise their value). -/
def Exchange.purchaserCost (e : Exchange) : Cents :=
  if e.applies then min e.fairMarketValue e.paidUpCapital else e.fairMarketValue

/-- (2.1)(a): the grind of the purchaser's paid-up capital (all classes together). -/
def Exchange.pucGrind (e : Exchange) : Cents := if e.applies then e.pucIncrease - e.paidUpCapital else 0

/-- (2.1)(a): a class's share of the grind, by its share of the increase. -/
def Exchange.classGrind (e : Exchange) (classIncrease : Cents) : Cents :=
  if e.pucIncrease = 0 then 0 else e.pucGrind * classIncrease / e.pucIncrease

/-- 85.1(1)(a): the purchaser's shares are taxable Canadian property for 60 months if the exchanged shares were. -/
def Exchange.newTCP (e : Exchange) (months : Nat) : Bool := e.rolls && e.wasTCP && decide (months < 60)

/-! ## Foreign affiliate shares, 85.1(3), (4) -/

structure AffiliateTransfer where
  adjustedCostBase : Cents
  /-- (a): the value of the consideration other than the acquiring affiliate's shares. -/
  boot : Cents := 0
  /-- (b): the classes of the acquiring affiliate's shares received, by value. -/
  shareValues : List Cents
  /-- (4): the exception applies. -/
  excepted : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (b): the cost of a class. -/
def AffiliateTransfer.shareCost (t : AffiliateTransfer) (value : Cents) : Cents :=
  let total := t.shareValues.sum
  if total = 0 then 0 else (t.adjustedCostBase - t.boot) * value / total

/-- (c): the proceeds: the cost of all the consideration (all of it, rounded per class). -/
def AffiliateTransfer.proceeds (t : AffiliateTransfer) : Cents :=
  if t.excepted then t.boot + t.shareValues.sum else t.boot + (t.shareValues.map t.shareCost).sum

def explain (e : Exchange) : Finding :=
  let c := formatCents
  ⟨e.rolls, [
    (if !e.applies then ⟨"Excluded: not at arm's length, control, an 85 election, other consideration or FAPI.", "ITA 85.1(2)"⟩
     else ⟨s!"Disposed of at the adjusted cost base {c e.adjustedCostBase}; the new shares cost the same.", "ITA 85.1(1)(a)"⟩),
    ⟨s!"The purchaser's cost: {c e.purchaserCost}; its paid-up capital is ground by {c e.pucGrind}.", "ITA 85.1(1)(b), (2.1)"⟩], []⟩

/-! ## Truths -/

/-- (1)(a): the rollover leaves no gain, and carries the cost over. -/
theorem no_gain (e : Exchange) (h : e.rolls = true) : e.gain = 0 ∧ e.newCost = e.adjustedCostBase := by
  simp [Exchange.gain, Exchange.newCost, Exchange.proceeds, h]

/-- (1)(b): the purchaser's cost never exceeds the paid-up capital it took over (where (1) applies). -/
theorem purchaser_le_puc (e : Exchange) (h : e.applies = true) : e.purchaserCost ≤ e.paidUpCapital := by
  simp only [Exchange.purchaserCost, h, ite_true]; exact Nat.min_le_right _ _

private theorem sub_sub_le (i p : Nat) : i - (i - p) ≤ p := by omega

/-- (2.1): the purchaser's paid-up capital after the grind is at most the exchanged shares'. -/
theorem puc_after (e : Exchange) (h : e.applies = true) : e.pucIncrease - e.pucGrind ≤ e.paidUpCapital := by
  simp only [Exchange.pucGrind, h, ite_true]; exact sub_sub_le _ _

/-- (2)(b): a vendor that controls the purchaser after has no rollover under 85.1. -/
theorem control_excluded (e : Exchange) (h : e.controlsAfter = true) : e.rolls = false := by
  simp [Exchange.rolls, Exchange.applies, h]

end Canteen.ITA.ShareForShare
