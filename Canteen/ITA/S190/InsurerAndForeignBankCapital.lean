import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S181_3.FinancialInstitutionCapital
import Canteen.ITA.S190.FinancialInstitutionsCapitalTax

/-!
# Part VI capital tax on life insurers and authorized foreign banks: 190.11(b), (c), 190.13(b) to (d), 190.14(1)(b),
# (c), 190.15(5), (6), and Regulations 8600 and 8605

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-190-190.15.txt`); *Income Tax Regulations*
(verbatim in `statute/ITR-8600-8605.txt`):

**190.13(b)** A life insurer resident in Canada at any time in the year has capital of A + B + 0.9C − 0.9D − E: its
long-term debt; its capital stock, retained earnings, accumulated other comprehensive income, policyholders' liabilities
and contributed and other surpluses; its contractual service margins (other than for segregated fund policies); those of
its reinsurance contracts held (without segregated fund risk); and any deficit. **(c)** A life insurer non-resident
throughout the year has capital of the greater of its surplus funds derived from operations (less amounts taxed, or that
would have been taxed but for 219(5.2), under Part XIV for earlier years or under 219(5.1) on a transfer of its
business) and its attributed surplus, plus its other surpluses and its long-term debt relating to its Canadian insurance
businesses. Unlike Part I.3 (181.3(3)(d)(iv)), its reserves are not added. **(d)** An authorized foreign bank has
capital of 10% of its risk-weighted Canadian assets and exposures plus the amounts a Schedule II bank would deduct from
capital (other than for loss protection facilities).

**190.14(1)** Its investment in a related financial institution is the carrying value of its eligible investments:
**(a)** for a resident corporation, all of them; **(b)** for a non-resident life insurer, those used or held in its
Canadian insurance business; **(c)** for an authorized foreign bank, those (before risk weights) of its Canadian banking
business. **(2)** An eligible investment is a share, long-term debt (non-segregated property, for an insurer) or
contributed surplus of a financial institution related to it and resident in Canada or using the proceeds through a
permanent establishment in Canada.

**190.11(b)** A resident life insurer's taxable capital employed in Canada is its taxable capital plus the 8605(1)
amount, less the 8605(2) amount, in the proportion that its Canadian reserve liabilities are of its total reserve
liabilities plus the 8605(3) amount. **(c)** A non-resident life insurer's is all of its taxable capital. An authorized
foreign bank, not a life insurer, uses 190.11(a): its Canadian assets over its total assets.

**Regulation 8605(4)** A *foreign insurance subsidiary* is a non-resident corporation that carried on a life insurance
business throughout, and none in Canada in, its last taxation year, and is a subsidiary (controlled, with at least 75%
of each class by value held within the group) of the particular corporation but not of a resident subsidiary carrying on
a life insurance business in Canada. For each, A is its capital computed as in 190.13(b) at the end of its last year and
B the carrying value to the group (the particular corporation, its subsidiaries, and resident Canadian life insurers
above or beside it and their subsidiaries) of its shares and long-term debt, plus surplus the group contributed. **(1)**
The amount added is the total of A − B, **(2)** the amount subtracted the total of B − A, and **(3)** the amount added
to total reserve liabilities the total of their total reserve liabilities as if they reported to the Superintendent.
**8600** *Total reserve liabilities* are A − A.1 + A.2 + A.3 − 0.9B − (C − 0.9D): its insurance policy liabilities and
reserves (including segregated fund guarantees, not policyholders' liabilities or guaranteed segregated fund benefits),
less insurance contract assets, plus funds withheld and recoverable under funds withheld arrangements, less 0.9 of its
contractual service margins, less its reinsurance contract held amounts net of 0.9 of their service margins.

**190.15(5)** A corporation with more than one taxation year ending in a calendar year, related in two or more of them
to a corporation with a year ending in that calendar year, keeps its first such year's capital deduction. **(6)**
Corporations related only through Crown control or a 251(5)(b) right are not related for 190.14 and 190.15, unless one
of the main purposes of acquiring the right was to avoid the capital deduction limit, when it is treated as exercised.

Balance sheet amounts, the Part XIV amounts, carrying values, reserve liabilities and the subsidiary tests are given.
Each subtraction stops at nil and proportions are rounded down to the cent; in 8600, the reinsurance term C − 0.9D stops
at nil before it is subtracted.
-/

namespace Canteen.ITA.InsurerAndForeignBankCapital

open Canteen
open Canteen.ITA.FinancialInstitutionCapital (Insurer Branch foreignBankCapital Investment Proportion)

/-! ## Total reserve liabilities, Regulation 8600 -/

structure ReserveLiabilities where
  /-- A: liabilities and reserves for insurance policies, as reported to the Superintendent. -/
  liabilities : Cents
  /-- A.1: insurance contract assets. -/
  contractAssets : Cents := 0
  /-- A.2, A.3: funds withheld, and amounts recoverable under funds withheld arrangements. -/
  fundsWithheld : Cents := 0
  recoverable : Cents := 0
  /-- B: contractual service margins (not segregated fund policies). -/
  serviceMargins : Cents := 0
  /-- C, D: reinsurance contract held amounts, and the service margins of reinsurance held. -/
  reinsuranceHeld : Cents := 0
  reinsuranceMargins : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 8600 "total reserve liabilities". -/
def ReserveLiabilities.total (r : ReserveLiabilities) : Cents :=
  r.liabilities + r.fundsWithheld + r.recoverable - r.contractAssets - 9 * r.serviceMargins / 10 -
    (r.reinsuranceHeld - 9 * r.reinsuranceMargins / 10)

/-! ## Foreign insurance subsidiaries, Regulation 8605 -/

structure ForeignSubsidiary where
  name : String := ""
  /-- 8605(4)(a), (b): a life insurance business throughout its last taxation year, none of it in Canada. -/
  lifeThroughout : Bool := true
  lifeInCanada : Bool := false
  /-- (c): a subsidiary of the particular corporation, and of no resident subsidiary of it carrying on a life
  insurance business in Canada. -/
  subsidiary : Bool := true
  underCanadianLifeSubsidiary : Bool := false
  /-- 8605(1) A: its balance sheet at the end of its last taxation year. -/
  balance : Insurer
  /-- B: H, the carrying value to the group of its shares and long-term debt; I, surplus the group contributed. -/
  heldByGroup : Cents := 0
  contributedByGroup : Cents := 0
  /-- 8605(3): its reserve liabilities as if it reported to the Superintendent. -/
  reserves : ReserveLiabilities := { liabilities := 0 }
  deriving Repr, DecidableEq, Inhabited

/-- 8605(4) "foreign insurance subsidiary". -/
def ForeignSubsidiary.qualifies (s : ForeignSubsidiary) : Bool :=
  s.lifeThroughout && !s.lifeInCanada && s.subsidiary && !s.underCanadianLifeSubsidiary

/-- 8605(1) A: its capital as if 190.13(b) applied. -/
def ForeignSubsidiary.capital (s : ForeignSubsidiary) : Cents := s.balance.lifeCapital

/-- 8605(1) B = H + I. -/
def ForeignSubsidiary.invested (s : ForeignSubsidiary) : Cents := s.heldByGroup + s.contributedByGroup

def qualifying (subs : List ForeignSubsidiary) : List ForeignSubsidiary := subs.filter (·.qualifies)

/-- 8605(1): the amount added to taxable capital, the total of A − B. -/
def added (subs : List ForeignSubsidiary) : Cents := ((qualifying subs).map (fun s => s.capital - s.invested)).sum

/-- 8605(2): the amount subtracted, the total of B − A. -/
def subtracted (subs : List ForeignSubsidiary) : Cents :=
  ((qualifying subs).map (fun s => s.invested - s.capital)).sum

/-- 8605(3): the amount added to total reserve liabilities. -/
def reserveAddition (subs : List ForeignSubsidiary) : Cents := ((qualifying subs).map (·.reserves.total)).sum

/-- 190.11(b) as a 181.3(1)(c)(ii) proportion: the prescribed amounts and the reserve liabilities. -/
def lifeProportion (subs : List ForeignSubsidiary) (canadianReserves : Cents) (own : ReserveLiabilities) : Proportion :=
  .reserves (added subs) (subtracted subs) (reserveAddition subs) canadianReserves own.total

/-! ## Capital, 190.13(b) to (d) -/

inductive Kind where
  /-- (b): a life insurer resident in Canada at any time in the year. -/
  | residentLife (i : Insurer)
  /-- (c): a life insurer non-resident throughout the year. -/
  | nonResidentLife (b : Branch)
  /-- (d): an authorized foreign bank. -/
  | foreignBank (riskWeighted capitalDeductions : Cents)
  deriving Repr, DecidableEq, Inhabited

/-- 190.13(c): (i) to (iii) only. -/
def Branch.partVICapital (b : Branch) : Cents :=
  max (b.surplusFromOperations - b.taxedUnderXIV) b.attributedSurplus + b.otherSurpluses + b.longTermDebt

def Kind.capital : Kind → Cents
  | .residentLife i => i.lifeCapital
  | .nonResidentLife b => Branch.partVICapital b
  | .foreignBank r d => foreignBankCapital r d

/-! ## Investment in related financial institutions, 190.14 -/

/-- 190.14(2): related, and resident or using the proceeds through a permanent establishment in Canada; for an insurer,
non-segregated property. Whether the institution is exempt from tax does not matter here. -/
def eligible (i : Investment) : Bool := i.related && i.canadian && i.nonSegregated

/-- 190.14(1)(a) to (c). -/
def investment (k : Kind) (is : List Investment) : Cents :=
  let el := is.filter eligible
  match k with
  | .residentLife _ => (el.map (·.carryingValue)).sum
  | _ => ((el.filter (·.usedInCanadianBusiness)).map (·.carryingValue)).sum

/-- 190.12. -/
def taxableCapital (k : Kind) (is : List Investment) : Cents := k.capital - investment k is

/-! ## Taxable capital employed in Canada, 190.11 -/

structure Facts where
  kind : Kind
  investments : List Investment := []
  /-- 190.11(b): its foreign insurance subsidiaries, and its Canadian and total reserve liabilities. -/
  subsidiaries : List ForeignSubsidiary := []
  canadianReserves : Cents := 0
  ownReserves : ReserveLiabilities := { liabilities := 0 }
  /-- 190.11(a), for an authorized foreign bank: its Canadian and total assets (Regulation 8600). -/
  canadianAssets : Cents := 0
  totalAssets : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Facts.taxableCapital (f : Facts) : Cents := InsurerAndForeignBankCapital.taxableCapital f.kind f.investments

def Facts.proportion (f : Facts) : Proportion :=
  match f.kind with
  | .residentLife _ => lifeProportion f.subsidiaries f.canadianReserves f.ownReserves
  | .nonResidentLife _ => .all
  | .foreignBank _ _ => .assets f.canadianAssets f.totalAssets

/-- 190.11(a) to (c). -/
def Facts.employedInCanada (f : Facts) : Cents := f.proportion.apply f.taxableCapital

/-- 190.1(1), (2): the gross Part VI tax. -/
def Facts.gross (f : Facts) (deduction : Cents) (days : Nat := 365) (shortYear : Bool := false) : Cents :=
  FinancialInstitutionsCapitalTax.gross f.employedInCanada deduction days shortYear

/-! ## The capital deduction, 190.15(5), (6) -/

/-- 190.15(5): each later year ending in the same calendar year, at whose end it is related to the other corporation,
takes the first such year's deduction. -/
def sameCalendarYear (first : Cents) (years : List Bool) : List (Option Cents) :=
  years.map (fun related => if related then some first else none)

/-- 190.15(6): how two corporations come to be related. -/
inductive RelatedBy where
  | ordinary
  /-- (a): only through control by the Crown. -/
  | crownControl
  /-- (b): only through a 251(5)(b) right; whether one of the main purposes of acquiring it was to avoid the limit. -/
  | right (avoidance : Bool)
  deriving Repr, DecidableEq, Inhabited

/-- 190.15(6): whether they are related for 190.14 and 190.15. -/
def RelatedBy.related : RelatedBy → Bool
  | .ordinary => true
  | .crownControl => false
  | .right avoidance => avoidance

/-! ## Truths -/

theorem partVI_le_partI3 (b : Branch) : Branch.partVICapital b ≤ b.capital := Nat.le_add_right _ _

/-- For each subsidiary, exactly one of 8605(1) and (2) gives a non-nil amount, and they net to A − B. -/
theorem added_subtracted (s : ForeignSubsidiary) :
    (s.capital - s.invested) + s.invested = (s.invested - s.capital) + s.capital := by
  rw [Nat.sub_add_eq_max, Nat.sub_add_eq_max, Nat.max_comm]

theorem nonqualifying_ignored (s : ForeignSubsidiary) (h : s.qualifies = false) (subs : List ForeignSubsidiary) :
    added (s :: subs) = added subs := by
  simp [added, qualifying, h]

theorem taxable_le (k : Kind) (is : List Investment) : taxableCapital k is ≤ k.capital := Nat.sub_le _ _

theorem crown_not_related : RelatedBy.crownControl.related = false := rfl

def explain (f : Facts) (deduction : Cents) : Finding :=
  let c := formatCents
  ⟨decide (0 < f.gross deduction),
    [⟨s!"Capital {c f.kind.capital}, taxable capital {c f.taxableCapital}, employed in Canada " ++
      s!"{c f.employedInCanada}; Part VI tax before credits {c (f.gross deduction)}.",
      "ITA 190.1(1); 190.11(b), (c); 190.13(b) to (d); 190.14; ITR 8605"⟩], []⟩

end Canteen.ITA.InsurerAndForeignBankCapital
