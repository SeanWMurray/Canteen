import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Foreign accrual property income: the financial institution rules, the base erosion details, and the eligible bank
affiliate election

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-95-2.1-3.2.txt`):

**95(2.1)** A regulated Canadian financial institution (or its wholly-owned subsidiary) and its affiliate deal at
arm's length for currency derivatives the affiliate enters into at arm's length terms in a regulated foreign business
conducted principally with arm's length persons. **(2.11)** The regulated foreign financial institution exception to
"investment business" (and 95(2)(l)(iii)) can be established only by a regulated Canadian bank, trust company, credit
union, insurer or registered dealer group (not tracking under 90% of its property) with $2 billion of regulatory
equity or more than half its taxable capital employed in Canada in a regulated business.

**(2.3)** Currency sales by an affiliate of a regulated Canadian institution, at arm's length terms in an arm's length
business carried on principally in its home country or regulated, are outside 95(2)(a.1). **(2.31), (2.32), (3.01)** An
eligible Canadian bank's controlled affiliate trading listed or mark-to-market property (not Canadian shares, debt or
Canada-only listings held over 10 days) for arm's length customers, at arm's length terms, through a foreign permanent
establishment in a regulated securities business, is outside (a.1), (a.3) and (b). **(2.4)** Income from trading or
dealing in debt with foreign arm's length customers, by a regulated financial institution affiliate with a substantial
market presence facing regulated competitors, is outside (a.3). **(2.41), (2.42)** So is a life insurer's affiliate's
income from Canadian debt funding a regulated foreign life business that insures over 90% non-resident arm's length
risks; and a Canadian life insurer's own debt issued for its foreign life business is not Canadian debt. **(2.5)**
Excluded income and revenue (specified deposits, leases of foreign permanent establishment property to arm's length
Canadians, Canadian permanent establishment income, (2)(a)(ii) income); currency derivatives of Canadian institutions
are not indebtedness.

**(2.43) to (2.45)** An eligible Canadian bank may elect for an eligible bank affiliate: its foreign accrual property
income A is reduced by the lesser of A and (income − losses − above-benchmark interest on upstream deposits) less the
part D = E × (total specified indebtedness − excess liquidity) / total specified indebtedness, which becomes active
business income; with excess liquidity at 90% of total specified indebtedness the bank deals at arm's length with the
affiliate for upstream deposits; and for excluded property, the debts count at nil and the lesser of their value and
relationship deposits less organic assets counts as excluded property.

**(3)** Services include insuring Canadian risks but not transportation, services for buying or selling goods,
transmission outside Canada, or toll manufacturing of the taxpayer's property for its Canadian business. **(3.02)** A
relevant person is a Canadian resident or a non-resident performing the services in a Canadian (non-treaty-protected)
business. **(3.1)** Designated property: property made in Canada by the taxpayer or a non-arm's length person (or toll
manufactured from its property), bought in Canada from an arm's length non-affiliate, or bought from an affiliate that
made it in its own country, and sold to non-residents; or real or resource property in the affiliate's country.
**(3.2)** Property designed and developed by an affiliate in its country in an active business and contract
manufactured to its specifications by another affiliate in which the taxpayer has a qualifying interest is
manufactured in that country.

Regulatory, ownership and purpose facts are given. Rates are in basis points; averages round down.
-/

namespace Canteen.ITA.FapiInstitutions

open Canteen

/-- The recurring regulation test: (A) home country and each permanent establishment country, (B) the principal
country other than Canada, or (C) a related corporation's EU country recognized where the business is principally
carried on. -/
structure Regulation where
  home : Bool := false
  principal : Bool := false
  euRelated : Bool := false
  deriving Repr

def Regulation.ok (r : Regulation) : Bool := r.home || r.principal || r.euRelated

/-- A regulated Canadian bank, trust company, credit union, insurer or securities or commodities dealer, or its wholly
owned subsidiary (95(2.1)(a), (2.3)(a)). -/
def canadianInstitution (supervised whollyOwnedSubsidiary : Bool) : Bool := supervised || whollyOwnedSubsidiary

/-! ## (2.1), (2.11) -/

/-- (2.1): currency derivatives deemed at arm's length. -/
def currencyArmsLength (canadian derivative armsLengthBusiness regulated armsLengthTerms : Bool) : Bool :=
  canadian && derivative && armsLengthBusiness && regulated && armsLengthTerms

/-- (2.11): the taxpayer's group. -/
structure Group where
  /-- (a)(i) to (iv): a regulated institution, a controlling or wholly-owning chain, or a partnership of them. -/
  member : Bool
  /-- (a)(i)(B), (ii)(B): its shares track property under 90% of its property's value. -/
  tracking : Bool := false
  /-- (b)(i): regulatory equity. -/
  equity : Cents
  /-- (b)(ii): taxable capital employed in Canada attributable to a regulated Canadian business, and in all. -/
  regulatedCapital : Cents := 0
  totalCapital : Cents := 0
  deriving Repr

def Group.mayEstablish (g : Group) : Bool :=
  g.member && !g.tracking && (decide (g.equity ≥ 2000000000_00) || decide (2 * g.regulatedCapital > g.totalCapital))

/-! ## (2.3) to (2.42), (3.01) -/

/-- (2.3): a currency sale outside (a.1). -/
def currencySaleExcepted (canadian armsLengthBusiness homeCountry institutionRegulated armsLengthTerms : Bool) : Bool :=
  canadian && armsLengthBusiness && (homeCountry || institutionRegulated) && armsLengthTerms

/-- (2.32): what a security is. -/
inductive Security where
  | canadianShare
  /-- Listed in Canada and not where the affiliate is resident. -/
  | canadianListedOnly
  | canadianDebt
  | other
  deriving Repr, DecidableEq, Inhabited

/-- (2.32): a specified property, held more than 10 days. -/
def specified (s : Security) (daysHeld : Nat) : Bool := decide (daysHeld > 10) && s != .other

/-- (2.31), (3.01): a bank affiliate's securities trading. -/
structure Trade where
  security : Security
  daysHeld : Nat
  /-- (2.31)(b): readily available value, and listed or mark-to-market. -/
  marketable : Bool
  armsLengthTerms : Bool
  /-- (c)(ii): regularly trading principally with arm's length persons, through a foreign permanent establishment. -/
  dealerBusiness : Bool
  /-- (c)(iii): for an arm's length customer. -/
  forCustomer : Bool
  /-- (d): a regulated foreign bank or securities dealer. -/
  regulation : Regulation
  deriving Repr

def Trade.excepted (t : Trade) (eligibleBankCfa : Bool) : Bool :=
  eligibleBankCfa && !specified t.security t.daysHeld && t.marketable && t.armsLengthTerms && t.dealerBusiness &&
    t.forCustomer && t.regulation.ok

/-- (3.01): services for such trading, by the same tests (the property only needs to be marketable). -/
def Trade.servicesExcepted (t : Trade) (eligibleBankCfa : Bool) : Bool :=
  eligibleBankCfa && t.marketable && t.armsLengthTerms && t.dealerBusiness && t.forCustomer && t.regulation.ok

/-- (2.4): a debt trading business. -/
structure DebtTrading where
  regulation : Regulation
  armsLengthBusiness : Bool
  /-- Income from trading or dealing with foreign arm's length regular customers, with short-term interest. -/
  tradingIncome : Cents
  marketPresence : Bool
  /-- Arm's length competitors, regulated alike, with substantial market presence. -/
  competitors : Bool
  deriving Repr

/-- (2.4): the part of the debt income taken outside (a.3). -/
def DebtTrading.excepted (d : DebtTrading) (income : Cents) : Cents :=
  if d.regulation.ok && d.armsLengthBusiness && d.marketPresence && d.competitors then min d.tradingIncome income else 0

/-- (2.41): a life insurer's affiliate holding Canadian debt for its foreign life business. -/
def lifeExcepted (lifeInsurerGroup regulatedForeignLife : Bool) (armsLengthNonResidentPremiums premiums : Cents)
    (fundsReservesOrCapital : Bool) : Bool :=
  lifeInsurerGroup && regulatedForeignLife && decide (10 * armsLengthNonResidentPremiums > 9 * premiums) &&
    fundsReservesOrCapital

/-- (2.42): the part of a life insurer's debt to the affiliate that remains Canadian. -/
def canadianPart (debt forForeignLife : Cents) : Cents := debt - forForeignLife

/-- (2.5): kinds of income and revenue. -/
inductive Source where
  | specifiedDeposit
  /-- A lease to an arm's length Canadian of property used at a foreign permanent establishment. -/
  | foreignPeLease
  | canadianPe
  /-- Active business income under (2)(a)(ii). -/
  | recharacterized
  | other
  deriving Repr, DecidableEq, Inhabited

def excluded (s : Source) : Bool := s != .other

/-! ## (2.43) to (2.45) -/

def average (xs : List Cents) : Cents := if xs.length = 0 then 0 else xs.sum / xs.length

/-- (2.43) "excess liquidity": average relationship deposits over average organic assets. -/
def excessLiquidity (deposits organic : List Cents) : Cents := average deposits - average organic

/-- (2.44)(a)(ii) C: interest on an upstream deposit above the benchmark rate. -/
def aboveBenchmark (principal rateBp benchmarkBp : Cents) : Cents := principal * (rateBp - benchmarkBp) / 10000

structure Election where
  /-- The affiliate's FAPI A before the election. -/
  fapiA : Cents
  /-- A, B: income and losses from qualifying indebtedness and eligible currency hedges. -/
  income : Cents
  losses : Cents
  /-- C -/
  aboveBenchmark : Cents
  /-- G: total specified indebtedness. -/
  totalSpecified : Cents
  excessLiquidity : Cents
  deriving Repr

def Election.e (x : Election) : Cents := x.income - (x.losses + x.aboveBenchmark)
def Election.d (x : Election) : Cents :=
  if x.totalSpecified = 0 then 0 else x.e * (x.totalSpecified - x.excessLiquidity) / x.totalSpecified
def Election.formula (x : Election) : Cents := x.e - x.d

/-- (2.44)(a): the deduction from FAPI. -/
def Election.deduction (x : Election) : Cents := min x.fapiA x.formula

/-- (2.44)(b): active business income, the formula in calculating currency scaled by the deduction's share. -/
def Election.active (x : Election) (formulaCalculating : Cents) : Cents :=
  if x.formula = 0 then 0 else formulaCalculating * x.deduction / x.formula

/-- (2.45)(a) -/
def Election.armsLength (x : Election) : Bool := decide (10 * x.excessLiquidity ≥ 9 * x.totalSpecified)

/-- (2.45)(b)(ii), (iii): the excluded and other parts of the debts' value. -/
def excludedValue (debtValue deposits organic : Cents) : Cents := min debtValue (deposits - organic)
def otherValue (debtValue deposits organic : Cents) : Cents := debtValue - excludedValue debtValue deposits organic

/-! ## (3) to (3.2) -/

inductive Service where
  | general
  | canadianRiskInsurance
  | transportation
  | goodsSale
  | transmissionAbroad
  | tollManufacturing
  deriving Repr, DecidableEq, Inhabited

/-- (3): what counts as services for 95(2)(b). -/
def Service.counts : Service → Bool
  | .general | .canadianRiskInsurance => true
  | _ => false

/-- (3.02)(a): a relevant person. -/
def relevantPerson (resident inCanadianBusiness treatyProtected : Bool) : Bool :=
  resident || (inCanadianBusiness && !treatyProtected)

/-- (3.1): how the property came to be sold. -/
inductive Origin where
  /-- (a)(i)(A): made in Canada by the taxpayer or a non-arm's length person in a Canadian business. -/
  | madeInCanada
  /-- (a)(i)(B): toll manufactured abroad from a related Canadian owner's property to its specifications. -/
  | tollFromCanadian
  /-- (a)(ii): bought in a Canadian business from an arm's length vendor that is not an affiliate. -/
  | boughtArmsLength
  /-- (a)(iii): bought from an affiliate that made it in its own country. -/
  | boughtFromMaker
  /-- (b): real or resource property in the affiliate's country. -/
  | localRealProperty
  | other
  deriving Repr, DecidableEq, Inhabited

def designated (o : Origin) (soldToNonResidents : Bool) : Bool :=
  match o with
  | .localRealProperty => true
  | .other => false
  | _ => soldToNonResidents

/-- (3.2): deemed manufactured in the designing affiliate's country. -/
def deemedManufactured (designedThere activeBusiness otherAffiliateQualifying underContract toSpecs : Bool) : Bool :=
  designedThere && activeBusiness && otherAffiliateQualifying && underContract && toSpecs

/-! ## Results -/

theorem establish_needs_member (g : Group) (h : g.member = false) : g.mayEstablish = false := by
  simp [Group.mayEstablish, h]

theorem specified_short (s : Security) : specified s 10 = false := by simp [specified]

theorem specified_not_excepted (t : Trade) (b : Bool) (h : specified t.security t.daysHeld = true) :
    t.excepted b = false := by
  simp [Trade.excepted, h]

theorem debt_excepted_le (d : DebtTrading) (i : Cents) : d.excepted i ≤ i := by
  unfold DebtTrading.excepted
  split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

theorem d_le_e (x : Election) : x.d ≤ x.e := by
  unfold Election.d
  split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (by
      rw [Nat.mul_comm x.totalSpecified x.e]
      exact Nat.mul_le_mul_left _ (Nat.sub_le _ _))

theorem deduction_le_fapi (x : Election) : x.deduction ≤ x.fapiA := Nat.min_le_left _ _

theorem deduction_le_income (x : Election) : x.deduction ≤ x.income :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _))

/-- With no excess liquidity, the whole formula is taken back (nothing deducted). -/
theorem no_liquidity (x : Election) (h : x.excessLiquidity = 0) (hg : x.totalSpecified ≠ 0) : x.formula = 0 := by
  have : x.d = x.e := by
    simp only [Election.d, hg, ite_false, h, Nat.sub_zero]
    exact Nat.mul_div_cancel _ (Nat.pos_of_ne_zero hg)
  simp [Election.formula, this]

private theorem split_sum (v x : Nat) : min v x + (v - min v x) = v := by
  have := Nat.min_le_left v x
  omega

theorem value_split (v dep org : Cents) : excludedValue v dep org + otherValue v dep org = v :=
  split_sum v (dep - org)

theorem transport_not_service : Service.counts .transportation = false := rfl

def explain (x : Election) : Finding :=
  ⟨x.deduction > 0,
    [⟨s!"Net income from qualifying indebtedness and hedges: {x.e}.", "ITA 95(2.44)(a)(ii) A, B, C"⟩,
     ⟨s!"Part funded beyond excess liquidity (D): {x.d}.", "ITA 95(2.44)(a)(ii) D"⟩,
     ⟨s!"Deducted from FAPI and included in active business income: {x.deduction}.", "ITA 95(2.44)(a), (b)"⟩], []⟩

end Canteen.ITA.FapiInstitutions
