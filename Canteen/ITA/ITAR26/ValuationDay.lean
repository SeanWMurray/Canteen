import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Capital property owned before 1972: Income Tax Application Rules 20(1)(a), (b), 24 and 26(3) to (5.2), (7), (11),
# (13), (21) and (24) to (28)

*Income Tax Application Rules*, as consolidated to 2025-07-24 (verbatim in `statute/ITAR-20-24-26.txt`):

**24** Valuation day is December 22, 1971 for a prescribed publicly-traded share or security and December 31, 1971 for
any other property. **26(11)** A publicly-traded security's value on valuation day is the greater of its prescribed
amount and its value otherwise determined. **26(13)** Actual cost is cost less what was deducted in computing income for
years before 1972.

**26(3)** The cost of capital property (other than depreciable property or a partnership interest) owned on December 31,
1971 and without interruption until disposed of is the amount that is neither the greatest nor the least of (a) its
actual cost (or an obligation's amortized cost on January 1, 1972), (b) its value on valuation day, and (c) the proceeds
plus the 53(2) deductions (and the (5)(c)(ii)(B) amounts) less the 53(1) additions other than (f.1) to (f.2) (and the
(5)(c)(i)(B) amounts); where two are the same, that amount. **(4)** Before it is disposed of, its cost is what (3) would
give with proceeds equal to its value then.

**26(7)** An individual may elect, for every such property (other than depreciable property, partnership interests and
personal-use property, listed personal property, a principal residence, or property sold for its valuation day value),
that its cost is its value on valuation day; not where (5) applies.

**26(5)** Where property owned on June 18, 1971 passed by non-arm's length transactions to a subsequent owner (and the
original owner did not elect under (7)), the subsequent owner is deemed to have owned it since June 18, 1971 at the
original owner's actual cost, and, where it passed after 1971, the (3) cost is increased by the excess of (i) the
capital gains of the intermediate owners on it, their 53(1) additions, 88(1)(d) bumps and 40(2)(b), (c) reductions over
(ii) their capital losses (including those denied on transfers to corporations) and 53(2) deductions, or decreased by
the reverse excess. **(5.1)** An amalgamation of Canadian corporations, and **(5.2)** a transfer to a corporation under a
section 85 election after May 6, 1974, are non-arm's length transactions.

**26(21)** On an amalgamation after May 6, 1974, a shareholder's old shares of one class held since December 31, 1971,
exchanged only for new shares of one class whose cost is not set by 87(4)(e), **(24)** on a 51(1) conversion, **(25)** a
51.1 bond conversion after May 6, 1974, **(26)** on an 85.1(1) exchange after May 6, 1974, and **(27)** on a section 86
reorganization after May 6, 1974 for new shares as the sole consideration whose cost is not set by 86(2), the new
property is the old property altered in form only: it keeps the pre-1972 status. **(28)** A property acquired in those
circumstances, or under (5), counts as owned since 1971 for the next exchange.

**20(1)** Where depreciable property acquired before 1972 and owned since December 31, 1971 is disposed of and its
capital cost is less than both its value on valuation day and the proceeds, (a) the proceeds are deemed to be its
capital cost plus the excess of the proceeds over that value, and (b) a non-arm's length successor takes it at that
deemed amount, and keeps the original owner's 1971 capital cost for applying (1) again.

Dates are YYYYMMDD. The values and amounts are given; the 53(1) and 53(2) adjustments are entered as totals.
-/

namespace Canteen.ITA.ValuationDay

open Canteen

/-- 24: valuation day. -/
def valuationDay (publiclyTraded : Bool) : Nat := if publiclyTraded then 19711222 else 19711231

/-- The amount that is neither the greatest nor the least of three (or, where two are the same, that amount). -/
def median (a b c : Nat) : Nat := max (min a b) (min (max a b) c)

structure Holding where
  /-- Cost before 1972 (or an obligation's amortized cost on January 1, 1972). -/
  cost : Cents
  /-- 26(13): the part of that cost deducted in computing income for years before 1972. -/
  deductedBefore1972 : Cents := 0
  /-- The value on valuation day, otherwise determined. -/
  vDayValue : Cents
  /-- 26(11): a prescribed publicly-traded security's prescribed amount. -/
  prescribedValue : Option Cents := none
  /-- 53(1) additions (other than (f.1) to (f.2)) and 53(2) deductions since 1971, with the (5)(c)(i)(B) and (ii)(B)
  amounts. -/
  additions : Cents := 0
  deductions : Cents := 0
  deriving Repr

/-- 26(13): actual cost. -/
def Holding.actualCost (h : Holding) : Cents := h.cost - h.deductedBefore1972

/-- 26(11): the value on valuation day. -/
def Holding.vDay (h : Holding) : Cents := match h.prescribedValue with
  | some p => max p h.vDayValue
  | none => h.vDayValue

/-- 26(3)(c): the proceeds adjusted for the adjustments to cost since 1971. -/
def Holding.adjustedProceeds (h : Holding) (proceeds : Cents) : Cents := proceeds + h.deductions - h.additions

/-- 26(3), (4): the deemed cost on a disposition for `proceeds` (or, before one, for its value then); with a 26(7)
election, the value on valuation day. -/
def Holding.deemedCost (h : Holding) (proceeds : Cents) (elected : Bool := false) : Cents :=
  if elected then h.vDay else median h.actualCost h.vDay (h.adjustedProceeds proceeds)

/-- The adjusted cost base at disposition: the deemed cost with the adjustments since 1971. -/
def Holding.acb (h : Holding) (proceeds : Cents) (elected : Bool := false) : Cents :=
  h.deemedCost proceeds elected + h.additions - h.deductions

/-- The capital gain (gain, loss). -/
def Holding.gain (h : Holding) (proceeds : Cents) (elected : Bool := false) : Cents × Cents :=
  (proceeds - h.acb proceeds elected, h.acb proceeds elected - proceeds)

/-- ITAR 20(1)(a): a pre-1972 depreciable property's deemed proceeds, leaving out the gain accrued before 1972. -/
def depreciableProceeds (capitalCost vDayValue proceeds : Cents) : Cents :=
  if capitalCost < vDayValue && capitalCost < proceeds then capitalCost + (proceeds - vDayValue) else proceeds

/-! ## Non-arm's length successors -/

structure Successor where
  /-- The property in the original owner's hands, from June 18, 1971. -/
  original : Holding
  /-- 26(5)(c)(i): the intermediate owners' capital gains, 53(1) additions, 88(1)(d) bumps and 40(2)(b), (c)
  reductions; (ii) their capital losses (including those denied on transfers to corporations) and 53(2) deductions. -/
  carriedUp : Cents := 0
  carriedDown : Cents := 0
  deriving Repr

/-- 26(5): the subsequent owner's cost: the (3) cost at the original owner's actual cost, plus the net of what the
intermediate owners realized. -/
def Successor.deemedCost (s : Successor) (proceeds : Cents) : Cents :=
  s.original.deemedCost proceeds + s.carriedUp - s.carriedDown

/-- 26(5), (5.1), (5.2): whether a transfer counts as non-arm's length: actually not at arm's length, an amalgamation
of Canadian corporations, or a transfer under a section 85 election after May 6, 1974. -/
def nonArmsLength (related amalgamation : Bool) (section85Date : Option Nat) : Bool :=
  related || amalgamation || match section85Date with | some d => d > 19740506 | none => false

/-! ## Reorganizations -/

inductive Exchange where
  /-- 26(21): an amalgamation. -/
  | amalgamation
  /-- 26(24): a 51(1) conversion. -/
  | conversion
  /-- 26(25): a 51.1 bond conversion. -/
  | bondConversion
  /-- 26(26): an 85.1(1) share-for-share exchange. -/
  | shareExchange
  /-- 26(27): a section 86 reorganization. -/
  | reorganization
  deriving DecidableEq, Repr

/-- 26(21) to (27): the new property continues the old, which was owned since December 31, 1971 (or counts as such
under (28)). For an amalgamation and a reorganization, only shares of one class (the sole consideration) whose cost is
not set by 87(4)(e) or 86(2). Every exchange but a 51(1) conversion must be after May 6, 1974. -/
def continues (e : Exchange) (date : Nat) (heldSince1971 soleConsideration benefitRule : Bool) : Bool :=
  heldSince1971 && (e == .conversion || date > 19740506) &&
  match e with
  | .amalgamation | .reorganization => soleConsideration && !benefitRule
  | _ => true

def explain (h : Holding) (proceeds : Cents) (elected : Bool := false) : Finding :=
  ⟨(h.gain proceeds elected).1 != 0, [
    ⟨s!"Of actual cost {formatCents h.actualCost}, valuation day value {formatCents h.vDay} and adjusted proceeds {formatCents (h.adjustedProceeds proceeds)}, the deemed cost is {formatCents (h.deemedCost proceeds elected)}.", if elected then "ITAR 26(7)" else "ITAR 26(3)"⟩,
    ⟨s!"The gain is {formatCents (h.gain proceeds elected).1} and the loss {formatCents (h.gain proceeds elected).2}.", "ITA 40(1)"⟩], []⟩

/-! ## Truths -/

/-- The median lies between the first two. -/
theorem median_between (a b c : Nat) : min a b ≤ median a b c ∧ median a b c ≤ max a b := by
  unfold median; constructor <;> omega

/-- Where two amounts are the same, that amount. -/
theorem median_same (a c : Nat) : median a a c = a ∧ median a c a = a ∧ median c a a = a := by
  unfold median; refine ⟨?_, ?_, ?_⟩ <;> omega

/-- The tax-free zone: adjusted proceeds between actual cost and the valuation day value are the deemed cost. -/
theorem tax_free_zone (a b p : Nat) (h1 : min a b ≤ p) (h2 : p ≤ max a b) : median a b p = p := by
  unfold median; omega

/-- With no adjustments since 1971, proceeds between actual cost and valuation day value give no gain or loss. -/
theorem no_gain_in_zone (h : Holding) (p : Cents) (ha : h.additions = 0) (hd : h.deductions = 0)
    (h1 : min h.actualCost h.vDay ≤ p) (h2 : p ≤ max h.actualCost h.vDay) : h.gain p = (0, 0) := by
  have hz := tax_free_zone h.actualCost h.vDay p h1 h2
  simp [Holding.gain, Holding.acb, Holding.deemedCost, Holding.adjustedProceeds, ha, hd, hz]

/-- An elected cost is the valuation day value. -/
theorem elected_vday (h : Holding) (p : Cents) : h.deemedCost p true = h.vDay := rfl

/-- ITAR 20(1)(a) never increases the proceeds. -/
private theorem dep_arith (c v p : Nat) (h : c < v) (h2 : c < p) : c + (p - v) ≤ p := by omega

theorem depreciable_le (c v p : Cents) : depreciableProceeds c v p ≤ p := by
  unfold depreciableProceeds; split
  · rename_i h; simp only [Bool.and_eq_true, decide_eq_true_eq] at h; exact dep_arith c v p h.1 h.2
  · exact Nat.le_refl _

/-- `explain` concludes whether there is a gain. -/
theorem explain_sound (h : Holding) (p : Cents) (e : Bool) : (explain h p e).conclusion = ((h.gain p e).1 != 0) := rfl

end Canteen.ITA.ValuationDay
