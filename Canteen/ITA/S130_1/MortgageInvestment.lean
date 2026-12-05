import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 130.1: mortgage investment corporations

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-130.1.txt`):

**130.1(1)** A corporation that is a mortgage investment corporation (MIC) throughout the year deducts (a)(i) taxable
dividends (other than capital gains dividends) paid in the year or within 90 days after, not deducted for the year
before, and (ii) half of capital gains dividends paid from 91 days after the year starts to 90 days after it ends; (b) it
has no section 112 deduction. **(2), (3)** Its ordinary dividends paid in or within 90 days after such a year are interest
to shareholders. **(4)** It may elect a dividend in that window to be a capital gains dividend, up to twice its taxed
capital gains for the year less capital gains dividends already designated; the shareholder has a capital gain.
**(4.1)** A late election follows 131(1.1) to (1.4). **(5)** A MIC is a public corporation.

**(6)** A MIC throughout the year is a Canadian corporation (a) whose only undertaking is investing its funds, managing
or developing no real property, (c) holding no foreign-secured debts, non-residents' unsecured debts, foreign shares or
foreign real property, (d) with 20 or more shareholders, none owning (with related persons, narrowly defined) more than
25% of any class, (e) whose preferred shares participate equally after preferred and matching common dividends, (f)
with at least 50% of its property's cost in residential mortgages, insured deposits and money, (g) at most 25% in real
property (other than foreclosed), and (h), (i) liabilities at most 3 times equity where (f) property is under two
thirds, otherwise 5 times. **(7)** A pension or DPSP trust counts as four shareholders (one for the 25% test). **(8)** A
corporation incorporated after 1971 meets (d) in its first business year if it meets it on the last day. **(9)**
Liabilities are all debts and obligations to pay.

Costs, amounts and the facts are given.
-/

namespace Canteen.ITA.MortgageInvestment

/-! ## Qualification, (6) to (8) -/

structure Shareholder where
  /-- Highest percentage (basis points) of any class owned with related persons. -/
  maxClassBp : Nat
  /-- A trust governed by an RPP or DPSP. -/
  pensionTrust : Bool := false
  deriving Repr, DecidableEq

structure Corp where
  canadian : Bool := true
  onlyInvesting : Bool := true
  /-- (c): any foreign-secured or non-resident unsecured debts, foreign shares or foreign real property. -/
  foreignProperty : Bool := false
  shareholders : List Shareholder
  /-- (e): preferred shares participate equally. -/
  preferredParticipate : Bool := true
  totalCost : Cents
  /-- (f): residential mortgages, insured deposits and money. -/
  housingAndCash : Cents
  /-- (g): real property other than foreclosed. -/
  realProperty : Cents := 0
  liabilities : Cents
  /-- (8): the first business year, tested on its last day. -/
  firstYear : Bool := false
  deriving Repr, DecidableEq

/-- (6)(d), (7): the shareholder count, pension trusts counting four. -/
def Corp.count (c : Corp) : Nat := (c.shareholders.map fun s => if s.pensionTrust then 4 else 1).sum

def Corp.widelyHeld (c : Corp) : Bool := decide (20 ≤ c.count) && c.shareholders.all (·.maxClassBp ≤ 2500)

def Corp.equity (c : Corp) : Cents := c.totalCost - c.liabilities

/-- (6)(h), (i): the leverage limit. -/
def Corp.leverageOk (c : Corp) : Bool :=
  let mult := if 3 * c.housingAndCash < 2 * c.totalCost then 3 else 5
  decide (c.liabilities ≤ mult * c.equity)

def Corp.qualifies (c : Corp) : Bool :=
  c.canadian && c.onlyInvesting && !c.foreignProperty && c.widelyHeld && c.preferredParticipate &&
  decide (c.totalCost ≤ 2 * c.housingAndCash) && decide (4 * c.realProperty ≤ c.totalCost) && c.leverageOk

/-! ## Dividends, (1) to (4) -/

/-- (4)(a): the most that can be capital gains dividends: twice taxed capital gains less those already designated. -/
def capitalGainsRoom (taxedGains designated : Cents) : Cents := 2 * taxedGains - designated

/-- (1)(a): the deduction. -/
def deduction (ordinaryInWindow deductedLastYear capitalGainsDividends : Cents) : Cents :=
  (ordinaryInWindow - deductedLastYear) + capitalGainsDividends / 2

/-- (2): the shareholder's character for a dividend. -/
inductive Character where | interest | capitalGain
  deriving Repr, DecidableEq

def character (capitalGainsDividend : Bool) : Character := if capitalGainsDividend then .capitalGain else .interest

/-- Paying out all its income leaves a MIC with no taxable income: ordinary income fully deducted, and half of
capital gains dividends equal to the taxable half of the gains. -/
theorem flow_through (ordinary gains : Cents) : deduction ordinary 0 (2 * gains) = ordinary + gains := by
  simp [deduction]

def explain (c : Corp) : Finding :=
  ⟨c.qualifies,
    [⟨s!"Shareholders counted: {c.count}; widely held: {c.widelyHeld}.", "ITA 130.1(6)(d), (7)"⟩,
     ⟨s!"Housing and cash {formatCents c.housingAndCash} of {formatCents c.totalCost}; real property {formatCents c.realProperty}.",
      "ITA 130.1(6)(f), (g)"⟩,
     ⟨s!"Liabilities {formatCents c.liabilities}, equity {formatCents c.equity}: within limit {c.leverageOk}.", "ITA 130.1(6)(h), (i)"⟩], []⟩

end Canteen.ITA.MortgageInvestment
