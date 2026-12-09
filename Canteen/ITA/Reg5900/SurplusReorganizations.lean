import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.Reg5900.SurplusAccounts
import Canteen.ITA.Reg5900.SurplusEntitlement

/-!
# Surplus on transfers of affiliate shares within a Canadian group, designated liquidations, and exempt deficits pushed
# down on internal transfers: Regulation 5905(5), (7) to (7.4)

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-5905-5-7-7.4.txt`):

**5905(5)** When a Canadian corporation disposes of shares of an affiliate to a non-arm's length taxable Canadian
corporation, (a) the acquirer's opening exempt, hybrid and taxable surplus (or deficit) and underlying taxes in the
affiliate and each lower-tier affiliate are the net of the amounts in respect of the disposer and the acquirer
immediately before, (b) each rescaled A × B / C: B the disposer's (as if it held only the disposed shares) or the
acquirer's surplus entitlement percentage before, C the acquirer's after; (c) a 93(1) election's 5902(1)(b) reductions
apply to the disposer's amounts only for this, with its percentage as if it held only those shares; and (d) 5905(1) does
not adjust the disposer's amounts.

**(7)** On a designated liquidation and dissolution of an affiliate, each affiliate with a direct equity percentage in
it is deemed to have received, just before, the dividends it could reasonably expect if the dissolved affiliate paid out
its net surplus (its year ending then).

**(7.1)** Where an affiliate with an exempt deficit (the deficit affiliate) has an equity percentage in another
affiliate whose shares then pass to the Canadian corporation, or to another affiliate so that the deficit affiliate's
surplus entitlement percentage in it falls, **(7.2)** (a) the acquired affiliate's exempt surplus is reduced, just
before, by the least of the deficit over the deficit affiliate's percentage in it, its tax-free surplus balance, and
(with more than one acquired affiliate) the amount the corporation designates for it; (b) the deficit affiliate's exempt
deficit is reduced by each such amount times that percentage; and (c) a subordinate affiliate holding the acquired
affiliate directly (in which the deficit affiliate has no equity percentage) adds that amount times its own percentage
as if it held only those shares. **(7.3), (7.4)** Where the lesser of the deficit and the acquired affiliates' tax-free
surplus balances (times the corporation's percentages) exceeds the designations (times the same percentages), the
Minister's amounts replace the designations.

The accounts are `SurplusAccounts.Accounts` (deficits negative); percentages are in parts per million; the net surplus,
tax-free surplus balances, designations and the Minister's amounts are given. Proportions are rounded down.
-/

namespace Canteen.ITA.SurplusReorganizations

open Canteen
open Canteen.ITA.SurplusAccounts (Accounts)
open Canteen.ITA.SurplusEntitlement (reprorate)

def ppm : Nat := 1000000

def Accounts.add (a b : Accounts) : Accounts :=
  { exempt := a.exempt + b.exempt, taxable := a.taxable + b.taxable, hybrid := a.hybrid + b.hybrid,
    taxableUft := a.taxableUft + b.taxableUft, hybridUft := a.hybridUft + b.hybridUft }

/-! ## Transfers within a Canadian group, 5905(5) -/

structure Transfer where
  /-- The accounts in respect of the disposer (after any (c) adjustment) and the acquirer, immediately before. -/
  disposer : Accounts
  acquirer : Accounts := {}
  /-- (b) B: the disposer's percentage as if it held only the disposed shares, and the acquirer's, before; C: the
  acquirer's after. -/
  disposerSep : Nat
  acquirerSepBefore : Nat := 0
  acquirerSepAfter : Nat
  deriving Repr, DecidableEq, Inhabited

/-- (a), (b): the acquirer's opening accounts. Signed amounts net each surplus against the matching deficit. -/
def Transfer.opening (t : Transfer) : Accounts :=
  Accounts.add (reprorate t.disposer t.disposerSep t.acquirerSepAfter)
    (reprorate t.acquirer t.acquirerSepBefore t.acquirerSepAfter)

/-! ## Designated liquidations, 5905(7) -/

/-- (7): the dividends a shareholder affiliate is deemed to receive: its expected share of the net surplus. -/
def liquidationDividend (netSurplus : Cents) (sharePpm : Nat) : Cents := netSurplus * sharePpm / ppm

/-! ## Exempt deficits pushed down, 5905(7.1) to (7.4) -/

structure Acquired where
  name : String := ""
  /-- The deficit affiliate's surplus entitlement percentage in it (as if resident) before and after. -/
  deficitSepBefore : Nat
  deficitSepAfter : Nat
  /-- Its shares become the corporation's own. -/
  toCorporation : Bool := false
  /-- Its tax-free surplus balance just before the adjustment time, the corporation's percentage in it before the
  acquisition, and the amount designated (more than one acquired affiliate). -/
  taxFreeSurplus : Cents
  corporationSep : Nat := ppm
  designated : Option Cents := none
  /-- (7.2)(c): subordinate affiliates holding it directly, with their percentages as if they held only those shares. -/
  subordinates : List Nat := []
  deriving Repr, DecidableEq, Inhabited

/-- (7.1)(b): it passes to the corporation, or the deficit affiliate's percentage in it falls. -/
def Acquired.caught (a : Acquired) : Bool := a.toCorporation || decide (a.deficitSepAfter < a.deficitSepBefore)

/-- (7.2)(a): the reduction in its exempt surplus. -/
def Acquired.reduction (a : Acquired) (deficit : Cents) (single : Bool) : Cents :=
  if !a.caught || a.deficitSepBefore = 0 then 0
  else
    let cap := if single then a.taxFreeSurplus else min a.taxFreeSurplus (a.designated.getD 0)
    min (deficit * ppm / a.deficitSepBefore) cap

structure Facts where
  /-- (7.1)(a): the deficit affiliate's exempt deficit (as a positive amount). -/
  deficit : Cents
  acquired : List Acquired
  /-- (7.4): the Minister's amounts, where (7.3) applies, in the same order. -/
  ministerAmounts : Option (List Cents) := none
  deriving Repr, DecidableEq, Inhabited

/-- (7.3): the lesser of the deficit and the balances times percentages exceeds the designations times percentages. -/
def Facts.shortfall (f : Facts) : Bool :=
  f.acquired.length > 1 &&
    decide (min f.deficit ((f.acquired.map (fun a => a.taxFreeSurplus * a.corporationSep / ppm)).sum) >
      (f.acquired.map (fun a => a.designated.getD 0 * a.corporationSep / ppm)).sum)

/-- (7.4): the designations used. -/
def Facts.effective (f : Facts) : List Acquired :=
  match f.ministerAmounts with
  | some ms =>
    if f.shortfall then (f.acquired.zip ms).map (fun x => { x.1 with designated := some x.2 }) else f.acquired
  | none => f.acquired

/-- (7.2)(a), for each acquired affiliate. -/
def Facts.reductions (f : Facts) : List Cents :=
  let single := f.acquired.length == 1
  f.effective.map (·.reduction f.deficit single)

/-- (7.2)(b): the deficit affiliate's exempt deficit is reduced by the reductions times its percentages. -/
def Facts.deficitRelief (f : Facts) : Cents :=
  ((f.effective.zip f.reductions).map (fun x => x.2 * x.1.deficitSepBefore / ppm)).sum

/-- (7.2)(c): each subordinate affiliate's addition, for each acquired affiliate. -/
def Facts.subordinateAdditions (f : Facts) : List (List Cents) :=
  (f.effective.zip f.reductions).map (fun x => x.1.subordinates.map (fun s => x.2 * s / ppm))

/-- The deficit affiliate's exempt deficit after (7.2)(b). -/
def Facts.deficitAfter (f : Facts) : Cents := f.deficit - f.deficitRelief

/-! ## Truths -/

theorem uncaught_nil (a : Acquired) (d : Cents) (s : Bool) (h : a.caught = false) : a.reduction d s = 0 := by
  simp [Acquired.reduction, h]

theorem reduction_le_tfsb (a : Acquired) (d : Cents) (s : Bool) : a.reduction d s ≤ a.taxFreeSurplus := by
  unfold Acquired.reduction; split
  · exact Nat.zero_le _
  · split
    · exact Nat.min_le_right _ _
    · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _)

theorem liquidation_le (n : Cents) (s : Nat) (h : s ≤ ppm) : liquidationDividend n s ≤ n := by
  unfold liquidationDividend
  exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm ppm n]; exact Nat.mul_le_mul_left _ h)

def explain (f : Facts) : Finding :=
  ⟨decide (0 < f.deficitRelief),
    [⟨s!"Exempt deficit of {formatCents f.deficit}: acquired affiliates' exempt surplus reduced by " ++
      s!"{formatCents f.reductions.sum}; the deficit falls to {formatCents f.deficitAfter}.",
      "ITR 5905(7.1) to (7.4)"⟩],
    []⟩

end Canteen.ITA.SurplusReorganizations
