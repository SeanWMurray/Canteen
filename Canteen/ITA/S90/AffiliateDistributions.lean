import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# 90(1) to (5), (6.1), (6.11), (8.01), (8.1) and 92(1.1) to (6): foreign dividends, qualifying returns of capital,
upstream loan continuity and bank deposits, and pre-acquisition surplus reductions of cost

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-90-1-5-8.1-92-1.1-6.txt`):

**90(1)** A resident includes dividends received on shares of non-resident corporations. **(2)** A foreign affiliate's
pro rata distribution on all shares of a class is a dividend, unless made on a liquidation and dissolution, a
redemption, acquisition or cancellation, or as a qualifying return of capital. **(3), (4)** A paid-up capital reduction
is a qualifying return of capital if elected by the taxpayer, jointly with any related person or partnership of which
the affiliate would be a foreign affiliate counting only non-resident holdings. **(5)** Nothing else paid by a foreign
affiliate is a dividend.

**(6.1), (6.11)** An upstream loan carries through an amalgamation, merger, winding-up or liquidation: a new debtor or
creditor continues the old, and on a winding-up of the taxpayer its equity holders continue it, each with its share of
the earlier inclusion. **(8.01)** For (8)(b), a borrower deals at arm's length with a creditor only if they do and, where
partnerships are involved, every member does. **(8.1)** An eligible bank affiliate holding upstream deposits of an
eligible Canadian bank is deemed to lend it, at year-end, A − B − C: A 90% of the average monthly peak upstream
deposits; B the lesser of its excess liquidity over its average monthly peak eligible Canadian indebtedness, and A; C
last year's excess of A over B. A negative amount repays earlier deemed loans, oldest first, outside any series.

**92(1.1), (1.2)** The prescribed amount and 93(4)(b) amounts are added to the cost of affiliate shares. **(2)** The
cost of affiliate shares to a Canadian corporation (or to an affiliate) is reduced by dividends deductible under
113(1)(d) (pre-acquisition surplus), less foreign income tax on them. **(3)** It is reduced by 113(2) deductions.
**(4)** On disposing of a partnership interest, a member adds to proceeds (A − B) × C / D: A its 113(1)(d) deductions on
partnership dividends less related foreign tax; B earlier (4) additions and (5) gains; C the cost of the part disposed
of; D the cost of the whole interest. **(5), (6)** When a partnership disposes of a share, each corporate member has a
gain of its 113(1)(d) deductions on dividends on that share less related foreign tax, less earlier (4) additions.

Amounts and the facts are given (`SurplusMergers` computes the Regulation 5905(7.6) additions under 92(1.1)(a));
deposits and indebtedness are monthly peaks.
-/

namespace Canteen.ITA.AffiliateDistributions

/-! ## Dividends from foreign affiliates, 90(1) to (5) -/

inductive Occasion where
  | ordinary
  | liquidation
  | redemption
  deriving Repr, DecidableEq

structure Distribution where
  amount : Cents
  proRata : Bool := true
  occasion : Occasion := .ordinary
  /-- (3): a reduction of paid-up capital, with the election made by all who must. -/
  electedReturnOfCapital : Bool := false
  deriving Repr, DecidableEq

/-- 90(2), (5): whether the distribution is a dividend. -/
def Distribution.dividend (d : Distribution) : Bool :=
  d.proRata && d.occasion == .ordinary && !d.electedReturnOfCapital

/-- 90(1): the inclusion. -/
def inclusion (ds : List Distribution) : Cents := ((ds.filter (·.dividend)).map (·.amount)).sum

/-- 90(3), (4): the election is valid when the taxpayer and every connected person that must join do. -/
def electionValid (taxpayer : Bool) (connected : List Bool) : Bool := taxpayer && connected.all id

theorem return_of_capital (d : Distribution) (h : d.electedReturnOfCapital = true) : d.dividend = false := by
  simp [Distribution.dividend, h]

/-! ## Upstream loans, 90(6.1), (6.11), (8.01) -/

/-- (6.11)(c)(ii): a successor's share of the earlier inclusion. -/
def successorShare (inclusion share total : Cents) : Cents := if total = 0 then 0 else inclusion * min share total / total

/-- (8.01): arm's length with partnerships: the parties, and every member against the other side. -/
def armsLength (direct : Bool) (members : List Bool) : Bool := direct && members.all id

/-- (8.1): the deemed loan (positive) or repayment (negative). -/
def bankDeemedLoan (avgDeposits excessLiquidity avgCanadianDebt priorA priorB : Cents) : Int :=
  let a := 9 * avgDeposits / 10
  let b := min (excessLiquidity - avgCanadianDebt) a
  (a : Int) - b - (priorA - priorB : Nat)

/-- (8.1)(b): a negative amount repays earlier deemed loans oldest first: what remains of each. -/
def repay : Cents → List Cents → List Cents
  | _, [] => []
  | r, l :: ls => (l - r) :: repay (r - l) ls

/-! ## Adjusted cost base, 92(1.1) to (3) -/

structure Share where
  cost : Cents
  /-- 92(1.1), (1.2): prescribed and 93(4)(b) additions. -/
  additions : Cents := 0
  /-- 92(2)(c): dividends deductible under 113(1)(d). -/
  preAcquisition : Cents := 0
  /-- 92(2)(d): foreign tax on them. -/
  foreignTax : Cents := 0
  /-- 92(3): 113(2) deductions. -/
  deducted1132 : Cents := 0
  deriving Repr, DecidableEq

def Share.adjustedCostBase (s : Share) : Cents :=
  s.cost + s.additions - (s.preAcquisition - s.foreignTax) - s.deducted1132

/-! ## Partnerships, 92(4) to (6) -/

/-- 92(4): the addition to the proceeds of a partnership interest. -/
def interestAddition (deductions foreignTax earlier partCost wholeCost : Cents) : Cents :=
  if wholeCost = 0 then 0 else ((deductions - foreignTax) - earlier) * min partCost wholeCost / wholeCost

/-- 92(5), (6): the member's gain when the partnership disposes of a share. -/
def shareGain (deductions foreignTax earlierAdditions : Cents) : Cents := (deductions - foreignTax) - earlierAdditions

theorem addition_le (d f e p w : Cents) : interestAddition d f e p w ≤ (d - f) - e := by
  unfold interestAddition; split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm (w : Nat)]; exact Nat.mul_le_mul_left _ (Nat.min_le_right _ _))

def explain (ds : List Distribution) : Finding :=
  ⟨decide (0 < inclusion ds),
    [⟨s!"Dividends: {(ds.filter (·.dividend)).length} of {ds.length} distributions, {formatCents (inclusion ds)}.",
      "ITA 90(1), (2), (5)"⟩], []⟩

end Canteen.ITA.AffiliateDistributions
