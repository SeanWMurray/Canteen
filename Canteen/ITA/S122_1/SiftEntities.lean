import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# SIFT trusts and partnerships: 122.1, 104(6)(b), 104(16), 122(1)(b), 96(1.11) and Part IX.1

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-122.1-SIFT.txt`):

**122.1(1) "non-portfolio property"** A property of an entity that is (a) a security of a subject entity (not a portfolio
investment entity) if it holds securities of that entity worth more than 10% of its equity value, or securities of it and
its affiliates worth more than 50% of the holder's own equity value; (b) Canadian real, immovable or resource property, if
all of those are worth more than 50% of its equity value; or (c) property it (or a non-arm's length person) uses in
carrying on a business in Canada. **"non-portfolio earnings"** Its net income from businesses carried on in Canada and
from non-portfolio properties (other than taxable dividends), plus its net taxable capital gains from non-portfolio
properties. **"real estate investment trust"** A Canadian resident trust whose qualified REIT properties are at least 90%
of its non-portfolio properties, at least 90% of whose gross REIT revenue is rent, interest, real property gains,
dividends, royalties and eligible resale gains, at least 75% rent, mortgage interest and real property gains, at least
75% of whose equity value is real property and similar, and whose investments are listed. **"SIFT trust"** A Canadian
resident trust (not an excluded subsidiary entity or a REIT) whose investments are listed or traded on a public market and
that holds a non-portfolio property. **197(1) "SIFT partnership"** likewise for a Canadian resident partnership.

**104(6)(b)(ii), (16)** A SIFT trust cannot deduct its distributions to the extent of its non-portfolio earnings: B is
the excess of A (income payable) over the excess of A over its non-portfolio earnings. That non-deductible
distributions amount is deemed paid as taxable dividends by a taxable Canadian corporation, to each beneficiary in
proportion to the amounts payable to it.

**122(1)(b), (3) "taxable SIFT trust distributions"** The trust's tax is increased by (C + D − E) × B: C, the net
corporate income tax rate (38% less the 13% general rate reduction and the 10% abatement, 15%); D, the provincial SIFT
tax rate (prescribed, Reg. 414); E, the highest individual percentage; B, the lesser of its amount taxable and its
non-deductible distributions amount grossed up by 1/(1 − (C + D)).

**197(2)** A SIFT partnership pays (C + D) × its taxable non-portfolio earnings (the lesser of its income and its
non-portfolio earnings). **96(1.11)** The members' shares of its income exclude those earnings, and it is deemed to
receive a taxable dividend of those earnings less the Part IX.1 tax.

Rates are in basis points.
-/

namespace Canteen.ITA.SiftEntities

/-- 248(1) "net corporate income tax rate": 38% − 13% − 10%. -/
def netCorporateRate : Nat := 3800 - 1300 - 1000

/-! ## Status -/

structure Holding where
  /-- Fair market value of the holder's securities of the subject entity, and those plus its securities of the
  subject entity's affiliates. -/
  value : Cents
  withAffiliates : Cents
  /-- The subject entity's equity value. -/
  subjectEquity : Cents
  /-- The subject entity holds no non-portfolio property. -/
  portfolioEntity : Bool := false
  deriving Repr

/-- (a) of "non-portfolio property", given the holder's equity value. -/
def Holding.nonPortfolio (h : Holding) (ownEquity : Cents) : Bool :=
  !h.portfolioEntity && (10 * h.value > h.subjectEquity || 2 * h.withAffiliates > ownEquity)

structure Entity where
  resident : Bool := true
  /-- Investments in it listed or traded on a stock exchange or other public market. -/
  listed : Bool
  excludedSubsidiary : Bool := false
  equityValue : Cents
  holdings : List Holding := []
  /-- (b): Canadian real, immovable and resource properties. -/
  canadianRealProperty : Cents := 0
  /-- (c): property used in carrying on a business in Canada. -/
  businessProperty : Bool := false
  deriving Repr

def Entity.holdsNonPortfolio (e : Entity) : Bool :=
  e.holdings.any (·.nonPortfolio e.equityValue) || 2 * e.canadianRealProperty > e.equityValue || e.businessProperty

structure ReitFacts where
  qualifiedReitProperty : Cents
  nonPortfolioProperty : Cents
  grossRevenue : Cents
  /-- (b): rent, interest, real property gains, dividends, royalties and eligible resale gains. -/
  ninetyRevenue : Cents
  /-- (c): rent, mortgage interest and real property gains. -/
  seventyFiveRevenue : Cents
  /-- (d): real property, eligible resale property, bankers' acceptances, cash and deposits. -/
  realAssets : Cents
  deriving Repr

def ReitFacts.reit (r : ReitFacts) (e : Entity) : Bool :=
  e.resident && 10 * r.qualifiedReitProperty ≥ 9 * r.nonPortfolioProperty && 10 * r.ninetyRevenue ≥ 9 * r.grossRevenue &&
    4 * r.seventyFiveRevenue ≥ 3 * r.grossRevenue && 4 * r.realAssets ≥ 3 * e.equityValue && e.listed

/-- "SIFT trust" (a REIT given by `reit`). -/
def Entity.siftTrust (e : Entity) (reit : Bool) : Bool :=
  !e.excludedSubsidiary && !reit && e.resident && e.listed && e.holdsNonPortfolio

/-- 197(1) "SIFT partnership". -/
def Entity.siftPartnership (e : Entity) : Bool := !e.excludedSubsidiary && e.resident && e.listed && e.holdsNonPortfolio

/-! ## Earnings and tax -/

structure Earnings where
  /-- Income and losses from businesses in Canada and non-portfolio properties, other than taxable dividends. -/
  businessIncome : Cents
  businessLosses : Cents := 0
  /-- Taxable capital gains and allowable capital losses on non-portfolio properties (for a trust, with half the 131(1)
  deemed gains). -/
  taxableGains : Cents := 0
  allowableLosses : Cents := 0
  deriving Repr

/-- "non-portfolio earnings". -/
def Earnings.amount (e : Earnings) : Cents :=
  (e.businessIncome - e.businessLosses) + (e.taxableGains - e.allowableLosses)

structure Trust where
  earnings : Earnings
  /-- 104(6)(b) A: income payable to beneficiaries in the year, each. -/
  payable : List Cents
  /-- Its amount taxable, the non-deductible distributions included. -/
  amountTaxable : Cents
  /-- The provincial SIFT tax rate, D. -/
  provincialRate : Nat
  /-- The highest individual percentage, E. -/
  highestRate : Nat := 3300
  deriving Repr

def Trust.totalPayable (t : Trust) : Cents := t.payable.sum

/-- 104(6)(b)(ii): the "non-deductible distributions amount". -/
def Trust.nonDeductible (t : Trust) : Cents := t.totalPayable - (t.totalPayable - t.earnings.amount)

/-- 104(6)(b): the deduction for amounts payable. -/
def Trust.deduction (t : Trust) : Cents := t.totalPayable - t.nonDeductible

/-- 104(16)(b): each beneficiary's deemed dividend, A/B × C. -/
def Trust.dividends (t : Trust) : List Cents :=
  t.payable.map fun a => if t.totalPayable = 0 then 0 else a * t.nonDeductible / t.totalPayable

/-- 122(3) "taxable SIFT trust distributions". -/
def Trust.taxableDistributions (t : Trust) : Cents :=
  min t.amountTaxable (t.nonDeductible * 10000 / (10000 - (netCorporateRate + t.provincialRate)))

/-- 122(1)(a) and (b): E on the amount taxable plus (C + D − E) on the taxable distributions, that is E on the rest and
C + D on the taxable distributions. -/
def Trust.tax (t : Trust) : Cents :=
  t.highestRate * (t.amountTaxable - t.taxableDistributions) / 10000 +
    (netCorporateRate + t.provincialRate) * t.taxableDistributions / 10000

structure Partnership where
  earnings : Earnings
  /-- Its income under section 3, as if a taxpayer and without 96(1)(d). -/
  income : Cents
  provincialRate : Nat
  deriving Repr

/-- 197(1) "taxable non-portfolio earnings". -/
def Partnership.taxable (p : Partnership) : Cents := min p.income p.earnings.amount

/-- 197(2): the Part IX.1 tax. -/
def Partnership.tax (p : Partnership) : Cents := (netCorporateRate + p.provincialRate) * p.taxable / 10000

/-- 96(1.11)(b): the deemed dividend. -/
def Partnership.dividend (p : Partnership) : Cents := p.taxable - p.tax

/-- 96(1.11)(a): the income left to allocate as ordinary income. -/
def Partnership.allocable (p : Partnership) : Cents := p.income - p.taxable

/-! ## Results -/

theorem netCorporateRate_eq : netCorporateRate = 1500 := rfl

/-- Unlisted, or holding only portfolio investments: not a SIFT. -/
theorem unlisted (e : Entity) (r : Bool) (h : e.listed = false) : e.siftTrust r = false ∧ e.siftPartnership = false := by
  simp [Entity.siftTrust, Entity.siftPartnership, h]

theorem portfolio (e : Entity) (r : Bool) (h : e.holdsNonPortfolio = false) :
    e.siftTrust r = false ∧ e.siftPartnership = false := by
  simp [Entity.siftTrust, Entity.siftPartnership, h]

/-- A REIT is not a SIFT trust. -/
theorem reit (e : Entity) : e.siftTrust true = false := by simp [Entity.siftTrust]

private theorem mn (a b : Nat) : a - (a - b) = min a b := by omega
private theorem dd (a b : Nat) : a - (a - (a - b)) = a - b := by omega
private theorem ssle (a b : Nat) : a - (a - b) ≤ a := by omega
private theorem z (a : Nat) : a - (a - 0) = 0 := by omega

/-- The non-deductible amount is the lesser of the distributions and the non-portfolio earnings. -/
theorem nonDeductible_eq (t : Trust) : t.nonDeductible = min t.totalPayable t.earnings.amount :=
  mn _ _

/-- Distributions are deductible only beyond the non-portfolio earnings, and in full without them. -/
theorem deduction_eq (t : Trust) : t.deduction = t.totalPayable - t.earnings.amount :=
  dd _ _

private theorem prorate (a n b : Nat) (h : n ≤ b) : a * n / b ≤ a :=
  Nat.div_le_of_le_mul (Nat.mul_comm b a ▸ Nat.mul_le_mul_left a h)

/-- 104(16): no beneficiary's dividend exceeds what became payable to it. -/
theorem dividend_le (t : Trust) (i : Nat) (h : i < t.payable.length) :
    t.dividends[i]'(by simp [Trust.dividends, h]) ≤ t.payable[i] := by
  simp only [Trust.dividends, List.getElem_map]
  split
  · exact Nat.zero_le _
  · exact prorate _ _ _ (ssle _ _)

/-- The taxable distributions never exceed the amount taxable. -/
theorem taxableDistributions_le (t : Trust) : t.taxableDistributions ≤ t.amountTaxable := Nat.min_le_left _ _

/-- No non-portfolio earnings: the trust is taxed as any other trust. -/
theorem no_earnings (t : Trust) (h : t.earnings.amount = 0) : t.tax = t.highestRate * t.amountTaxable / 10000 := by
  have h1 : t.nonDeductible = 0 := by unfold Trust.nonDeductible; rw [h]; exact z _
  have h2 : t.taxableDistributions = 0 := by simp [Trust.taxableDistributions, h1]
  simp [Trust.tax, h2]

theorem partnership_taxable_le (p : Partnership) : p.taxable ≤ p.earnings.amount := Nat.min_le_right _ _

private theorem split (t x : Nat) (h : x ≤ t) : t - x + x = t := by omega

/-- 96(1.11): the dividend and the tax together are the taxable non-portfolio earnings, and with the income allocated
to members they make up the partnership's income, while the combined rate is at most 100%. -/
theorem partnership_conserved (p : Partnership) (h : p.provincialRate ≤ 8500) :
    p.dividend + p.tax = p.taxable ∧ p.allocable + p.taxable = p.income := by
  have hr : netCorporateRate + p.provincialRate ≤ 10000 := by
    rw [netCorporateRate_eq]; exact Nat.add_le_add_left h 1500 |> fun k => Nat.le_trans k (by decide)
  have ht : p.tax ≤ p.taxable := by
    unfold Partnership.tax
    exact Nat.div_le_of_le_mul (Nat.mul_le_mul_right _ hr)
  exact ⟨split _ _ ht, split _ _ (Nat.min_le_left _ _)⟩

def explain (t : Trust) : Finding :=
  ⟨t.nonDeductible > 0, [⟨s!"SIFT trust: {formatCents t.nonDeductible} of distributions are non-deductible and taxed as dividends.", "ITA 104(6)(b), (16); 122(1)(b)"⟩], []⟩

end Canteen.ITA.SiftEntities
