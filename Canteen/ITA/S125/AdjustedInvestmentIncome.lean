import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S125.BusinessLimit

/-!
# 125(7) "adjusted aggregate investment income" and 129(4) "aggregate investment income"

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-125-7-aaii-129-4-aii.txt`):

**129(4) "aggregate investment income"** (a) the eligible portion of taxable capital gains less that of allowable capital
losses and the 111(1)(b) net capital loss deduction, plus (b) income from property other than exempt income, 12(10.2)
amounts, the deductible part of dividends and 108(5)(a) income; less losses from property.

**125(7) "adjusted aggregate investment income"** the same, but (a) leaving out gains and losses on *active assets*
(property used principally in an active business in Canada, shares of connected small business corporations and the
like) and with no 111(1)(b) deduction; (b) leaving out only dividends from connected corporations (so portfolio dividends
count, though deductible); (c) counting income from a specified investment business and life insurance amounts; and (d)
ignoring the 91(4) deduction. For the associated group, for the preceding calendar year, it grinds the business limit by
$5 for each $1 over $50,000 (125(5.1)(b)).

Amounts are in cents (taxable amounts at their half); each group of the formula is nil if negative.
-/

namespace Canteen.ITA.AdjustedInvestmentIncome

structure Facts where
  /-- (a): the eligible portion of taxable capital gains and allowable capital losses, on active assets and on others;
  and the 111(1)(b) deduction. -/
  passiveGains : Cents := 0
  activeGains : Cents := 0
  passiveLosses : Cents := 0
  activeLosses : Cents := 0
  netCapitalLossDeducted : Cents := 0
  /-- (b): income from property (other than exempt income, 12(10.2) and 108(5)(a) amounts), with the dividends in it
  that are deductible under 112 or 113: from connected corporations, and others. -/
  propertyIncome : Cents := 0
  connectedDividends : Cents := 0
  portfolioDividends : Cents := 0
  /-- Losses from property. -/
  propertyLosses : Cents := 0
  /-- AAII (c): specified investment business income and life insurance amounts not already counted; (d): the 91(4)
  deduction taken. -/
  specifiedInvestmentIncome : Cents := 0
  lifeInsurance : Cents := 0
  foreignTaxDeduction : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 129(4) "aggregate investment income". -/
def aii (f : Facts) : Cents :=
  ((f.passiveGains + f.activeGains) - (f.passiveLosses + f.activeLosses + f.netCapitalLossDeducted)) +
    ((f.propertyIncome - (f.connectedDividends + f.portfolioDividends)) - f.propertyLosses)

/-- 125(7) "adjusted aggregate investment income". -/
def aaii (f : Facts) : Cents :=
  (f.passiveGains - f.passiveLosses) +
    ((f.propertyIncome - f.connectedDividends + f.specifiedInvestmentIncome + f.lifeInsurance + f.foreignTaxDeduction) -
      f.propertyLosses)

/-- 125(5.1)(b): the group's adjusted aggregate investment income for the preceding calendar year, into the business limit. -/
def toBusinessLimit (group : List Facts) (b : BusinessLimit.Facts) : BusinessLimit.Facts :=
  { b with groupInvestmentIncome := (group.map aaii).sum }

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨true, [⟨s!"Aggregate investment income {c (aii f)}; adjusted aggregate investment income {c (aaii f)}.",
    "ITA 129(4); 125(7)"⟩], []⟩

/-! ## Truths -/

/-- (a): gains on active assets never count toward the adjusted amount. -/
theorem active_gains_out (f : Facts) (x : Cents) : aaii { f with activeGains := x } = aaii f := rfl

private theorem cancel (p d c q : Nat) : p + d - (c + (q + d)) = p - (c + q) := by omega

/-- (b): a portfolio dividend counts toward the adjusted amount (though deductible), not toward AII. -/
theorem portfolio_counts (f : Facts) (d : Cents) :
    aii { f with propertyIncome := f.propertyIncome + d, portfolioDividends := f.portfolioDividends + d } = aii f := by
  simp only [aii]; rw [cancel]

/-- (a): the net capital loss deduction does not reduce the adjusted amount. -/
theorem ncl_ignored (f : Facts) (x : Cents) : aaii { f with netCapitalLossDeducted := x } = aaii f := rfl

end Canteen.ITA.AdjustedInvestmentIncome
