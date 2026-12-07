import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Liquidating a foreign affiliate: 88(3) to (3.5)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-88-3-3.5.txt`):

**88(3)** When a taxpayer receives property from a foreign affiliate on its liquidation and dissolution, for its shares
(despite 69(5)): **(a)** the affiliate disposes of the property for its relevant cost base (95(4)) if the liquidation is
a *qualifying liquidation and dissolution*, or the property is a share of another foreign affiliate that was excluded
property of the affiliate; **(b)** otherwise for its fair market value; **(c)** the taxpayer acquires it at that amount;
**(d)** each share of a class disposed of by the taxpayer is disposed of for the net distribution amounts on the class
divided by the taxpayer's shares of the class; and **(e)** on a qualifying liquidation, any loss on those shares is nil.
**(3.1)** A liquidation is *qualifying* if the taxpayer elects and owns at least 90% of each class throughout, or
receives at least 90% of the net distributions (value less debts assumed) and holds 90% of the votes at each
distribution. **(3.2)** The *net distribution amount* is the taxpayer's cost of the property less the affiliate's debts
it assumed or cancelled for it. **(3.3), (3.4)** On a qualifying liquidation that would give a capital gain on the
disposed shares, the taxpayer may elect a lower amount (no more than the relevant cost base) for distributed shares of
other foreign affiliates held as capital property, the total reduction being no more than the capital gain. **(3.5)** On
a qualifying liquidation, taxable Canadian property shares of a Canadian corporation pass at their adjusted cost base if
jointly elected.

Costs, values and the facts are given. Percentages are basis points.
-/

namespace Canteen.ITA.AffiliateLiquidation

open Canteen

/-! ## Qualifying liquidations, 88(3.1) -/

structure Liquidation where
  elected : Bool
  /-- (a): the lowest percentage of any class owned throughout. -/
  minClassBp : Nat
  /-- (b)(i): property distributed to the taxpayer and to all shareholders, and the debts each assumed or cancelled. -/
  toTaxpayer : Cents := 0
  taxpayerDebts : Cents := 0
  toAll : Cents := 0
  allDebts : Cents := 0
  /-- (b)(ii): the lowest percentage of votes held at any distribution. -/
  minVotesBp : Nat := 0
  deriving Repr, DecidableEq, Inhabited

def Liquidation.qualifying (l : Liquidation) : Bool :=
  l.elected && (decide (9000 ≤ l.minClassBp) ||
    (decide (9 * (l.toAll - l.allDebts) ≤ 10 * (l.toTaxpayer - l.taxpayerDebts)) && decide (9000 ≤ l.minVotesBp)))

/-! ## Distributed property, 88(3)(a) to (c), (3.3) to (3.5) -/

structure Property where
  /-- The relevant cost base to the affiliate in respect of the taxpayer (95(4)). -/
  relevantCostBase : Cents
  /-- (3.5): its adjusted cost base. -/
  adjustedCostBase : Cents := 0
  value : Cents
  /-- (a)(ii): a share of another foreign affiliate that was excluded property. -/
  excludedAffiliateShare : Bool := false
  /-- (3.5): a share of a Canadian corporation that is taxable Canadian property (not treaty-protected). -/
  canadianTcpShare : Bool := false
  /-- (3.3): a share of another foreign affiliate held as capital property. -/
  affiliateCapitalShare : Bool := false
  /-- The debts of the affiliate assumed or cancelled for it ((3.2)). -/
  debtsAssumed : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (a), (b), (3.5): the affiliate's proceeds and the taxpayer's cost, before any (3.3) election. -/
def Property.proceeds (q : Bool) (jointTcpElection : Bool) (p : Property) : Cents :=
  if q && p.canadianTcpShare && jointTcpElection then p.adjustedCostBase
  else if q || p.excludedAffiliateShare then p.relevantCostBase
  else p.value

/-- (3.3), (3.4): a claimed amount replaces the proceeds if valid. -/
def electionValid (claims : List (Cents × Cents)) (capitalGain : Cents) : Bool :=
  claims.all (fun (claimed, base) => decide (claimed ≤ base)) &&
    decide ((claims.map (·.2)).sum - (claims.map (·.1)).sum ≤ capitalGain)

/-! ## The taxpayer's shares, 88(3)(d), (e), (3.2) -/

/-- (3.2): the net distribution amount. -/
def netDistribution (cost debts : Cents) : Cents := cost - debts

/-- (d): the proceeds of each share of the class. -/
def shareProceeds (netDistributions : List Cents) (shares : Nat) : Cents :=
  if shares = 0 then 0 else netDistributions.sum / shares

/-- (e): the loss on the shares (nil on a qualifying liquidation). -/
def shareLoss (q : Bool) (acb proceeds : Cents) : Cents := if q then 0 else acb - proceeds

theorem qualifying_loss_nil (a p : Cents) : shareLoss true a p = 0 := rfl

theorem unelected (l : Liquidation) (h : l.elected = false) : l.qualifying = false := by
  simp [Liquidation.qualifying, h]

theorem fmv_otherwise (p : Property) (h : p.excludedAffiliateShare = false) (j : Bool) : p.proceeds false j = p.value := by
  simp [Property.proceeds, h]

def explain (l : Liquidation) : Finding :=
  ⟨l.qualifying,
    [⟨if l.qualifying then "A qualifying liquidation and dissolution: property passes at its relevant cost base."
        else "Not a qualifying liquidation and dissolution: property passes at fair market value.", "ITA 88(3), (3.1)"⟩], []⟩

end Canteen.ITA.AffiliateLiquidation
