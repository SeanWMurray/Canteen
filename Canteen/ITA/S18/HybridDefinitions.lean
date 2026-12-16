import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Canadian and foreign ordinary income, exempt dealer compensation payments and the hybrid mismatch amount: 18.4(1)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-18.4-1.txt`):

**18.4(1) "Canadian ordinary income"** of a taxpayer for a year in respect of a payment is (a) for a taxpayer other than
a partnership, what is included for it in income (or, for a non-resident, taxable income earned in Canada), except so
far as (i) it is counted under (b) or (c), (ii) section 112 or 113 deducts it, or (iii) it is sheltered by relief that
applies specifically to it, or arises from the payment (other than a credit for a tax like Part XIII); (b) for a
partnership, A × B / C − D: A what is included for the payment in its income from a source or place (not counted under
(c) or sheltered), B the shares of that income of its Canadian resident members and (so far as in their taxable income
earned in Canada) non-resident members, C that income, D its members' 112 and 113 deductions for the payment; and (c) E
× F: E = G × H, G what is included for the payment in a controlled foreign affiliate's foreign accrual property income
(not sheltered), H the taxpayer's aggregate participating percentage, and F, for a partnership, its Canadian resident
members' share of E over E, otherwise 1.

**"foreign ordinary income"** of an entity for a foreign year in respect of a payment is A − B − C − D − E − F: A what
is included for the payment in income subject to a foreign income or profits tax (not withholding-like tax, a controlled
foreign company regime or a specified minimum tax regime) because the entity receives it or holds an equity interest in
a recipient; B all of A if taxed at a nil rate; C the part included because of a foreign hybrid mismatch rule (other
than one like 113(5)); D the part specifically sheltered; E = (A − C − D) × G / H, G the tax refunded (other than for
losses) or paid for credits, H the tax; F = (A − C − D − E) × (1 − I / J), I the rate charged on it and J the highest
rate on income from a financial instrument.

**"exempt dealer compensation payment"** A dealer compensation payment received by a Canadian resident registered
securities dealer for a taxable dividend on a public corporation's share, from a controlled foreign affiliate (of it or
a non-arm's length taxpayer) with a substantial market presence in another country that pays it in the ordinary course
of a regulated securities trading business carried on as a foreign bank, trust company, credit union, insurer or dealer,
principally with arm's length local customers in competition with arm's length local competitors, not under a structured
arrangement. **"hybrid mismatch amount"** and **"hybrid mismatch arrangement"** are those of a hybrid financial
instrument, hybrid transfer or substitute payment arrangement.

Amounts, shares, percentages and rates (parts per million) are given. Products and quotients are rounded down.
-/

namespace Canteen.ITA.HybridDefinitions

open Canteen

def ppm : Nat := 1000000

/-! ## Canadian ordinary income -/

/-- (a): the inclusion, less what (b) or (c) counts, the 112 or 113 deduction, and what is specifically sheltered. -/
structure Direct where
  included : Cents
  countedElsewhere : Cents := 0
  dividendDeduction : Cents := 0
  sheltered : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Direct.amount (d : Direct) : Cents := d.included - (d.countedElsewhere + d.dividendDeduction + d.sheltered)

/-- (b): a partnership's. -/
structure Partnership where
  /-- A: included for the payment in its income from the source (not counted under (c) or sheltered). -/
  included : Cents
  /-- B: its Canadian resident members' shares, and non-residents' so far as in taxable income earned in Canada. -/
  canadianShares : Cents
  /-- C: its income from the source. -/
  sourceIncome : Cents
  /-- D: the members' 112 and 113 deductions for the payment. -/
  memberDeductions : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Partnership.amount (p : Partnership) : Cents :=
  if p.sourceIncome = 0 then 0 else p.included * p.canadianShares / p.sourceIncome - p.memberDeductions

/-- (c): through a controlled foreign affiliate's foreign accrual property income. -/
structure ThroughFapi where
  /-- G: included in its foreign accrual property income (not sheltered). -/
  fapiInclusion : Cents
  /-- H: the aggregate participating percentage. -/
  participatingPpm : Nat
  /-- F: for a partnership, its Canadian resident members' share (ppm); otherwise 100%. -/
  residentShare : Nat := ppm
  deriving Repr, DecidableEq, Inhabited

def ThroughFapi.amount (t : ThroughFapi) : Cents :=
  t.fapiInclusion * t.participatingPpm / ppm * t.residentShare / ppm

/-! ## Foreign ordinary income -/

structure Foreign where
  /-- A: included for the payment in income subject to a foreign income or profits tax. -/
  included : Cents
  /-- A's exclusions: withholding-like tax, a controlled foreign company regime, or a specified minimum tax regime. -/
  excludedRegime : Bool := false
  /-- B: taxed at a nil rate. -/
  nilRate : Bool := false
  /-- C, D. -/
  hybridRule : Cents := 0
  sheltered : Cents := 0
  /-- E: G, the tax refunded (not because of losses) or paid for credits; H, the tax. -/
  refunded : Cents := 0
  tax : Cents := 0
  /-- F: I, the rate charged on it; J, the highest rate on financial instrument income (ppm). -/
  rate : Nat := ppm
  highestRate : Nat := ppm
  deriving Repr, DecidableEq, Inhabited

def Foreign.a (f : Foreign) : Cents := if f.excludedRegime then 0 else f.included

def Foreign.e (f : Foreign) : Cents :=
  if f.tax = 0 then 0 else (f.a - f.hybridRule - f.sheltered) * f.refunded / f.tax

def Foreign.f (f : Foreign) : Cents :=
  if f.highestRate = 0 then 0
  else (f.a - f.hybridRule - f.sheltered - f.e) * (f.highestRate - min f.rate f.highestRate) / f.highestRate

def Foreign.amount (f : Foreign) : Cents :=
  if f.nilRate then 0 else f.a - f.hybridRule - f.sheltered - f.e - f.f

/-! ## Exempt dealer compensation payments -/

structure DealerPayment where
  /-- (a), (b): a dealer compensation payment to a Canadian resident registered securities dealer, for a taxable
  dividend on a public corporation's share. -/
  dealerCompensation : Bool := true
  canadianDealer : Bool := true
  publicShare : Bool := true
  /-- (b)(i): from a controlled foreign affiliate of the dealer or a non-arm's length taxpayer. -/
  fromCfa : Bool := true
  /-- (ii), (iv): a substantial market presence in the country, dealing principally with arm's length local persons, in
  competition with arm's length entities present there. -/
  marketPresence : Bool := true
  localArmsLength : Bool := true
  competition : Bool := true
  /-- (iii): in the ordinary course of a securities trading business carried on as a foreign bank, trust company,
  credit union, insurer or dealer, regulated as (iii)(B) requires. -/
  regulatedTrading : Bool := true
  /-- (c). -/
  structured : Bool := false
  deriving Repr, DecidableEq, Inhabited

def DealerPayment.exempt (d : DealerPayment) : Bool :=
  d.dealerCompensation && d.canadianDealer && d.publicShare && d.fromCfa && d.marketPresence && d.localArmsLength &&
    d.competition && d.regulatedTrading && !d.structured

/-! ## The hybrid mismatch amount -/

inductive Arrangement where
  | financialInstrument (mismatch : Cents)
  | transfer (mismatch : Cents)
  | substitute (mismatch : Cents)
  deriving Repr, DecidableEq, Inhabited

def hybridMismatchAmount : Option Arrangement → Cents
  | some (.financialInstrument m) | some (.transfer m) | some (.substitute m) => m
  | none => 0

/-! ## Truths -/

theorem direct_le (d : Direct) : d.amount ≤ d.included := Nat.sub_le _ _

theorem nil_rate_nothing (f : Foreign) (h : f.nilRate = true) : f.amount = 0 := by simp [Foreign.amount, h]

theorem excluded_regime_nothing (f : Foreign) (h : f.excludedRegime = true) : f.a = 0 := by simp [Foreign.a, h]

theorem structured_not_exempt (d : DealerPayment) (h : d.structured = true) : d.exempt = false := by
  simp [DealerPayment.exempt, h]

def explain (f : Foreign) : Finding :=
  ⟨decide (0 < f.amount), [⟨s!"Foreign ordinary income: {formatCents f.amount}.", "ITA 18.4(1)"⟩], []⟩

end Canteen.ITA.HybridDefinitions
