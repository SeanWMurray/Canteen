import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Currency gains and losses within a foreign affiliate group, their hedges, and debts through partnerships:
# 95(2)(g), (g.01) and (g.03)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-95-2-g-g.01-g.03.txt`):

**95(2)(g)** For an affiliate in which the taxpayer has a qualifying interest (or that is a controlled foreign
affiliate) throughout the year, income, loss, capital gain or capital loss from a change in the value of a foreign
currency against the Canadian dollar is nil if it arises on (i) a debt owing between it and another affiliate in which
the taxpayer has a qualifying interest throughout the year (a qualified foreign affiliate), (ii) a qualified foreign
affiliate's redemption, acquisition or cancellation of, or qualifying return of capital on, its own shares, or (iii) a
disposition to a qualified foreign affiliate of shares of another one. **(g.01)** A currency agreement that can
reasonably be considered made to reduce the affiliate's currency risk on such a source gives nil, up to the absolute
value of the amount (g) makes nil. **(g.03)** A debt owed to or by a partnership of which the affiliate (or the
qualified foreign affiliate) is a member is owed to or by the member in the proportion it shares in the partnership's
income, gains and losses on the debt, and the member's share of the partnership's currency gain or loss on that part is
nil where (g) would apply to it.

The currency amounts, sources, the qualifying tests, the hedges' purpose and the partnership shares are given. Gains are
positive and losses negative; partnership shares are in basis points and rounded toward nil.
-/

namespace Canteen.ITA.IntraGroupCurrency

open Canteen

/-- A source of a currency gain or loss. -/
inductive Source where
  /-- (i): a debt between the affiliate and another affiliate; whether that other one is a qualified foreign
  affiliate. -/
  | debt (counterpartyQualified : Bool)
  /-- (ii): a redemption, acquisition, cancellation or qualifying return of capital by the issuer on its own shares. -/
  | redemption (issuerQualified : Bool)
  /-- (iii): a disposition of shares of an affiliate to an affiliate. -/
  | disposition (buyerQualified issuerQualified : Bool)
  | other
  deriving Repr, DecidableEq, Inhabited

def Source.intraGroup : Source → Bool
  | .debt q => q
  | .redemption q => q
  | .disposition b i => b && i
  | .other => false

structure Item where
  name : String := ""
  source : Source
  amount : Int
  /-- (g.01): a currency agreement made to reduce the risk on this source, and its gain or loss. -/
  hedge : Int := 0
  /-- (g.03): the item is a partnership's, and the affiliate's share of it in basis points. -/
  partnershipShareBp : Option Nat := none
  deriving Repr, DecidableEq, Inhabited

/-- (g.03): the affiliate's part of the amount. -/
def share (x : Int) (bp : Option Nat) : Int :=
  match bp with
  | none => x
  | some b => x * b / 10000

/-- The part of the item that is nil under (g), (g.03). -/
def Item.nilled (i : Item) (qualifying : Bool) : Bool := qualifying && i.source.intraGroup

/-- The item's currency gain or loss that counts. -/
def Item.counted (i : Item) (qualifying : Bool) : Int :=
  if i.nilled qualifying then 0 else share i.amount i.partnershipShareBp

/-- (g.01): the hedge's gain or loss that counts: nil up to the absolute value of the amount (g) makes nil. -/
def Item.hedgeCounted (i : Item) (qualifying : Bool) : Int :=
  let h := share i.hedge i.partnershipShareBp
  if i.nilled qualifying then
    let cap := (share i.amount i.partnershipShareBp).natAbs
    if h ≥ 0 then (h.toNat - cap : Nat) else -((h.natAbs - cap : Nat) : Int)
  else h

structure Facts where
  /-- (g): a qualifying interest in the affiliate, or control, throughout the year. -/
  qualifyingThroughout : Bool
  items : List Item
  deriving Repr, DecidableEq, Inhabited

/-- The affiliate's currency gains less losses that count. -/
def Facts.net (f : Facts) : Int :=
  (f.items.map (fun i => i.counted f.qualifyingThroughout + i.hedgeCounted f.qualifyingThroughout)).sum

/-! ## Truths -/

theorem other_counts (i : Item) (q : Bool) (h : i.source = .other) :
    i.counted q = share i.amount i.partnershipShareBp := by
  simp [Item.counted, Item.nilled, Source.intraGroup, h]

theorem not_qualifying_counts (i : Item) : i.counted false = share i.amount i.partnershipShareBp := by
  simp [Item.counted, Item.nilled]

theorem intraGroup_nil (i : Item) (h : i.source.intraGroup = true) : i.counted true = 0 := by
  simp [Item.counted, Item.nilled, h]

def explain (f : Facts) : Finding :=
  ⟨decide (f.net ≠ 0),
    [⟨s!"Currency gains less losses that count: {f.net} (cents).", "ITA 95(2)(g), (g.01), (g.03)"⟩], []⟩

end Canteen.ITA.IntraGroupCurrency
