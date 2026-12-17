import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S126.ForeignTaxCredit

/-!
# Foreign oil and gas production taxes: 12(1)(o.1), 126(5) and the 126(7) definitions

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-12-1-o.1-126-5-7-oil-gas.txt`):

**126(7) "taxing country"** a country other than Canada whose government regularly imposes a levy of general application
on business income that is an income or profits tax. **"foreign oil and gas business"** a business carried on in a
taxing country whose principal activity is extracting petroleum, natural gas or related hydrocarbons from natural
accumulations or wells. **"production tax amount"** for such a business for a year: each amount that (a) became
receivable in the year by the country's government because of an obligation (other than a commercial one) of the
taxpayer to the government or its agent in respect of the business, (b) is computed by reference to the amount or value
of the hydrocarbons produced in the year over an allowance deductible under the agreement or law creating the
obligation that is intended to, and can reasonably be considered to, account for the operating and capital costs of
production, (c) would not, without 126(5), be an income or profits tax, and (d) is not identified as a royalty by the
agreement or the country's law.

**12(1)(o.1)** The taxpayer includes in income its production tax amounts for its foreign oil and gas businesses.
**126(5)** A taxpayer resident in Canada throughout the year that carries on a foreign oil and gas business in a taxing
country is deemed, for 126, to have paid an income or profits tax to that country of the lesser of (a) its income from
the business there times 26.5% (for the days of the year in 2011) and 25% (for the days after 2011), less the income or
profits taxes it otherwise paid in respect of the business, and (b) its production tax amount.

The deemed tax joins the business-income tax `ForeignTaxCredit` credits. Amounts are in cents; the rate is prorated by
days and rounded down once.
-/

namespace Canteen.ITA.ForeignOilGas

open Canteen Canteen.ITA

/-- An amount receivable by the foreign government in the year. -/
structure Levy where
  amount : Cents
  /-- (a): owed under an obligation, other than a commercial obligation, to the government or its agent. -/
  governmentObligation : Bool := true
  /-- (b): computed on production (or its value) over a cost allowance meant to, and reasonably taken to, cover the
  operating and capital costs. -/
  onProductionOverCosts : Bool := true
  /-- (c): an income or profits tax even without 126(5). -/
  incomeTax : Bool := false
  /-- (d): identified as a royalty by the agreement or the country's law. -/
  royalty : Bool := false
  deriving Repr, Inhabited

/-- (a) to (d). -/
def Levy.production (l : Levy) : Bool := l.governmentObligation && l.onProductionOverCosts && !l.incomeTax && !l.royalty

structure Business where
  /-- "taxing country": the country regularly imposes a general income or profits tax on business income. -/
  taxingCountry : Bool := true
  /-- The principal activity is extracting petroleum, natural gas or related hydrocarbons. -/
  extraction : Bool := true
  residentThroughout : Bool := true
  /-- The income from the business in the country before 12(1)(o.1). -/
  incomeBefore : Cents
  /-- Income or profits taxes paid in respect of the business apart from 126(5). -/
  incomeTaxes : Cents := 0
  levies : List Levy
  /-- The days of the taxation year in 2011, and after 2011. -/
  daysIn2011 : Nat := 0
  daysAfter2011 : Nat := 365
  deriving Repr, Inhabited

/-- 126(7) "foreign oil and gas business". -/
def Business.foreignOilGas (b : Business) : Bool := b.taxingCountry && b.extraction

/-- 126(7) "production tax amount". -/
def Business.productionTaxAmount (b : Business) : Cents :=
  if b.foreignOilGas then ((b.levies.filter (·.production)).map (·.amount)).sum else 0

/-- 12(1)(o.1). -/
def Business.inclusion (b : Business) : Cents := b.productionTaxAmount

def Business.income (b : Business) : Cents := b.incomeBefore + b.inclusion

/-- 126(5)(a)(i): the income times 26.5% and 25%, prorated by days. -/
def Business.notionalTax (b : Business) : Cents :=
  let days := b.daysIn2011 + b.daysAfter2011
  if days = 0 then 0 else b.income * (2650 * b.daysIn2011 + 2500 * b.daysAfter2011) / (10000 * days)

/-- 126(5): the income or profits tax deemed paid. -/
def Business.deemedTax (b : Business) : Cents :=
  if b.residentThroughout && b.foreignOilGas then min (b.notionalTax - b.incomeTaxes) b.productionTaxAmount else 0

/-- The business-income tax for the country, with the deemed tax added. -/
def Business.businessIncomeTax (b : Business) : Cents := b.incomeTaxes + b.deemedTax

/-- The 126(2) facts with the deemed tax added to the business-income tax. -/
def Business.withDeemed (b : Business) (f : ForeignTaxCredit.Facts) : ForeignTaxCredit.Facts :=
  { f with businessTax := f.businessTax + b.deemedTax }

/-! ## Properties -/

/-- The deemed tax never exceeds the production tax amount. -/
theorem deemed_le (b : Business) : b.deemedTax ≤ b.productionTaxAmount := by
  unfold Business.deemedTax
  split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

/-- With taxes already at the notional rate, nothing more is deemed. -/
theorem taxed_enough (b : Business) (h : b.notionalTax ≤ b.incomeTaxes) : b.deemedTax = 0 := by
  simp [Business.deemedTax, Nat.sub_eq_zero_of_le h]

/-- A levy identified as a royalty is never a production tax amount. -/
theorem royalty_out (l : Levy) (h : l.royalty = true) : l.production = false := by
  simp [Levy.production, h]

def explain (b : Business) : Finding :=
  ⟨decide (0 < b.deemedTax), [⟨s!"Production tax amount {formatCents b.productionTaxAmount} included; income " ++
    s!"{formatCents b.income}, notional tax {formatCents b.notionalTax}, taxes paid {formatCents b.incomeTaxes}; " ++
    s!"deemed income tax {formatCents b.deemedTax}.", "ITA 12(1)(o.1); 126(5), (7)"⟩], []⟩

end Canteen.ITA.ForeignOilGas
