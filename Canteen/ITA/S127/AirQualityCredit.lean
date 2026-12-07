import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# The air quality improvement tax credit, 127.43

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127.43.txt`):

**127.43(1)** An *eligible entity* is a qualifying corporation (a CCPC, or one but for 136(1), whose and whose
associated corporations' taxable capital employed in Canada for their last years total under $15,000,000), an
individual (not a trust) or a partnership. A *qualifying expenditure* is a prescribed ventilation outlay made from
September 1, 2021 to December 31, 2022 in its ordinary commercial activities, at a *qualifying location*: real property
in Canada used primarily in them (not a self-contained domestic establishment). The *total per location expense* is the
lesser of the year's expenditures for the location (for the first year ending after 2021, from the start of the period)
less unrepaid assistance, and $10,000 less what it or an affiliate already claimed for the location. The *total
ventilation expense* is the lesser of the total per location expenses and $50,000 × X less its prior claims, X being
100% unless an affiliated entity also claims, then the percentage assigned by a filed agreement among them (all
percentages totalling no more than 100%), otherwise nil. **(2)** An entity (other than a partnership) filing the form
for a year ending after 2021 is deemed to have paid 25% of its total ventilation expense. **(3), (4)** A partner gets
25% of the partnership's total ventilation expense times its (tiered) specified proportion. **(5)** The credit is
government assistance. **(6)** Two entities affiliated with the same entity are affiliated with each other.

Expenditures, assistance, taxable capital and the facts are given. Percentages are basis points; proportions are
millionths.
-/

namespace Canteen.ITA.AirQualityCredit

open Canteen

/-! ## Who qualifies, 127.43(1) -/

/-- "qualifying corporation": a CCPC (or one but for 136(1)) whose group's taxable capital is under $15,000,000. -/
def qualifyingCorporation (ccpc : Bool) (ownCapital : Cents) (associatedCapital : List Cents) : Bool :=
  ccpc && decide (ownCapital + associatedCapital.sum < 15000000_00)

inductive Entity where
  | corporation (qualifying : Bool)
  | individual
  | trust
  | partnership
  deriving Repr, DecidableEq, Inhabited

def Entity.eligible : Entity → Bool
  | .corporation q => q
  | .individual | .partnership => true
  | .trust => false

/-- "qualifying period". -/
def inPeriod (d : Date) : Bool :=
  decide (Date.toDays ⟨2021, 9, 1⟩ ≤ d.toDays) && decide (d.toDays ≤ Date.toDays ⟨2022, 12, 31⟩)

/-- "qualifying location". -/
def qualifyingLocation (inCanada primarilyCommercial domesticEstablishment : Bool) : Bool :=
  inCanada && primarilyCommercial && !domesticEstablishment

/-! ## The expense, 127.43(1) -/

structure Location where
  /-- A: qualifying expenditures for the location in the year. -/
  expenditures : Cents
  /-- B: assistance for them not repaid by the year-end. -/
  assistance : Cents := 0
  /-- C(i): the entity's expenditures for the location claimed in a prior year. -/
  priorClaimed : Cents := 0
  /-- C(ii): an affiliated entity's expenditures for the location claimed in any year. -/
  affiliatesClaimed : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- "total per location expense". -/
def Location.expense (l : Location) : Cents :=
  min (l.expenditures - l.assistance) (10000_00 - (l.priorClaimed + l.affiliatesClaimed))

/-- A sharing agreement: the entity's percentage, whether every claiming affiliate signed and filed it, and the total of
the percentages. -/
structure Agreement where
  share : Nat
  filedByAll : Bool
  total : Nat
  deriving Repr, DecidableEq, Inhabited

/-- X: 100% unless an affiliate claims; then a valid agreement's percentage; otherwise nil. -/
def share (affiliateClaims : Bool) (a : Option Agreement) : Nat :=
  if !affiliateClaims then 10000 else match a with
    | some g => if g.filedByAll && decide (g.total ≤ 10000) then g.share else 0
    | none => 0

/-- "total ventilation expense": the lesser of the location expenses and $50,000 × X − Y. -/
def totalVentilation (locs : List Location) (xBp : Nat) (priorTotals : Cents) : Cents :=
  min (locs.map (·.expense)).sum (50000_00 * xBp / 10000 - priorTotals)

/-! ## The credit, 127.43(2) to (6) -/

/-- (2): 25% for an entity (not a partnership) filing the form for a year ending after 2021. -/
def deemedPaid (filed yearEndsAfter2021 : Bool) (total : Cents) : Cents :=
  if filed && yearEndsAfter2021 then total / 4 else 0

/-- (3): a partner's 0.25 × A × B. -/
def memberPaid (bothFiled : Bool) (partnershipTotal : Cents) (proportion : Nat) : Cents :=
  if bothFiled then partnershipTotal * proportion / 4000000 else 0

/-- (4)(b): a tiered specified proportion (millionths). -/
def tieredProportion (inUpper upperInLower : Nat) : Nat := inUpper * upperInLower / 1000000

/-- (6): affiliated through a common affiliate. -/
def affiliated (direct withCommonA withCommonB : Bool) : Bool := direct || (withCommonA && withCommonB)

theorem location_le (l : Location) : l.expense ≤ 10000_00 :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.sub_le _ _)

theorem total_le (ls : List Location) (x : Nat) (p : Cents) : totalVentilation ls x p ≤ (ls.map (·.expense)).sum :=
  Nat.min_le_left _ _

theorem credit_le (f a : Bool) (t : Cents) : deemedPaid f a t ≤ t := by
  unfold deemedPaid; split
  · exact Nat.div_le_self _ _
  · exact Nat.zero_le _

def explain (filed : Bool) (t : Cents) : Finding :=
  ⟨decide (0 < deemedPaid filed true t),
    [⟨s!"Air quality improvement credit: {formatCents (deemedPaid filed true t)}.", "ITA 127.43(2)"⟩], []⟩

end Canteen.ITA.AirQualityCredit
