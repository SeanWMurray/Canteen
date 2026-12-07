import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Exempt entities: public-sector corporations, business and non-profit organizations, and research corporations:
# 149(1)(c) to (e), (i) to (n), (1.1) to (4), (8), (9), (11)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-149-1-c-n-1.1-4-8-9-11.txt`):

**149(1)** No tax is payable on the taxable income of: **(c)** a municipality, or a municipal or public body performing
a function of government; **(d)** a corporation wholly owned by the Crown (federal or provincial); **(d.1)** 90% owned
by it; **(d.2)** wholly owned by (d) or (d.2) corporations; **(d.3)** 90% owned by the Crown or (d) or (d.2)
corporations, or by municipalities together with them; **(d.4)** wholly owned by (d) to (d.4) corporations; **(d.5)**
90% owned by municipalities (or public bodies), if no more than 10% of its income is from activities outside their
boundaries; **(d.6)** wholly owned by municipalities and (d.5) or (d.6) corporations, on the same 10% test; **(e)** an
agricultural organization, board of trade or chamber of commerce; **(i)** a corporation exclusively providing low-cost
housing for the aged; **(j)** a research corporation that carries on no business, has not acquired control of another
corporation, and spends at least 90% of its gross revenue (less (7.1) penalties) on SR&ED in Canada or payments to
research institutions; **(k)** a labour organization or benevolent or fraternal benefit society; **(l)** a non-profit
club, society or association, not a charity, operated exclusively for a purpose other than profit; **(m)** a mutual
insurer of churches, schools and charities; and **(n)** a limited-dividend housing company. For (e), (i), (j) and (l),
no income may be available for the personal benefit of a member (for (l), other than an amateur athletics body).

**(1.1)** Rights of others to shares that, if exercised, would take a corporation out of (d.1) to (d.6) take it out of
(d) to (d.6). **(1.2)** Outside income excludes income under a written agreement with a government in its territory for
local-government activities, and regulated electricity, gas, heat and water utility income. **(1.3)** (d) to (d.6) do
not apply while others hold more than 10% of the votes or control the corporation. **(2)** Income tests ignore taxable
capital gains and allowable capital losses. **(3), (4)** A fraternal society's life insurance income is taxable,
computed alone. **(8)** For (j), control is more than 50% of the voting shares with non-arm's length persons, and only
if shares were bought; gifts and contributions for research are income and gross revenue. **(9)** A (j) corporation may
deduct up to its gross revenue, adding back last year's deduction. **(11)** A public body's boundaries are its taxing
area or the area where it is authorized to act.

Holdings (basis points), incomes and the facts are given.
-/

namespace Canteen.ITA.ExemptEntities

open Canteen

/-! ## Public-sector corporations, 149(1)(d) to (d.6), (1.1) to (1.3) -/

inductive Para where
  | d | d1 | d2 | d3 | d4 | d5 | d6
  deriving Repr, DecidableEq, Inhabited

inductive Owner where
  /-- Her Majesty in right of Canada or a province. -/
  | crown
  /-- A municipality in Canada, or a municipal or public body performing a function of government. -/
  | municipality
  /-- A corporation to which the paragraph applies. -/
  | publicCorp (p : Para)
  | other
  deriving Repr, DecidableEq, Inhabited

/-- Outside-boundary income, by kind ((1.2)): only `other` counts. -/
inductive Outside where
  | governmentAgreement | regulatedUtility | other
  deriving Repr, DecidableEq, Inhabited

structure PublicCorp where
  /-- Shares or capital (other than directors' qualifying shares), in basis points. -/
  holdings : List (Owner × Nat)
  /-- (1.1): the holdings if others' rights to acquire shares were exercised; none if no such rights. -/
  afterRights : Option (List (Owner × Nat)) := none
  income : Cents := 0
  outside : List (Outside × Cents) := []
  /-- (1.3)(a): votes held by persons other than the Crown, municipalities or public-sector corporations. -/
  privateVotesBp : Nat := 0
  /-- (1.3)(b): controlled by (a group including) such a person. -/
  privateControl : Bool := false
  deriving Repr, DecidableEq, Inhabited

def held (hs : List (Owner × Nat)) (ok : Owner → Bool) : Nat := ((hs.filter (ok ·.1)).map (·.2)).sum

def isCrown : Owner → Bool
  | .crown => true
  | _ => false

def isMunicipal : Owner → Bool
  | .municipality => true
  | _ => false

def isCorp (ps : List Para) : Owner → Bool
  | .publicCorp p => ps.contains p
  | _ => false

/-- (1.2): the outside income that counts. -/
def PublicCorp.outsideIncome (c : PublicCorp) : Cents :=
  ((c.outside.filter fun o => o.1 == .other).map (·.2)).sum

def PublicCorp.local (c : PublicCorp) : Bool := decide (10 * c.outsideIncome ≤ c.income)

/-- The paragraphs (d) to (d.6) met on a set of holdings, the most specific first. -/
def paragraphs (c : PublicCorp) (hs : List (Owner × Nat)) : List Para :=
  let crownOrD := fun o => isCrown o || isCorp [.d, .d2] o
  [ (.d, decide (held hs isCrown = 10000)),
    (.d1, decide (9000 ≤ held hs isCrown)),
    (.d2, decide (held hs (isCorp [.d, .d2]) = 10000)),
    (.d3, decide (9000 ≤ held hs crownOrD) ||
      (decide (9000 ≤ held hs fun o => crownOrD o || isMunicipal o) && decide (0 < held hs crownOrD))),
    (.d4, decide (held hs (isCorp [.d, .d1, .d2, .d3, .d4]) = 10000)),
    (.d5, decide (9000 ≤ held hs isMunicipal) && c.local),
    (.d6, decide (held hs (fun o => isMunicipal o || isCorp [.d5, .d6] o) = 10000) && c.local) ].filterMap
    fun (p, ok) => if ok then some p else none

/-- The paragraph that exempts the corporation, after (1.1) and (1.3). -/
def PublicCorp.exemptUnder (c : PublicCorp) : Option Para :=
  let blocked := decide (1000 < c.privateVotesBp) || c.privateControl ||
    (match c.afterRights with
      | some hs => (paragraphs c hs).all (· == .d)
      | none => false)
  if blocked then none else (paragraphs c c.holdings).head?

/-! ## Organizations, 149(1)(c), (e), (i) to (n), (2), (8), (9) -/

/-- (2): income for the tests, without taxable capital gains or allowable capital losses. -/
def incomeForTests (income taxableGains allowableLosses : Cents) : Cents := income - taxableGains + allowableLosses

/-- (9): gross revenue after a deduction this year (at most the gross revenue) and last year's add-back; (8)(b) gifts and
research contributions are included. -/
def researchGross (revenue gifts deduction lastDeduction : Cents) : Cents :=
  revenue + gifts - min deduction (revenue + gifts) + lastDeduction

/-- (8)(a): a research corporation acquired control only if it bought shares and holds more than 50% of the votes with
non-arm's length persons. -/
def acquiredControl (votesBp : Nat) (boughtShares : Bool) : Bool := decide (5000 < votesBp) && boughtShares

inductive Organization where
  | publicBody
  | agricultural (incomeAvailable : Bool)
  | seniorsHousing (exclusive incomeAvailable : Bool)
  /-- (j): exclusive purpose, income available, control acquired, business carried on, research spending, gross
  revenue and (7.1) penalties. -/
  | research (exclusive incomeAvailable controlAcquired business : Bool) (spent gross penalties : Cents)
  | labourOrBenevolent
  /-- (l): a charity, organized for profit, income available (other than to an amateur athletics body). -/
  | nonProfit (charity profitPurpose incomeAvailable : Bool)
  | churchInsurer (premiumsWhollyFromCharities : Bool)
  | limitedDividendHousing (substantiallyAllLowRental : Bool)
  deriving Repr, DecidableEq, Inhabited

def Organization.exempt : Organization → Bool
  | .publicBody | .labourOrBenevolent => true
  | .agricultural a => !a
  | .seniorsHousing e a => e && !a
  | .research e a c b spent gross pen => e && !a && !c && !b && decide (9 * (gross - pen) ≤ 10 * spent)
  | .nonProfit ch p a => !ch && !p && !a
  | .churchInsurer w => w
  | .limitedDividendHousing s => s

/-- (3), (4): a fraternal society's exempt taxable income, its life insurance income computed alone being taxable. -/
def fraternalTaxable (lifeInsurance : Cents) : Cents := lifeInsurance

theorem private_votes_block (c : PublicCorp) (h : 1000 < c.privateVotesBp) : c.exemptUnder = none := by
  simp [PublicCorp.exemptUnder, h]

theorem profit_club (ch a : Bool) : (Organization.nonProfit ch true a).exempt = false := by
  simp [Organization.exempt]

theorem gross_le (r g d l : Cents) : researchGross r g d l ≤ r + g + l := by
  unfold researchGross; exact Nat.add_le_add_right (Nat.sub_le _ _) _

def explain (c : PublicCorp) : Finding :=
  ⟨c.exemptUnder.isSome,
    [⟨if c.exemptUnder.isSome then "The corporation's taxable income is exempt." else "The corporation is taxable.",
      "ITA 149(1)(d) to (d.6), (1.1) to (1.3)"⟩], []⟩

end Canteen.ITA.ExemptEntities
