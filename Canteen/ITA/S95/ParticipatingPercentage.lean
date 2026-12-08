import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S95.AffiliateStatus
import Canteen.ITA.S91.ForeignAccrualPropertyIncome

/-!
# The participating percentage of a share in a controlled foreign affiliate: 95(1) and Regulation 5904

*Income Tax Act*, as consolidated to 2026-10-29, and *Income Tax Regulations* (verbatim in
`statute/ITA-95-1-participating-percentage-ITR-5904.txt`):

**95(1) "participating percentage"** of a share a taxpayer owns, in respect of an affiliate that was a controlled
foreign affiliate at the end of its taxation year, is **(a)** nil if the affiliate's foreign accrual property income for
the year is $5,000 or less; otherwise **(b)(i)** the taxpayer's equity percentage in the affiliate (95(4)) as if it
owned only that share, where the affiliate and every corporation relevant to that percentage have only one class of
issued shares and no upper-tier affiliate has an equity percentage in an affiliate that has one in it; **(ii)** in any
other case, the percentage determined in the prescribed manner.

**Regulation 5904(1)** The prescribed manner is that same equity percentage, with only the particular share owned, but
with **(b)** a person's direct equity percentage in a foreign affiliate whose shares have a total distribution
entitlement above nil being the total, over its classes, of the class's distribution entitlement times the proportion of
the class's issued shares the person owns, over the total distribution entitlement of all classes; and **(c)** where the
total would be nil, the same with the year's increase in net surplus replaced by the greater of its retained earnings
and 25% of its total assets. **(2)** A class's distribution entitlement is (a) what the affiliate distributed on it in
the year, plus (b) what it might reasonably be expected to distribute on it if, just after the year end, it distributed
(i) the increase in its net surplus over the year (ignoring 5902, 5905 and 5907(2.1), (2.2) adjustments) and (ii) what
it would receive if each controlled foreign affiliate it has an equity percentage in did the same. **(3)** (a) Net
surplus is computed as if the taxpayer were a Canadian corporation; (b) cross-held affiliates are dealt with reasonably,
as a series of actual distributions would; (c) the amounts are split among classes as might reasonably be expected; and
(d) on a cumulative class, distributions of arrears (referable to earlier years' profits) are left out, and on the other
classes the net surplus is not reduced by them.

So under 95(4) a preferred share is as good as a common share (the largest proportion of any class), while under 5904
the percentage follows the profits each class can expect. The participating percentage multiplies the affiliate's
foreign accrual property income in 91(1) (`ForeignAccrualPropertyIncome.inclusion`).

Each class's distributions, arrears and expected distributions (with what lower-tier affiliates would pass up), the
affiliates' retained earnings and total assets, each class's share of a fallback distribution, and whether there is a
cross-holding are given. The percentage is computed for a block of shares of one class, which is the total of the
shares' percentages; equity percentages are in parts per million through as many tiers as there are corporations, and
each proportion is rounded down.
-/

namespace Canteen.ITA.ParticipatingPercentage

open Canteen
open Canteen.ITA.AffiliateStatus (ppm directEquity World)

structure ShareClass where
  name : String := ""
  issued : Nat
  /-- 5904(2)(a): distributions in the year on the class; (3)(d)(i): those of them that are arrears on a cumulative
  class. -/
  distributed : Cents := 0
  arrears : Cents := 0
  /-- (2)(b): what it might reasonably be expected to receive of the year's net surplus increase and the lower-tier
  amounts ((3)(c), (d)(ii)). -/
  expected : Cents := 0
  /-- (1)(c), (3)(c): the class's share, in basis points, of a distribution of the fallback amount. -/
  fallbackBp : Nat := 10000
  deriving Repr, DecidableEq, Inhabited

/-- 5904(2), with (3)(d)(i). -/
def ShareClass.entitlement (c : ShareClass) : Cents := c.distributed - c.arrears + c.expected

structure Corp where
  name : String := ""
  foreignAffiliate : Bool := true
  classes : List ShareClass
  retainedEarnings : Cents := 0
  totalAssets : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Corp.totalEntitlement (k : Corp) : Cents := (k.classes.map (·.entitlement)).sum

/-- 5904(1)(c): the greater of retained earnings and 25% of total assets. -/
def Corp.fallback (k : Corp) : Cents := max k.retainedEarnings (k.totalAssets / 4)

/-- 5904(1)(b), (c): each class's distribution entitlement. -/
def Corp.entitlements (k : Corp) : List Cents :=
  if 0 < k.totalEntitlement then k.classes.map (·.entitlement)
  else k.classes.map (fun c => k.fallback * c.fallbackBp / 10000)

/-- 5904(1)(b)(i), (ii): the direct equity percentage, in parts per million, of a person owning `owned` shares of each
class. -/
def Corp.prescribedDirect (k : Corp) (owned : List Nat) : Nat :=
  let es := k.entitlements
  let num := ((es.zip (k.classes.zip owned)).map
    (fun x => if x.2.1.issued = 0 then 0 else ppm * x.1 * x.2.2 / x.2.1.issued)).sum
  if es.sum = 0 then 0 else num / es.sum

/-- 95(4): the largest proportion of any class. -/
def Corp.ordinaryDirect (k : Corp) (owned : List Nat) : Nat :=
  directEquity ((owned.zip k.classes).map (fun x => (x.1, x.2.issued)))

/-- Shares of each class of `corp` held by `owner` (both entity numbers; the taxpayer is 0, `corps[i]` is i + 1). -/
structure Holding where
  owner : Nat
  corp : Nat
  owned : List Nat
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  corps : List Corp
  /-- Holdings among the corporations (the taxpayer's other shares are disregarded). -/
  holdings : List Holding := []
  /-- The particular shares: a block of `shares` of class `shareClass` of corporation `shareCorp`. -/
  shareCorp : Nat
  shareClass : Nat := 0
  shares : Nat := 1
  /-- The controlled foreign affiliate, and its foreign accrual property income for the year. -/
  affiliate : Nat
  fapi : Cents
  /-- 95(1)(b)(i)(B): an upper-tier affiliate has an equity percentage in an affiliate that has one in it. -/
  crossHolding : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Facts.corp (f : Facts) (t : Nat) : Option Corp := if t = 0 then none else f.corps[t - 1]?

/-- 95(1)(b)(i)(A), (B): one class of issued shares everywhere, and no cross-holding. -/
def Facts.simple (f : Facts) : Bool := f.corps.all (·.classes.length == 1) && !f.crossHolding

/-- The shares of each class of corporation t that p owns (the taxpayer only the particular shares). -/
def Facts.owned (f : Facts) (p t : Nat) (k : Corp) : List Nat :=
  if p = 0 then
    (List.range k.classes.length).map (fun i => if t = f.shareCorp && i = f.shareClass then f.shares else 0)
  else
    (List.range k.classes.length).map (fun i =>
      ((f.holdings.filter (fun h => h.owner == p && h.corp == t)).map (fun h => h.owned.getD i 0)).sum)

/-- The direct equity percentage used: 95(4) in the simple case and for corporations that are not foreign affiliates,
5904(1)(b), (c) otherwise. -/
def Facts.direct (f : Facts) (p t : Nat) : Nat :=
  match f.corp t with
  | none => 0
  | some k =>
    if p = t then 0
    else if f.simple || !k.foreignAffiliate then k.ordinaryDirect (f.owned p t k)
    else k.prescribedDirect (f.owned p t k)

def Facts.world (f : Facts) : World := ⟨f.corps.length + 1, f.direct⟩

/-- The equity percentage, as if the taxpayer owned only the particular shares. -/
def Facts.equity (f : Facts) : Nat := f.world.equity f.corps.length 0 f.affiliate

/-- 95(1) "participating percentage", in parts per million. -/
def Facts.participating (f : Facts) : Nat := if f.fapi ≤ 5000_00 then 0 else f.equity

/-- The 91(1) holding, in basis points. -/
def Facts.holding (f : Facts) (h : ForeignAccrualPropertyIncome.Holding) : ForeignAccrualPropertyIncome.Holding :=
  { h with participatingBp := f.participating / 100 }

/-! ## Truths -/

theorem small_nil (f : Facts) (h : f.fapi ≤ 5000_00) : f.participating = 0 := by
  simp [Facts.participating, h]

theorem fallback_quarter (k : Corp) : k.totalAssets / 4 ≤ k.fallback := Nat.le_max_right _ _

theorem no_arrears (c : ShareClass) (h : c.arrears = 0) : c.entitlement = c.distributed + c.expected := by
  simp [ShareClass.entitlement, h]

theorem self_nil (f : Facts) (t : Nat) : f.direct t t = 0 := by
  unfold Facts.direct; split <;> simp

def explain (f : Facts) : Finding :=
  ⟨decide (0 < f.participating),
    [⟨s!"Participating percentage {f.participating} parts per million of foreign accrual property income of " ++
      s!"{formatCents f.fapi}" ++ (if f.simple then " (95(4) equity percentage)." else " (Regulation 5904)."),
      "ITA 95(1) \"participating percentage\"; ITR 5904"⟩], []⟩

end Canteen.ITA.ParticipatingPercentage
