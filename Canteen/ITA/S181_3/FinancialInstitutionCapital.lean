import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Taxable capital of financial institutions and insurers, and partnership interests and loans through trusts in the
# investment allowance: 181.3, 181.2(5), (6)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-181.3-181.2-5-6.txt`):

**181.3(3)** A financial institution's *capital* is: (a) generally, long-term debt, capital stock (or members'
contributions), retained earnings, contributed and other surpluses and reserves not deducted, less its deferred tax
debit balance, any deficit and 130.1(1) or 137(2) deductions included; (b) for a resident life insurer, A + B + 0.9C −
0.9D − E: long-term debt; stock, retained earnings, accumulated other comprehensive income, policyholders' liabilities,
contributed and other surpluses; its contractual service margins (not segregated fund policies); those of reinsurance
held; and any deficit; (c) for a resident non-life insurer, A + B + 0.9C − 0.9D + E − F − G, with C and D only for
non-cancellable accident and sickness, mortgage and title insurance, E reserves not deducted (nor for service margins), F
reinsurance contract held amounts in E, and G any deficit; (d) for a non-resident insurer, the greater of its surplus
funds derived from operations (less amounts taxed under Part XIV) and its attributed surplus, other Canadian surpluses,
Canadian long-term debt, and Canadian reserves not deducted (or reinsurance held amounts); (e) for an authorized foreign
bank, 10% of its risk-weighted Canadian assets and exposures and the capital deductions a Schedule II bank would make
(other than for loss protection facilities). **(4), (5)** The *investment allowance* is the carrying value of eligible
investments: shares and long-term debt of related (credit unions deemed related) taxable financial institutions resident
(or with a permanent establishment) in Canada, non-segregated for insurers; for a non-resident insurer those used in its
Canadian business, and for a foreign bank those of its Canadian banking business, before risk weights. **(2)** *Taxable
capital* is capital less the investment allowance. **(1)** *Taxable capital employed in Canada* is the carrying value of
tangible property used in Canada (not foreclosed property held for resale acquired in the year or the year before;
non-segregated for insurers), its share (by income) of its partnerships' such property, and: its taxable capital times
Canadian over total assets (non-insurers); (taxable capital + a prescribed amount − another) times Canadian reserve
liabilities over total reserve liabilities plus a third (resident life insurers); times Canadian over total premiums
(resident non-life insurers); or all its taxable capital (non-resident insurers).

**181.2(5)** For 181.2(4), an interest in a partnership is carried at the member's specified proportion of the
partnership's investment allowance as if a corporation. **(6)** A loan to a trust dealing only with related parties that
lends on to a related corporation (not a financial institution) is a loan to that corporation of the least of the two
loans and the trust's net loans to corporations.

Balance sheet amounts, prescribed amounts and proportions are given.
-/

namespace Canteen.ITA.FinancialInstitutionCapital

open Canteen

/-! ## Capital, 181.3(3) -/

structure General where
  longTermDebt : Cents := 0
  /-- Capital stock or members' contributions, retained earnings, contributed and other surpluses. -/
  equity : Cents
  reservesNotDeducted : Cents := 0
  deferredTaxDebit : Cents := 0
  deficit : Cents := 0
  deducted130_1or137 : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (3)(a). -/
def General.capital (g : General) : Cents :=
  g.longTermDebt + g.equity + g.reservesNotDeducted - (g.deferredTaxDebit + g.deficit + g.deducted130_1or137)

structure Insurer where
  /-- A. -/
  longTermDebt : Cents := 0
  /-- B: capital stock, retained earnings, accumulated other comprehensive income, policyholders' liabilities,
  contributed and other surpluses. -/
  equityAndLiabilities : Cents
  /-- C and D: the contractual service margins counted, and those of reinsurance held. -/
  serviceMargins : Cents := 0
  reinsuranceMargins : Cents := 0
  /-- (c) E and F: reserves not deducted (nor for service margins), and reinsurance contract held amounts in them. -/
  reserves : Cents := 0
  reinsuranceHeld : Cents := 0
  deficit : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (3)(b): a resident life insurer, A + B + 0.9C − 0.9D − E. -/
def Insurer.lifeCapital (i : Insurer) : Cents :=
  i.longTermDebt + i.equityAndLiabilities + 9 * i.serviceMargins / 10 - 9 * i.reinsuranceMargins / 10 - i.deficit

/-- (3)(c): a resident non-life insurer, A + B + 0.9C − 0.9D + E − F − G. -/
def Insurer.nonLifeCapital (i : Insurer) : Cents :=
  i.longTermDebt + i.equityAndLiabilities + 9 * i.serviceMargins / 10 + i.reserves - 9 * i.reinsuranceMargins / 10 -
    i.reinsuranceHeld - i.deficit

structure Branch where
  /-- (d)(i): surplus funds derived from operations (no Part I or VI tax), amounts taxed under Part XIV, and attributed
  surplus. -/
  surplusFromOperations : Cents := 0
  taxedUnderXIV : Cents := 0
  attributedSurplus : Cents := 0
  /-- (ii), (iii): other Canadian surpluses and Canadian long-term debt. -/
  otherSurpluses : Cents := 0
  longTermDebt : Cents := 0
  /-- (iv): Canadian reserves (not for segregated funds), less those deducted and reinsurance held amounts. -/
  reserves : Cents := 0
  reservesDeducted : Cents := 0
  reinsuranceHeld : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (3)(d): a non-resident insurer. -/
def Branch.capital (b : Branch) : Cents :=
  max (b.surplusFromOperations - b.taxedUnderXIV) b.attributedSurplus + b.otherSurpluses + b.longTermDebt +
    (b.reserves - (b.reservesDeducted + b.reinsuranceHeld))

/-- (3)(e): an authorized foreign bank: 10% of risk-weighted assets and exposures, and capital deductions. -/
def foreignBankCapital (riskWeighted capitalDeductions : Cents) : Cents := riskWeighted / 10 + capitalDeductions

inductive Kind where
  | general (g : General)
  | lifeInsurer (i : Insurer)
  | nonLifeInsurer (i : Insurer)
  | nonResidentInsurer (b : Branch)
  | foreignBank (riskWeighted capitalDeductions : Cents)
  deriving Repr, DecidableEq, Inhabited

def Kind.capital : Kind → Cents
  | .general g => g.capital
  | .lifeInsurer i => i.lifeCapital
  | .nonLifeInsurer i => i.nonLifeCapital
  | .nonResidentInsurer b => b.capital
  | .foreignBank r d => foreignBankCapital r d

/-! ## The investment allowance, 181.3(4), (5) -/

structure Investment where
  carryingValue : Cents
  /-- (5)(a): a share or long-term debt of a financial institution that is related (credit unions, (5)(b)), not
  exempt, and resident or using the proceeds in Canada; non-segregated property for insurers. -/
  related : Bool := true
  taxable : Bool := true
  canadian : Bool := true
  nonSegregated : Bool := true
  /-- (4)(b), (c): used in the Canadian insurance or banking business. -/
  usedInCanadianBusiness : Bool := true
  deriving Repr, DecidableEq, Inhabited

def Investment.eligible (i : Investment) : Bool := i.related && i.taxable && i.canadian && i.nonSegregated

/-- (4): the investment allowance (a non-resident other than an insurer or foreign bank: nil). -/
def investmentAllowance (residentOrBranch : Bool) (k : Kind) (is : List Investment) : Cents :=
  let el := is.filter (·.eligible)
  match k with
  | .nonResidentInsurer _ | .foreignBank _ _ => ((el.filter (·.usedInCanadianBusiness)).map (·.carryingValue)).sum
  | _ => if residentOrBranch then (el.map (·.carryingValue)).sum else 0

/-- (2): taxable capital. -/
def taxableCapital (residentOrBranch : Bool) (k : Kind) (is : List Investment) : Cents :=
  k.capital - investmentAllowance residentOrBranch k is

/-! ## Taxable capital employed in Canada, 181.3(1) -/

/-- (1)(c): the proportion for each kind. -/
inductive Proportion where
  /-- (i): Canadian assets over total assets. -/
  | assets (canadian total : Cents)
  /-- (ii): a resident life insurer: the (II), (III) and (V) prescribed amounts, and Canadian and total reserve
  liabilities. -/
  | reserves (p2 p3 p5 canadian total : Cents)
  /-- (iii): Canadian premiums over total premiums. -/
  | premiums (canadian total : Cents)
  /-- (iv): a non-resident insurer. -/
  | all
  deriving Repr, DecidableEq, Inhabited

def Proportion.apply (tc : Cents) : Proportion → Cents
  | .assets c t => if t = 0 then 0 else tc * c / t
  | .reserves p2 p3 p5 c t => if t + p5 = 0 then 0 else (tc + p2 - p3) * c / (t + p5)
  | .premiums c t => if t = 0 then 0 else tc * c / t
  | .all => tc

/-- (1)(b): its share, by income, of a partnership's tangible Canadian property. -/
def partnershipShare (tangible shareIncome partnershipIncome : Cents) : Cents :=
  if partnershipIncome = 0 then 0 else tangible * shareIncome / partnershipIncome

/-- (1): taxable capital employed in Canada. -/
def employedInCanada (tangibleCanadian : Cents) (partnerships : List Cents) (tc : Cents) (p : Proportion) : Cents :=
  tangibleCanadian + partnerships.sum + p.apply tc

/-! ## The 181.2(4) investment allowance: partnerships and trusts, 181.2(5), (6) -/

/-- 181.2(5): an interest in a partnership is carried at the member's specified proportion (basis points) of the
partnership's investment allowance as if a corporation. -/
def partnershipCarryingValue (specifiedBp : Nat) (allowanceIfCorporation : Cents) : Cents :=
  allowanceIfCorporation * specifiedBp / 10000

/-- 181.2(6): the loan deemed made directly to the related corporation. -/
def throughTrust (particular onward trustLoansOut trustLoansIn : Cents) : Cents :=
  min particular (min onward (trustLoansOut - trustLoansIn))

theorem taxable_le (r : Bool) (k : Kind) (is : List Investment) : taxableCapital r k is ≤ k.capital := Nat.sub_le _ _

theorem unrelated_ineligible (i : Investment) (h : i.related = false) : i.eligible = false := by
  simp [Investment.eligible, h]

theorem nonResident_all (t ps tc : Cents) : employedInCanada t [ps] tc .all = t + ps + tc := by
  simp [employedInCanada, Proportion.apply]

theorem throughTrust_le (a b c d : Cents) : throughTrust a b c d ≤ a := Nat.min_le_left _ _

def explain (r : Bool) (k : Kind) (is : List Investment) : Finding :=
  ⟨decide (0 < taxableCapital r k is),
    [⟨s!"The financial institution's capital is {formatCents k.capital} and its taxable capital {formatCents (taxableCapital r k is)}.",
      "ITA 181.3(2) to (4)"⟩], []⟩

end Canteen.ITA.FinancialInstitutionCapital
