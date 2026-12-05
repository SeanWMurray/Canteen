import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 126, the business rest: authorized foreign banks, soak-up taxes, no-economic-profit and short holdings,
hybrid partnerships, foreign oil and gas, separate sources, partnership dividends and qualifying incomes

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-126-1.1-4-9.txt`):

**126(1.1)** An authorized foreign bank is resident for its Canadian banking business: "country other than Canada" also
excludes its home country, and its (1)(b) fraction is its Canadian banking income from the country over the lesser of
its taxable income earned in Canada and its Canadian banking income. **(4)** Foreign tax that would not be imposed but
for the credit (a soak-up tax) is not income or profits tax. **(4.1)** Foreign tax on property (not capital property)
acquired when no economic profit could reasonably be expected until its disposition is not business- or
non-business-income tax (20(12.1) may deduct it). **(4.11) to (4.13)** Nor is foreign tax on a partnership's income for
a period when the member's share under foreign law is less than for the Act, except only because of computing or
allocating its income or entity classification; members of upper-tier partnerships are members of lower ones.

**(4.2), (4.3)** For a share or debt held a year or less (not capital property, a short debt held only by the taxpayer,
acquired before February 24, 1998, or caught by (4.1)), foreign withholding-type tax on its dividends or interest is
limited to A × (B − C) × D / E: A the rate (business-income tax 25%; non-business 28% for a CCPC, 15% otherwise; 2011
blends), B proceeds plus the dividends or interest, C cost plus disposition costs, D the year's foreign tax, E all of it.
**(4.4)** Certain deemed dispositions and rollover exchanges do not start or end the period. **(4.5), (4.6)** A
synthetic disposition of 30 days or more restarts the holding period, unless the property was owned a full year before.

**(5)** A resident carrying on a foreign oil and gas business in a taxing country is deemed to pay, as income tax, the
lesser of its income from it times 25% (2011: 26.5% blended) less the income taxes otherwise paid, and its production
tax amount. **(6)** Political subdivisions count; each country is separate; foreign-taxed portions of otherwise exempt
income are a separate source; interest from abroad included in Canadian business income with foreign tax withheld is
foreign-source for (1). **(8)** A 96(1.11) dividend's foreign-source income is A × B / C. **(9)** Qualifying incomes and
losses ignore 110(1)(f)(i) income, (for (1)(b)(i)) capital gains deduction income and tax-exempt sources, and resource
deductions are the greater of those claimed and the maxima.

Taxes, incomes, days, rates and the facts are given. Rates are in basis points; amounts round down to the cent.
-/

namespace Canteen.ITA.ForeignTaxRestrictions

/-! ## Income or profits tax, (4), (4.1), (4.11) to (4.13) -/

structure ForeignTax where
  amount : Cents
  /-- (4): imposed only because of the Canadian credit. -/
  soakUp : Bool := false
  /-- (4.1): on property acquired with no reasonable expectation of economic profit. -/
  noEconomicProfit : Bool := false
  /-- (4.11): the member's share under foreign law is less than for the Act... -/
  lesserForeignShare : Bool := false
  /-- (4.12): ...only because of income computation, allocation or entity classification. -/
  onlyAllowedDifferences : Bool := false
  deriving Repr, DecidableEq

/-- The amount that counts as business- or non-business-income tax. -/
def ForeignTax.counted (t : ForeignTax) : Cents :=
  if t.soakUp || t.noEconomicProfit || (t.lesserForeignShare && !t.onlyAllowedDifferences) then 0 else t.amount

theorem counted_le (t : ForeignTax) : t.counted ≤ t.amount := by
  unfold ForeignTax.counted; split
  · exact Nat.zero_le _
  · exact Nat.le_refl _

/-! ## Short holdings, (4.2) to (4.6) -/

inductive Kind where | business | nonBusinessCcpc | nonBusinessOther
  deriving Repr, DecidableEq

/-- A, in basis points, for a year with `d2011` days in 2011 and `dLater` after (of `days`). -/
def rateA (k : Kind) (d2011 dLater days : Nat) : Nat :=
  if days = 0 then 0 else match k with
    | .business => (2650 * d2011 + 2500 * dLater) / days
    | .nonBusinessCcpc => 2800 * (d2011 + dLater) / days
    | .nonBusinessOther => (1650 * d2011 + 1500 * dLater) / days

structure Holding where
  /-- Days held; (4.5) restarted by a synthetic disposition of 30 days or more unless owned a year before it. -/
  daysHeld : Nat
  capitalProperty : Bool := false
  /-- (4.3)(b): a debt of a year or less issued to and held only by the taxpayer. -/
  shortPrivateDebt : Bool := false
  before1998 : Bool := false
  /-- B. -/
  proceedsAndIncome : Cents
  /-- C. -/
  costAndOutlays : Cents
  /-- D, E. -/
  yearTax : Cents
  totalTax : Cents
  deriving Repr, DecidableEq

def Holding.limited (h : Holding) : Bool :=
  decide (h.daysHeld ≤ 365) && !h.capitalProperty && !h.shortPrivateDebt && !h.before1998

/-- (4.2): the year's foreign tax counted. -/
def Holding.allowed (h : Holding) (a : Nat) : Cents :=
  if !h.limited || h.totalTax = 0 then h.yearTax
  else min h.yearTax (a * (h.proceedsAndIncome - h.costAndOutlays) * h.yearTax / h.totalTax / 10000)

theorem allowed_le (h : Holding) (a : Nat) : h.allowed a ≤ h.yearTax := by
  unfold Holding.allowed; split
  · exact Nat.le_refl _
  · exact Nat.min_le_left _ _

/-- (4.5), (4.6): the holding period's start, for a disposition at `disposed`, after a synthetic disposition
arrangement running from `synStart` to `synEnd`: the earlier of just before the disposition and the arrangement's end,
if it lasted 30 days or more and the property was not owned for the year before it. -/
def periodStart (acquired synStart synEnd disposed : Nat) : Nat :=
  if 30 ≤ synEnd - synStart && synStart < acquired + 365 then min (disposed - 1) synEnd else acquired

/-! ## Foreign oil and gas, (5) -/

/-- (5): the deemed income tax. -/
def oilAndGas (income : Cents) (rateBp : Nat) (taxesPaid productionTax : Cents) : Cents :=
  min (income * rateBp / 10000 - taxesPaid) productionTax

/-! ## Sources, (6), (8) -/

/-- (6)(c): the foreign-taxed portion of otherwise exempt income is a separate source. -/
def separateSource (exemptIncome taxedPortion : Cents) : Cents := min taxedPortion exemptIncome

/-- (8): foreign-source income from a 96(1.11) dividend: A × B / C. -/
def partnershipDividendSource (included foreignPortion dividend : Cents) : Cents :=
  if dividend = 0 then 0 else included * min foreignPortion dividend / dividend

/-! ## The authorized foreign bank's fraction, (1.1) -/

/-- (1.1)(d): the denominator: the lesser of taxable income earned in Canada and Canadian banking income. -/
def bankDenominator (taxableEarnedInCanada bankingIncome : Cents) : Cents := min taxableEarnedInCanada bankingIncome

/-! ## Resource deductions in qualifying incomes, (9)(b) -/

def resourceDeduction (claimed maximum : Cents) : Cents := max claimed maximum

def explain (h : Holding) (a : Nat) : Finding :=
  ⟨decide (h.allowed a < h.yearTax),
    [⟨s!"Held {h.daysHeld} days; limited: {h.limited}; allowed {formatCents (h.allowed a)} of {formatCents h.yearTax}.",
      "ITA 126(4.2), (4.3)"⟩], []⟩

end Canteen.ITA.ForeignTaxRestrictions
