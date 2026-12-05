import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Part II.2, sections 183.3 and 183.4: the tax on repurchases of equity

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-183.3-183.4.txt`):

**183.3(1)** A *covered entity* for a year has equity listed on a designated stock exchange at some time in it and is a
resident corporation (not a mutual fund corporation), a REIT, a SIFT trust or partnership, or a trust or partnership that
would be one if non-portfolio property were read to include foreign property. *Equity* is a share, a trust interest or a
partnership interest. *Substantive debt* is equity that, by its terms, (a) converts only into substantive debt, capped
debt or non-viability contingent capital, (b) is non-voting (except on default), (c) pays a fixed dividend or a fixed or
market-rate-plus-fixed percentage of its issue price, and (d) redeems for no more than its issue price, unpaid
dividends, an early-redemption premium and currency gains. A *qualifying issuance* is for (a) cash or debt issued for
cash (or convertible debt so issued), (b) to an employee, or (c) to an arm's length unaffiliated party for property
used in an active business of the entity or a specified affiliate. A *reorganization transaction* is a redemption, etc.
(a) on an exchange for equity of the entity, a related covered entity or a controlling covered entity, (b) on an 87(1)
amalgamation for new-corporation equity, (b.1) on an 87(11) amalgamation, (c) on a winding-up distributing all or
substantially all the property or under 88(1), (d) in a 55(3)(a) or (b) reorganization, (e) a 107.4 qualifying
disposition, (f) a 132.2 qualifying exchange, (g), (g.1) a trust's redemption on demand at no more than fair market
value or net asset value, or (h) on a statutory dissent. A *specified affiliate* is controlled by the entity or more
than 50% of its equity by value is held by it, directly or indirectly (majority-interest beneficiary or partner).

**(2)** Tax = 2% × (A + B − C): A, the fair market value of equity (not substantive debt) redeemed, acquired or
cancelled in the year, other than in a reorganization transaction or from a specified affiliate where already counted on
the affiliate's acquisition; B, for (a) and (b) reorganization transactions where some consideration is not equity, D −
E: their fair market value less the equity consideration; C, the fair market value of equity (not substantive debt)
issued in qualifying issuances, plus that disposed of outside the group by specified affiliates having been counted in
A. **(3)** Equity is put in A or B, or kept out of C, where the primary purpose of a transaction or series is to reduce A
or B or increase C. **(4)** No tax if A + B is under $1,000,000 (prorated by days for a short year). **(5)** A specified
affiliate's acquisition of the entity's equity is the entity's, unless it is a registered securities dealer acting as
agent in the ordinary course that sells outside the group within a reasonable time, an employee benefit plan trust whose
equity cannot go to the group, an employees profit sharing plan or a DPSP. **(6)** A person acquiring equity with one of
the main purposes of avoiding the tax is a specified affiliate for the series.

**183.4** A corporation files a return by its Part I filing date, a trust within 90 days of its year-end, a partnership's
members (or one with authority, for all) by the partnership's information return date; corporations and trusts pay by
the balance-due day, partnerships by the filing date.

Fair market values, purposes and the definitions' facts are given.
-/

namespace Canteen.ITA.RepurchaseTax

/-! ## Covered entities and equity -/

inductive Kind where
  | residentCorporation | mutualFundCorporation | nonResidentCorporation
  | reit | siftTrust | siftLikeTrust | siftPartnership | siftLikePartnership
  | otherTrust | otherPartnership
  deriving Repr, DecidableEq

def Kind.covered : Kind → Bool
  | .residentCorporation | .reit | .siftTrust | .siftLikeTrust | .siftPartnership | .siftLikePartnership => true
  | _ => false

/-- "covered entity": listed at some time in the year and of a covered kind. -/
def covered (k : Kind) (listed : Bool) : Bool := listed && k.covered

/-- "substantive debt": all four conditions. -/
def substantiveDebt (convertsOnlyToDebt nonVoting fixedReturn cappedRedemption : Bool) : Bool :=
  convertsOnlyToDebt && nonVoting && fixedReturn && cappedRedemption

/-- "specified affiliate": control, or more than half the equity by value (in basis points). -/
def specifiedAffiliate (controls : Bool) (valueBp : Nat) : Bool := controls || decide (5000 < valueBp)

/-! ## What is bought back -/

inductive Reorg where
  /-- (a), (b): an exchange or amalgamation for equity; partly other consideration enters B. -/
  | equityExchange
  /-- (b.1) to (h): the other reorganization transactions. -/
  | other
  deriving Repr, DecidableEq

/-- 183.3(5): who acquired the equity. -/
inductive Acquirer where
  | entity
  | affiliate
  /-- A registered securities dealer acting as agent in the ordinary course, selling outside the group in time. -/
  | dealerAsAgent
  /-- An employee benefit plan trust whose equity cannot go to the group, an EPSP or a DPSP. -/
  | employeePlan
  deriving Repr, DecidableEq

def Acquirer.counts : Acquirer → Bool
  | .entity | .affiliate => true
  | _ => false

structure Buyback where
  value : Cents
  acquirer : Acquirer := .entity
  substantiveDebt : Bool := false
  reorg : Option Reorg := none
  /-- For an (a) or (b) reorganization transaction: the equity consideration received. -/
  equityConsideration : Cents := 0
  /-- Acquired by the entity from a specified affiliate, already counted when the affiliate acquired it. -/
  alreadyCounted : Bool := false
  /-- (3): primary purpose of reducing A or B. -/
  avoidance : Bool := false
  deriving Repr, DecidableEq

/-- In A. -/
def Buyback.inA (b : Buyback) : Bool :=
  b.acquirer.counts && !b.substantiveDebt && !b.alreadyCounted && (b.reorg.isNone || b.avoidance)

/-- In B (D − E): an (a) or (b) reorganization transaction with some non-equity consideration. -/
def Buyback.bAmount (b : Buyback) : Cents :=
  if b.acquirer.counts && !b.substantiveDebt && !b.avoidance && b.reorg = some .equityExchange then
    b.value - b.equityConsideration else 0

/-! ## What is issued -/

inductive Issue where
  /-- (a): for cash, or for debt issued for cash, or on a conversion of debt that conferred the right. -/
  | cash
  /-- (b): to an employee in the course of employment. -/
  | employee
  /-- (c): to an arm's length unaffiliated party for property used in an active business of the group. -/
  | businessProperty
  /-- Not a qualifying issuance (e.g. shares for shares of another company). -/
  | other
  /-- A specified affiliate's disposal outside the group of equity counted in A on its acquisition. -/
  | affiliateResale
  deriving Repr, DecidableEq

structure Issuance where
  value : Cents
  how : Issue
  substantiveDebt : Bool := false
  /-- (3): primary purpose of increasing C. -/
  avoidance : Bool := false
  deriving Repr, DecidableEq

def Issuance.inC (i : Issuance) : Bool := i.how != .other && !i.substantiveDebt && !i.avoidance

/-! ## The tax -/

structure Year where
  kind : Kind
  listed : Bool
  days : Nat := 365
  buybacks : List Buyback
  issuances : List Issuance
  deriving Repr, DecidableEq

def Year.a (y : Year) : Cents := ((y.buybacks.filter (·.inA)).map (·.value)).sum
def Year.b (y : Year) : Cents := (y.buybacks.map (·.bAmount)).sum
def Year.c (y : Year) : Cents := ((y.issuances.filter (·.inC)).map (·.value)).sum

/-- (4): $1,000,000, prorated for a short year. -/
def Year.threshold (y : Year) : Cents := if y.days < 365 then 1000000_00 * y.days / 365 else 1000000_00

def Year.base (y : Year) : Cents := y.a + y.b - y.c

/-- (2), (4): the tax. -/
def Year.tax (y : Year) : Cents :=
  if !covered y.kind y.listed || y.a + y.b < y.threshold then 0 else y.base * 2 / 100

theorem below_threshold (y : Year) (h : y.a + y.b < y.threshold) : y.tax = 0 := by
  simp [Year.tax, h]

theorem not_covered (y : Year) (h : covered y.kind y.listed = false) : y.tax = 0 := by
  simp [Year.tax, h]

private theorem two_pct (x y : Nat) (h : x ≤ y) : x * 2 / 100 ≤ y * 2 / 100 :=
  Nat.div_le_div_right (Nat.mul_le_mul_right 2 h)

/-- Issuances only reduce the tax: never more than 2% of the gross buybacks. -/
theorem tax_le (y : Year) : y.tax ≤ (y.a + y.b) * 2 / 100 := by
  unfold Year.tax; split
  · exact Nat.zero_le _
  · exact two_pct _ _ (Nat.sub_le _ _)

/-- A buyback fully matched by a qualifying issuance in the year is untaxed. -/
theorem matched (y : Year) (h : y.a + y.b ≤ y.c) : y.tax = 0 := by
  unfold Year.tax; split
  · rfl
  · simp [Year.base, Nat.sub_eq_zero_of_le h]

/-! ## 183.4: return and payment -/

inductive Filer where | corporation | trust | partnership
  deriving Repr, DecidableEq

/-- 183.4(1): the return is due within this many days of the year-end: a corporation's Part I filing date and a
partnership's information return date are given; a trust, 90 days. -/
def returnDays (f : Filer) (partIDays partnershipDays : Nat) : Nat :=
  match f with
  | .corporation => partIDays
  | .trust => 90
  | .partnership => partnershipDays

def explain (y : Year) : Finding :=
  ⟨decide (0 < y.tax),
    [⟨s!"Covered entity: {covered y.kind y.listed}.", "ITA 183.3(1)"⟩,
     ⟨s!"A {formatCents y.a}, B {formatCents y.b}, C {formatCents y.c}; threshold {formatCents y.threshold}.", "ITA 183.3(2), (4)"⟩,
     ⟨s!"Tax: {formatCents y.tax}.", "ITA 183.3(2)"⟩], []⟩

end Canteen.ITA.RepurchaseTax
